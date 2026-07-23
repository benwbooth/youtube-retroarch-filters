#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 crt_interlaced_halation_refpassSize;
    vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 sinangle;
out vec2 cosangle;
out vec3 stretch;
out vec2 ilfac;
out vec2 one;
out float mod_factor;
float CRTgamma;
float monitorgamma;
vec2 overscan;
vec2 aspect;
float d;
float R;
float cornersize;
float cornersmooth;

float intersect(vec2 xy, vec2 sinangle_1, vec2 cosangle_1)
{
    float A = dot(xy, xy) + (d * d);
    float B = 2.0 * ((R * (dot(xy, sinangle_1) - ((d * cosangle_1.x) * cosangle_1.y))) - (d * d));
    float C = (d * d) + ((((2.0 * R) * d) * cosangle_1.x) * cosangle_1.y);
    return ((-B) - sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
}

vec2 bkwtrans(vec2 xy, vec2 sinangle_1, vec2 cosangle_1)
{
    vec2 param = xy;
    vec2 param_1 = sinangle_1;
    vec2 param_2 = cosangle_1;
    float c = intersect(param, param_1, param_2);
    vec2 point = vec2(c) * xy;
    point -= (vec2(-R) * sinangle_1);
    point /= vec2(R);
    vec2 tang = sinangle_1 / cosangle_1;
    vec2 poc = point / cosangle_1;
    float A = dot(tang, tang) + 1.0;
    float B = (-2.0) * dot(poc, tang);
    float C = dot(poc, poc) - 1.0;
    float a = ((-B) + sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    vec2 uv = (point - (sinangle_1 * a)) / cosangle_1;
    float r = max(abs(R * acos(a)), 9.9999997473787516355514526367188e-06);
    return (uv * r) / vec2(sin(r / R));
}

vec2 fwtrans(inout vec2 uv, vec2 sinangle_1, vec2 cosangle_1)
{
    float r = max(abs(sqrt(dot(uv, uv))), 9.9999997473787516355514526367188e-06);
    uv *= (sin(r / R) / r);
    float x = 1.0 - cos(r / R);
    float D = ((d / R) + ((x * cosangle_1.x) * cosangle_1.y)) + dot(uv, sinangle_1);
    return (((uv * cosangle_1) - (sinangle_1 * x)) * d) / vec2(D);
}

vec3 maxscale(vec2 sinangle_1, vec2 cosangle_1)
{
    vec2 param = (sinangle_1 * (-R)) / vec2(1.0 + (((R / d) * cosangle_1.x) * cosangle_1.y));
    vec2 param_1 = sinangle_1;
    vec2 param_2 = cosangle_1;
    vec2 c = bkwtrans(param, param_1, param_2);
    vec2 a = vec2(0.5) * aspect;
    vec2 param_3 = vec2(-a.x, c.y);
    vec2 param_4 = sinangle_1;
    vec2 param_5 = cosangle_1;
    vec2 _297 = fwtrans(param_3, param_4, param_5);
    vec2 param_6 = vec2(c.x, -a.y);
    vec2 param_7 = sinangle_1;
    vec2 param_8 = cosangle_1;
    vec2 _310 = fwtrans(param_6, param_7, param_8);
    vec2 lo = vec2(_297.x, _310.y) / aspect;
    vec2 param_9 = vec2(a.x, c.y);
    vec2 param_10 = sinangle_1;
    vec2 param_11 = cosangle_1;
    vec2 _326 = fwtrans(param_9, param_10, param_11);
    vec2 param_12 = vec2(c.x, a.y);
    vec2 param_13 = sinangle_1;
    vec2 param_14 = cosangle_1;
    vec2 _338 = fwtrans(param_12, param_13, param_14);
    vec2 hi = vec2(_326.x, _338.y) / aspect;
    return vec3(((hi + lo) * aspect) * 0.5, max(hi.x - lo.x, hi.y - lo.y));
}

void main()
{
    CRTgamma = 2.400000095367431640625;
    monitorgamma = 2.2000000476837158203125;
    overscan = vec2(1.0);
    aspect = vec2(1.0, 0.75);
    d = 2.0;
    R = 2.0;
    cornersize = 0.00999999977648258209228515625;
    cornersmooth = 800.0;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    sinangle = vec2(0.0);
    cosangle = vec2(1.0);
    vec2 param = sinangle;
    vec2 param_1 = cosangle;
    stretch = maxscale(param, param_1);
    ilfac = vec2(1.0, clamp(floor(params.SourceSize.y / 200.0), 1.0, 2.0));
    one = ilfac / params.crt_interlaced_halation_refpassSize.xy;
    mod_factor = ((vTexCoord.x * params.crt_interlaced_halation_refpassSize.x) * params.OutputSize.x) / params.crt_interlaced_halation_refpassSize.x;
}

