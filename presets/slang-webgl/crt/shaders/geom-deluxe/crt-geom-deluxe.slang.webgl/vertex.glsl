#version 300 es

struct UBO
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    vec4 FinalViewportSize;
    vec4 internal1Size;
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    float phosphor_power;
    float phosphor_amplitude;
    float CRTgamma;
    float width;
    float aspect_x;
    float aspect_y;
    float d;
    float R;
    float angle_x;
    float angle_y;
    float aperture_strength;
    float aperture_brightboost;
    float halation;
    float curvature;
    float cornersize;
    float cornersmooth;
    float overscan_x;
    float overscan_y;
    float monitorgamma;
    float mask_type;
    float SHARPER;
    float scanline_weight;
    float geom_lum;
    float interlace_detect;
    float rasterbloom_smooth;
    float rasterbloom;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 v_texCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 v_sinangle;
out vec2 v_cosangle;
out vec3 v_stretch;
out vec2 TextureSize;
out vec2 ilfac;
out vec2 v_one;
vec2 aspect;
vec2 angle;
vec2 overscan;
int mask_picker;
vec4 blurwidth;

float intersect(vec2 xy, vec2 sinangle, vec2 cosangle)
{
    float A = dot(xy, xy) + (params.d * params.d);
    float B = 2.0 * ((params.R * (dot(xy, sinangle) - ((params.d * cosangle.x) * cosangle.y))) - (params.d * params.d));
    float C = (params.d * params.d) + ((((2.0 * params.R) * params.d) * cosangle.x) * cosangle.y);
    return ((-B) - sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
}

vec2 bkwtrans(vec2 xy, vec2 sinangle, vec2 cosangle)
{
    vec2 param = xy;
    vec2 param_1 = sinangle;
    vec2 param_2 = cosangle;
    float c = intersect(param, param_1, param_2);
    vec2 pt = vec2(c) * xy;
    pt -= (vec2(-params.R) * sinangle);
    pt /= vec2(params.R);
    vec2 tang = sinangle / cosangle;
    vec2 poc = pt / cosangle;
    float A = dot(tang, tang) + 1.0;
    float B = (-2.0) * dot(poc, tang);
    float C = dot(poc, poc) - 1.0;
    float a = ((-B) + sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    vec2 uv = (pt - (sinangle * a)) / cosangle;
    float r = max(abs(params.R * acos(a)), 9.9999997473787516355514526367188e-06);
    return (uv * r) / vec2(sin(r / params.R));
}

vec2 fwtrans(inout vec2 uv, vec2 sinangle, vec2 cosangle)
{
    float r = max(abs(sqrt(dot(uv, uv))), 9.9999997473787516355514526367188e-06);
    uv *= (sin(r / params.R) / r);
    float x = 1.0 - cos(r / params.R);
    float D = ((params.d / params.R) + ((x * cosangle.x) * cosangle.y)) + dot(uv, sinangle);
    return (((uv * cosangle) - (sinangle * x)) * params.d) / vec2(D);
}

vec3 maxscale(vec2 sinangle, vec2 cosangle)
{
    vec2 param = (sinangle * (-params.R)) / vec2(1.0 + (((params.R / params.d) * cosangle.x) * cosangle.y));
    vec2 param_1 = sinangle;
    vec2 param_2 = cosangle;
    vec2 c = bkwtrans(param, param_1, param_2);
    vec2 a = vec2(0.5) * aspect;
    vec2 param_3 = vec2(-a.x, c.y);
    vec2 param_4 = sinangle;
    vec2 param_5 = cosangle;
    vec2 _347 = fwtrans(param_3, param_4, param_5);
    vec2 param_6 = vec2(c.x, -a.y);
    vec2 param_7 = sinangle;
    vec2 param_8 = cosangle;
    vec2 _360 = fwtrans(param_6, param_7, param_8);
    vec2 lo = vec2(_347.x, _360.y) / aspect;
    vec2 param_9 = vec2(a.x, c.y);
    vec2 param_10 = sinangle;
    vec2 param_11 = cosangle;
    vec2 _376 = fwtrans(param_9, param_10, param_11);
    vec2 param_12 = vec2(c.x, a.y);
    vec2 param_13 = sinangle;
    vec2 param_14 = cosangle;
    vec2 _388 = fwtrans(param_12, param_13, param_14);
    vec2 hi = vec2(_376.x, _388.y) / aspect;
    return vec3(((hi + lo) * aspect) * 0.5, max(hi.x - lo.x, hi.y - lo.y));
}

void main()
{
    aspect = vec2(params.aspect_x, params.aspect_y);
    angle = vec2(params.angle_x, params.angle_y);
    overscan = vec2(params.overscan_x, params.overscan_y);
    mask_picker = int(params.mask_type);
    blurwidth = vec4(params.width);
    gl_Position = global.MVP * Position;
    v_texCoord = TexCoord;
    vec2 ang = angle;
    v_sinangle = sin(ang);
    v_cosangle = cos(ang);
    vec2 param = v_sinangle;
    vec2 param_1 = v_cosangle;
    v_stretch = maxscale(param, param_1);
    TextureSize = global.SourceSize.xy;
    ilfac = vec2(1.0, clamp(floor(global.SourceSize.y / ((params.interlace_detect == 1.0) ? 200.0 : 1000.0)), 1.0, 2.0));
    v_one = ilfac / TextureSize;
}

