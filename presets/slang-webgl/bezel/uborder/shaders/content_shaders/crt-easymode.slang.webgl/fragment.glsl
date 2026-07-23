#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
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

uniform UBO global;

struct Push
{
    highp float BRIGHT_BOOST;
    highp float DILATION;
    highp float GAMMA_INPUT;
    highp float GAMMA_OUTPUT;
    highp float MASK_SIZE;
    highp float MASK_STAGGER;
    highp float MASK_STRENGTH;
    highp float MASK_DOT_HEIGHT;
    highp float MASK_DOT_WIDTH;
    highp float SCANLINE_CUTOFF;
    highp float SCANLINE_BEAM_WIDTH_MAX;
    highp float SCANLINE_BEAM_WIDTH_MIN;
    highp float SCANLINE_BRIGHT_MAX;
    highp float SCANLINE_BRIGHT_MIN;
    highp float SCANLINE_STRENGTH;
    highp float SHARPNESS_H;
    highp float SHARPNESS_V;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec3 stretch;
in highp float d2;
in highp vec2 sinangle;
in highp float R_d_cx_cy;
in highp vec2 cosangle;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp vec2 aspect;
highp vec2 overscan;
highp vec2 ScaledOutputSize;

highp vec2 transform(inout highp vec2 coord)
{
    coord = ((((coord - vec2(0.5)) - vec2(global.geom_inner_center_x, global.geom_inner_center_y)) * aspect) * stretch.z) + stretch.xy;
    highp float A = dot(coord, coord) + d2;
    highp float B = 2.0 * (((global.geom_R * dot(coord, sinangle)) - R_d_cx_cy) - d2);
    highp float C = d2 + (2.0 * R_d_cx_cy);
    highp float c = ((-B) - sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    highp vec2 point = ((vec2(c) * coord) - (vec2(-global.geom_R, -global.geom_R) * sinangle)) / vec2(global.geom_R, global.geom_R);
    highp vec2 poc = point / cosangle;
    highp vec2 tang = sinangle / cosangle;
    A = dot(tang, tang) + 1.0;
    B = (-2.0) * dot(poc, tang);
    C = dot(poc, poc) - 1.0;
    highp float a = ((-B) + sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    highp vec2 uv = (point - (sinangle * a)) / cosangle;
    highp float r = max(abs(global.geom_R * acos(a)), 9.9999997473787516355514526367188e-06);
    highp vec2 bkw = (uv * r) / vec2(sin(r / global.geom_R));
    return ((bkw / vec2(global.geom_overscan_x / 100.0, global.geom_overscan_y / 100.0)) / aspect) + vec2(0.5);
}

highp float corner(inout highp vec2 coord)
{
    coord = (((coord - vec2(0.5)) + vec2(global.geom_inner_center_x, global.geom_inner_center_y)) * vec2(global.geom_overscan_x / 100.0, global.geom_overscan_y / 100.0)) + vec2(0.5);
    coord = min(coord, vec2(1.0) - coord) * aspect;
    highp vec2 cdist = vec2(global.geom_cornersize);
    coord = cdist - min(coord, cdist);
    highp float dist = sqrt(dot(coord, coord));
    return clamp((cdist.x - dist) * global.geom_cornersmooth, 0.0, 1.0);
}

highp float curve_distance(highp float x, highp float sharp)
{
    highp float x_step = step(0.5, x);
    highp float curve = 0.5 - (sqrt(0.25 - ((x - x_step) * (x - x_step))) * sign(0.5 - x));
    return mix(x, curve, sharp);
}

highp vec4 dilate(highp vec4 col)
{
    highp vec4 x = mix(vec4(1.0), col, vec4(params.DILATION));
    return col * x;
}

highp mat4 get_color_matrix(highp vec2 co, highp vec2 dx)
{
    highp vec4 param = texture(Source, co - dx);
    highp vec4 param_1 = texture(Source, co);
    highp vec4 param_2 = texture(Source, co + dx);
    highp vec4 param_3 = texture(Source, co + (dx * 2.0));
    return mat4(vec4(dilate(param)), vec4(dilate(param_1)), vec4(dilate(param_2)), vec4(dilate(param_3)));
}

highp vec3 filter_lanczos(highp vec4 coeffs, highp mat4 color_matrix)
{
    highp vec4 col = color_matrix * coeffs;
    highp vec4 sample_min = min(color_matrix[1], color_matrix[2]);
    highp vec4 sample_max = max(color_matrix[1], color_matrix[2]);
    col = clamp(col, sample_min, sample_max);
    return col.xyz;
}

void main()
{
    highp float _55;
    if (global.geom_invert_aspect > 0.5)
    {
        _55 = 1.0;
    }
    else
    {
        _55 = 0.75;
    }
    aspect = vec2(_55);
    overscan = vec2(1.0099999904632568359375);
    ScaledOutputSize = vec2(global.in_res_x, global.in_res_y) * global.box_scale;
    highp float draw = step(max(vTexCoord.x, vTexCoord.y), 1.0) * step(0.0, min(vTexCoord.x, vTexCoord.y));
    if (draw < 0.5)
    {
        discard;
    }
    highp vec2 uv = vTexCoord;
    highp float cval = 1.0;
    if (global.geom_curvature > 0.5)
    {
        highp vec2 param = uv;
        highp vec2 _457 = transform(param);
        uv = _457;
    }
    else
    {
        uv -= vec2(global.geom_inner_center_x, global.geom_inner_center_y);
    }
    highp vec2 param_1 = uv;
    highp float _468 = corner(param_1);
    cval = _468 * step(0.0, fract(uv.y));
    highp vec2 dx = vec2(global.SourceSize.z, 0.0);
    highp vec2 dy = vec2(0.0, global.SourceSize.w);
    highp vec2 pix_co = (uv * global.SourceSize.xy) - vec2(0.5);
    highp vec2 tex_co = (floor(pix_co) + vec2(0.5)) * global.SourceSize.zw;
    highp vec2 dist = fract(pix_co);
    highp float param_2 = dist.x;
    highp float param_3 = params.SHARPNESS_H * params.SHARPNESS_H;
    highp float curve_x = curve_distance(param_2, param_3);
    highp vec4 coeffs = vec4(1.0 + curve_x, curve_x, 1.0 - curve_x, 2.0 - curve_x) * 3.1415927410125732421875;
    coeffs = max(abs(coeffs), vec4(9.9999997473787516355514526367188e-06));
    coeffs = ((sin(coeffs) * 2.0) * sin(coeffs * 0.5)) / (coeffs * coeffs);
    coeffs /= vec4(dot(coeffs, vec4(1.0)));
    highp vec2 param_4 = tex_co;
    highp vec2 param_5 = dx;
    highp vec4 param_6 = coeffs;
    highp mat4 param_7 = get_color_matrix(param_4, param_5);
    highp vec3 col = filter_lanczos(param_6, param_7);
    highp vec2 param_8 = tex_co + dy;
    highp vec2 param_9 = dx;
    highp vec4 param_10 = coeffs;
    highp mat4 param_11 = get_color_matrix(param_8, param_9);
    highp vec3 col2 = filter_lanczos(param_10, param_11);
    highp float param_12 = dist.y;
    highp float param_13 = params.SHARPNESS_V;
    col = mix(col, col2, vec3(curve_distance(param_12, param_13)));
    col = pow(col, vec3(params.GAMMA_INPUT / (params.DILATION + 1.0)));
    highp float luma = dot(vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875), col);
    highp float bright = (max(col.x, max(col.y, col.z)) + luma) * 0.5;
    highp float scan_bright = clamp(bright, params.SCANLINE_BRIGHT_MIN, params.SCANLINE_BRIGHT_MAX);
    highp float scan_beam = clamp(bright * params.SCANLINE_BEAM_WIDTH_MAX, params.SCANLINE_BEAM_WIDTH_MIN, params.SCANLINE_BEAM_WIDTH_MAX);
    highp float scan_weight = 1.0 - (pow((cos(((uv.y * 2.0) * 3.1415927410125732421875) * global.SourceSize.y) * 0.5) + 0.5, scan_beam) * params.SCANLINE_STRENGTH);
    highp float mask = 1.0 - params.MASK_STRENGTH;
    highp vec2 mod_fac = floor(((vTexCoord * ScaledOutputSize) * global.SourceSize.xy) / (global.SourceSize.xy * vec2(params.MASK_SIZE, params.MASK_DOT_HEIGHT * params.MASK_SIZE)));
    int dot_no = int(mod((mod_fac.x + (mod(mod_fac.y, 2.0) * params.MASK_STAGGER)) / params.MASK_DOT_WIDTH, 3.0));
    highp vec3 mask_weight;
    if (dot_no == 0)
    {
        mask_weight = vec3(1.0, mask, mask);
    }
    else
    {
        if (dot_no == 1)
        {
            mask_weight = vec3(mask, 1.0, mask);
        }
        else
        {
            mask_weight = vec3(mask, mask, 1.0);
        }
    }
    if (global.SourceSize.y >= params.SCANLINE_CUTOFF)
    {
        scan_weight = 1.0;
    }
    col2 = col;
    col *= vec3(scan_weight);
    col = mix(col, col2, vec3(scan_bright));
    col *= mask_weight;
    col = pow(col, vec3(1.0 / params.GAMMA_OUTPUT));
    FragColor = vec4((col * params.BRIGHT_BOOST) * vec3(cval), cval);
}

