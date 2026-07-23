#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    uint Rotation;
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp float CN_VSCANLINES;
    highp float CN_BEAM_MIN_WIDTH;
    highp float CN_BEAM_MAX_WIDTH;
    highp float CN_SCAN_SIZE;
    highp float CN_BRIGHTBOOST;
    highp float CN_VIG_TOGGLE;
    highp float CN_VIG_BASE;
    highp float CN_VIG_EXP;
    highp float CN_InputGamma;
    highp float CN_OutputGamma;
    highp float geom_d;
    highp float geom_R;
    highp float geom_cornersize;
    highp float geom_cornersmooth;
    highp float geom_x_tilt;
    highp float geom_y_tilt;
    highp float geom_overscan_x;
    highp float geom_overscan_y;
    highp float geom_center_x;
    highp float geom_center_y;
    highp float geom_inner_center_x;
    highp float geom_inner_center_y;
    highp float geom_curvature;
    highp float geom_invert_aspect;
    highp float box_scale;
    highp float in_res_x;
    highp float in_res_y;
    highp float ub_rotate;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec3 stretch;
in highp float d2;
in highp vec2 sinangle;
in highp float R_d_cx_cy;
in highp vec2 cosangle;
in highp vec2 vTexCoord;
in highp vec4 intl_profile;
layout(location = 0) out highp vec4 FragColor;
highp float pix_sizex;
highp float scan_sizey;
highp vec2 aspect;
highp vec2 overscan;

