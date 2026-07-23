#version 300 es
precision highp float;
precision highp int;

struct ResType
{
    highp float _m0;
    highp float _m1;
};

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 SourceSize;
};

uniform UBO global;

struct Push
{
    uint FrameCount;
    highp float geom_target_gamma;
    highp float geom_monitor_gamma;
    highp float geom_d;
    highp float geom_R;
    highp float geom_cornersize;
    highp float geom_cornersmooth;
    highp float geom_x_tilt;
    highp float geom_y_tilt;
    highp float geom_overscan_x;
    highp float geom_overscan_y;
    highp float geom_sharper;
    highp float geom_curvature;
    highp float geom_lum;
    highp float geom_invert_aspect;
    highp float geom_lod_bias;
};

uniform Push reg;

uniform highp sampler2D Source;

in highp vec2 sinangle;
in highp vec2 cosangle;
in highp vec3 stretch;
in highp vec2 vTexCoord;
in highp vec2 TextureSize;
layout(location = 0) out highp vec4 FragColor;
highp vec2 aspect;
highp vec2 overscan;

highp float intersect(highp vec2 xy)
{
    highp float A = dot(xy, xy) + (reg.geom_d * reg.geom_d);
    highp float B = 2.0 * ((reg.geom_R * (dot(xy, sinangle) - ((reg.geom_d * cosangle.x) * cosangle.y))) - (reg.geom_d * reg.geom_d));
    highp float C = (reg.geom_d * reg.geom_d) + ((((2.0 * reg.geom_R) * reg.geom_d) * cosangle.x) * cosangle.y);
    return ((-B) - sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
}

highp vec2 bkwtrans(highp vec2 xy)
{
    highp vec2 param = xy;
    highp float c = intersect(param);
    highp vec2 point = ((vec2(c) * xy) - (vec2(-reg.geom_R, -reg.geom_R) * sinangle)) / vec2(reg.geom_R, reg.geom_R);
    highp vec2 poc = point / cosangle;
    highp vec2 tang = sinangle / cosangle;
    highp float A = dot(tang, tang) + 1.0;
    highp float B = (-2.0) * dot(poc, tang);
    highp float C = dot(poc, poc) - 1.0;
    highp float a = ((-B) + sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    highp vec2 uv = (point - (sinangle * a)) / cosangle;
    highp float r = max(abs(reg.geom_R * acos(a)), 9.9999997473787516355514526367188e-06);
    return (uv * r) / vec2(sin(r / reg.geom_R));
}

highp vec2 transform(inout highp vec2 coord)
{
    coord = (((coord - vec2(0.5)) * aspect) * stretch.z) + stretch.xy;
    highp vec2 param = coord;
    return ((bkwtrans(param) / vec2(reg.geom_overscan_x / 100.0, reg.geom_overscan_y / 100.0)) / aspect) + vec2(0.5);
}

highp float corner(inout highp vec2 coord)
{
    coord = ((coord - vec2(0.5)) * vec2(reg.geom_overscan_x / 100.0, reg.geom_overscan_y / 100.0)) + vec2(0.5);
    coord = min(coord, vec2(1.0) - coord) * aspect;
    highp vec2 cdist = vec2(reg.geom_cornersize);
    coord = cdist - min(coord, cdist);
    highp float dist = sqrt(dot(coord, coord));
    return clamp((cdist.x - dist) * reg.geom_cornersmooth, 0.0, 1.0);
}

highp vec4 trilinear(highp sampler2D Src, highp vec2 uv, highp vec2 texsize)
{
    highp vec2 d_uv_dx = dFdx(uv) * texsize;
    highp vec2 d_uv_dy = dFdy(uv) * texsize;
    highp float lambda_base = max(0.0, 0.5 * log2(max(dot(d_uv_dx, d_uv_dx), dot(d_uv_dy, d_uv_dy)))) + reg.geom_lod_bias;
    ResType _340;
    _340._m0 = modf(lambda_base, _340._m1);
    highp float lambda_i = _340._m1;
    highp float lambda_f = _340._m0;
    return mix(textureLod(Src, uv, lambda_i), textureLod(Src, uv, lambda_i + 1.0), vec4(lambda_f));
}

void main()
{
    highp float _48;
    if (reg.geom_invert_aspect > 0.5)
    {
        _48 = 1.0;
    }
    else
    {
        _48 = 0.75;
    }
    aspect = vec2(_48);
    overscan = vec2(1.0099999904632568359375);
    highp vec2 xy;
    if (reg.geom_curvature > 0.5)
    {
        highp vec2 param = vTexCoord;
        highp vec2 _367 = transform(param);
        xy = _367;
    }
    else
    {
        xy = vTexCoord;
    }
    highp vec2 param_1 = xy;
    highp float _373 = corner(param_1);
    highp float cval = _373;
    highp vec2 uv_ratio = fract(((xy * TextureSize) - vec2(0.5)) / TextureSize);
    highp vec2 param_2 = xy;
    highp vec2 param_3 = TextureSize;
    highp vec4 col = pow(trilinear(Source, param_2, param_3), vec4(reg.geom_target_gamma));
    highp vec4 _403 = col;
    highp vec3 _405 = _403.xyz * (reg.geom_lum * step(0.0, uv_ratio.y));
    col.x = _405.x;
    col.y = _405.y;
    col.z = _405.z;
    highp vec3 mul_res = col.xyz * vec3(cval);
    mul_res = pow(mul_res, vec3(1.0 / reg.geom_monitor_gamma));
    FragColor = vec4(mul_res, 1.0);
}

