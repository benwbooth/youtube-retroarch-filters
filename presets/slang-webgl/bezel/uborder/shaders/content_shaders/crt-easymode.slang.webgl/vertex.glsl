#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
    float geom_d;
    float geom_R;
    float geom_cornersize;
    float geom_cornersmooth;
    float geom_x_tilt;
    float geom_y_tilt;
    float geom_overscan_x;
    float geom_overscan_y;
    float geom_center_x;
    float geom_center_y;
    float geom_inner_center_x;
    float geom_inner_center_y;
    float geom_curvature;
    float geom_invert_aspect;
    float box_scale;
    float in_res_x;
    float in_res_y;
    float ub_rotate;
};

uniform UBO global;

struct Push
{
    float BRIGHT_BOOST;
    float DILATION;
    float GAMMA_INPUT;
    float GAMMA_OUTPUT;
    float MASK_SIZE;
    float MASK_STAGGER;
    float MASK_STRENGTH;
    float MASK_DOT_HEIGHT;
    float MASK_DOT_WIDTH;
    float SCANLINE_CUTOFF;
    float SCANLINE_BEAM_WIDTH_MAX;
    float SCANLINE_BEAM_WIDTH_MIN;
    float SCANLINE_BRIGHT_MAX;
    float SCANLINE_BRIGHT_MIN;
    float SCANLINE_STRENGTH;
    float SHARPNESS_H;
    float SHARPNESS_V;
};

uniform Push params;

out vec2 sinangle;
out vec2 cosangle;
layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec3 stretch;
out float d2;
out float R_d_cx_cy;
vec2 aspect;
vec2 overscan;
vec2 ScaledOutputSize;

float intersect(vec2 xy)
{
    float A = dot(xy, xy) + (global.geom_d * global.geom_d);
    float B = 2.0 * ((global.geom_R * (dot(xy, sinangle) - ((global.geom_d * cosangle.x) * cosangle.y))) - (global.geom_d * global.geom_d));
    float C = (global.geom_d * global.geom_d) + ((((2.0 * global.geom_R) * global.geom_d) * cosangle.x) * cosangle.y);
    return ((-B) - sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
}

vec2 bkwtrans(vec2 xy)
{
    vec2 param = xy;
    float c = intersect(param);
    vec2 point = ((vec2(c) * xy) - (vec2(-global.geom_R, -global.geom_R) * sinangle)) / vec2(global.geom_R, global.geom_R);
    vec2 poc = point / cosangle;
    vec2 tang = sinangle / cosangle;
    float A = dot(tang, tang) + 1.0;
    float B = (-2.0) * dot(poc, tang);
    float C = dot(poc, poc) - 1.0;
    float a = ((-B) + sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    vec2 uv = (point - (sinangle * a)) / cosangle;
    float r = max(abs(global.geom_R * acos(a)), 9.9999997473787516355514526367188e-06);
    return (uv * r) / vec2(sin(r / global.geom_R));
}

vec2 fwtrans(inout vec2 uv)
{
    float r = max(abs(sqrt(dot(uv, uv))), 9.9999997473787516355514526367188e-06);
    uv *= (sin(r / global.geom_R) / r);
    float x = 1.0 - cos(r / global.geom_R);
    float D = ((global.geom_d / global.geom_R) + ((x * cosangle.x) * cosangle.y)) + dot(uv, sinangle);
    return (((uv * cosangle) - (sinangle * x)) * global.geom_d) / vec2(D);
}

vec3 maxscale()
{
    vec2 param = (sinangle * (-global.geom_R)) / vec2(1.0 + (((global.geom_R / global.geom_d) * cosangle.x) * cosangle.y));
    vec2 c = bkwtrans(param);
    vec2 a = vec2(0.5) * aspect;
    vec2 param_1 = vec2(-a.x, c.y);
    vec2 _327 = fwtrans(param_1);
    vec2 param_2 = vec2(c.x, -a.y);
    vec2 _336 = fwtrans(param_2);
    vec2 lo = vec2(_327.x, _336.y) / aspect;
    vec2 param_3 = vec2(a.x, c.y);
    vec2 _348 = fwtrans(param_3);
    vec2 param_4 = vec2(c.x, a.y);
    vec2 _356 = fwtrans(param_4);
    vec2 hi = vec2(_348.x, _356.y) / aspect;
    return vec3(((hi + lo) * aspect) * 0.5, max(hi.x - lo.x, hi.y - lo.y));
}

void main()
{
    float _40;
    if (global.geom_invert_aspect > 0.5)
    {
        _40 = 1.0;
    }
    else
    {
        _40 = 0.75;
    }
    aspect = vec2(_40);
    overscan = vec2(1.0099999904632568359375);
    ScaledOutputSize = vec2(global.in_res_x, global.in_res_y) * global.box_scale;
    gl_Position = global.MVP * Position;
    vTexCoord = mix(TexCoord, vec2(1.0 - TexCoord.y, TexCoord.x), vec2(global.ub_rotate));
    vec2 corrected_size = vec2(global.in_res_x, global.in_res_y) * global.box_scale;
    vec2 scale = vec2(1920.0, 1080.0) / corrected_size;
    vec2 middle = vec2(global.geom_center_x, global.geom_center_y) + vec2(0.5);
    vec2 diff = vTexCoord - middle;
    vTexCoord = middle + (diff * scale);
    sinangle = sin(vec2(global.geom_x_tilt, global.geom_y_tilt));
    cosangle = cos(vec2(global.geom_x_tilt, global.geom_y_tilt));
    stretch = maxscale();
    d2 = global.geom_d * global.geom_d;
    R_d_cx_cy = ((global.geom_R * global.geom_d) * cosangle.x) * cosangle.y;
}