highp vec2 transform(inout highp vec2 coord)
{
    coord = ((((coord - vec2(0.5)) - vec2(params.geom_inner_center_x, params.geom_inner_center_y)) * aspect) * stretch.z) + stretch.xy;
    highp float A = dot(coord, coord) + d2;
    highp float B = 2.0 * (((params.geom_R * dot(coord, sinangle)) - R_d_cx_cy) - d2);
    highp float C = d2 + (2.0 * R_d_cx_cy);
    highp float c = ((-B) - sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    highp vec2 point = ((vec2(c) * coord) - (vec2(-params.geom_R, -params.geom_R) * sinangle)) / vec2(params.geom_R, params.geom_R);
    highp vec2 poc = point / cosangle;
    highp vec2 tang = sinangle / cosangle;
    A = dot(tang, tang) + 1.0;
    B = (-2.0) * dot(poc, tang);
    C = dot(poc, poc) - 1.0;
    highp float a = ((-B) + sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    highp vec2 uv = (point - (sinangle * a)) / cosangle;
    highp float r = max(abs(params.geom_R * acos(a)), 9.9999997473787516355514526367188e-06);
    highp vec2 bkw = (uv * r) / vec2(sin(r / params.geom_R));
    return ((bkw / vec2(params.geom_overscan_x / 100.0, params.geom_overscan_y / 100.0)) / aspect) + vec2(0.5);
}

highp float corner(inout highp vec2 coord)
{
    coord = (((coord - vec2(0.5)) + vec2(params.geom_inner_center_x, params.geom_inner_center_y)) * vec2(params.geom_overscan_x / 100.0, params.geom_overscan_y / 100.0)) + vec2(0.5);
    coord = min(coord, vec2(1.0) - coord) * aspect;
    highp vec2 cdist = vec2(params.geom_cornersize);
    coord = cdist - min(coord, cdist);
    highp float dist = sqrt(dot(coord, coord));
    return clamp((cdist.x - dist) * params.geom_cornersmooth, 0.0, 1.0);
}

highp float vignette(highp vec2 uv)
{
    highp float vignette_1 = ((uv.x * uv.y) * (1.0 - uv.x)) * (1.0 - uv.y);
    return clamp(pow(params.CN_VIG_BASE * vignette_1, params.CN_VIG_EXP), 0.0, 1.0);
}

highp vec2 wgt(inout highp vec2 size)
{
    size = clamp(size, vec2(-1.0), vec2(1.0));
    size = vec2(1.0) - (size * size);
    return (size * size) * size;
}

void main()
{
    pix_sizex = mix(1.11111104488372802734375, params.CN_SCAN_SIZE, params.CN_VSCANLINES);
    scan_sizey = mix(params.CN_SCAN_SIZE, 1.11111104488372802734375, params.CN_VSCANLINES);
    highp float _53;
    if (params.geom_invert_aspect > 0.5)
    {
        _53 = 1.0;
    }
    else
    {
        _53 = 0.75;
    }
    aspect = vec2(_53);
    overscan = vec2(1.0099999904632568359375);
    highp float draw = step(max(vTexCoord.x, vTexCoord.y), 1.0) * step(0.0, min(vTexCoord.x, vTexCoord.y));
    if (draw < 0.5)
    {
        discard;
    }
    highp vec2 uv = vTexCoord;
    highp float cval = 1.0;
    if (params.geom_curvature > 0.5)
    {
        highp vec2 param = uv;
        highp vec2 _366 = transform(param);
        uv = _366;
    }
    else
    {
        uv -= vec2(params.geom_inner_center_x, params.geom_inner_center_y);
    }
    highp vec2 param_1 = uv;
    highp float _377 = corner(param_1);
    cval = _377 * step(0.0, fract(uv.y));
    highp float _388;
    if (params.CN_VIG_TOGGLE > 0.5)
    {
        highp vec2 param_2 = uv;
        _388 = vignette(param_2);
    }
    else
    {
        _388 = 1.0;
    }
    highp float vig = _388;
    highp vec4 TextureSize = vec4(global.SourceSize.x, intl_profile.x, global.SourceSize.z, intl_profile.y);
    highp vec2 cn_offset = vec2(0.5, intl_profile.z);
    highp vec2 scan_off = vec2(0.0, intl_profile.w);
    highp vec2 pix_coord = (uv * TextureSize.xy) - scan_off;
    highp vec2 tc = (floor(pix_coord) + cn_offset) * TextureSize.zw;
    highp vec2 pos = fract(pix_coord) - cn_offset;
    highp vec2 dir = sign(pos);
    pos = abs(pos);
    highp vec2 g1 = dir * vec2(TextureSize.z, 0.0);
    highp vec2 g2 = dir * vec2(0.0, TextureSize.w);
    highp mat2x3 AB = mat2x3(vec3(clamp(pow(texture(Source, tc).xyz, vec3(params.CN_InputGamma)) * params.CN_BRIGHTBOOST, vec3(0.0), vec3(1.0))), vec3(clamp(pow(texture(Source, tc + g1).xyz, vec3(params.CN_InputGamma)) * params.CN_BRIGHTBOOST, vec3(0.0), vec3(1.0))));
    highp mat2x3 CD = mat2x3(vec3(clamp(pow(texture(Source, tc + g2).xyz, vec3(params.CN_InputGamma)) * params.CN_BRIGHTBOOST, vec3(0.0), vec3(1.0))), vec3(clamp(pow(texture(Source, (tc + g1) + g2).xyz, vec3(params.CN_InputGamma)) * params.CN_BRIGHTBOOST, vec3(0.0), vec3(1.0))));
    highp vec2 param_3 = vec2(pos.x, 1.0 - pos.x) / vec2(pix_sizex);
    highp vec2 _564 = wgt(param_3);
    highp vec2 wx = _564;
    highp mat2x3 c = mat2x3(vec3(AB * wx), vec3(CD * wx));
    highp float c0max = max(c[0].x, max(c[0].y, c[0].z));
    highp float c1max = max(c[1].x, max(c[1].y, c[1].z));
    highp float lum0 = mix(params.CN_BEAM_MIN_WIDTH, params.CN_BEAM_MAX_WIDTH, c0max);
    highp float lum1 = mix(params.CN_BEAM_MIN_WIDTH, params.CN_BEAM_MAX_WIDTH, c1max);
    highp vec2 ssy = mix(vec2(scan_sizey * lum0, scan_sizey * lum1), vec2(scan_sizey), vec2(params.CN_VSCANLINES));
    highp vec2 param_4 = vec2(pos.y, 1.0 - pos.y) / ssy;
    highp vec2 _642 = wgt(param_4);
    highp vec3 color = (c * _642) * vig;
    FragColor = vec4(pow(color, vec3(1.0 / params.CN_OutputGamma)) * vec3(cval), cval);
}

