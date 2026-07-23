#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    float CURVATURE_toggle;
    float CRTgamma;
    float overscan_x;
    float overscan_y;
    float distance_cgwg;
    float radius;
    float tiltangle_x;
    float tiltangle_y;
    float cornersize;
    float cornersmooth;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 texCoord;
layout(location = 1) in vec2 TexCoord;
out vec3 stretch;
float d;
float R;
vec2 sinangle;
vec2 cosangle;
vec2 one;
float mod_factor;
vec2 ilfac;

float intersect(vec2 xy)
{
    float A = dot(xy, xy) + (d * d);
    float B = 2.0 * ((R * (dot(xy, sinangle) - ((d * cosangle.x) * cosangle.y))) - (d * d));
    float C = (d * d) + ((((2.0 * R) * d) * cosangle.x) * cosangle.y);
    return ((-B) - sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
}

vec2 bkwtrans(vec2 xy)
{
    vec2 param = xy;
    float c = intersect(param);
    vec2 point = vec2(c) * xy;
    point -= (vec2(-R) * sinangle);
    point /= vec2(R);
    vec2 tang = sinangle / cosangle;
    vec2 poc = point / cosangle;
    float A = dot(tang, tang) + 1.0;
    float B = (-2.0) * dot(poc, tang);
    float C = dot(poc, poc) - 1.0;
    float a = ((-B) + sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    vec2 uv = (point - (sinangle * a)) / cosangle;
    float r = R * acos(a);
    return (uv * r) / vec2(sin(r / R));
}

vec2 fwtrans(inout vec2 uv)
{
    float r = max(abs(sqrt(dot(uv, uv))), 9.9999997473787516355514526367188e-06);
    uv *= (sin(r / R) / r);
    float x = 1.0 - cos(r / R);
    float D = ((d / R) + ((x * cosangle.x) * cosangle.y)) + dot(uv, sinangle);
    return (((uv * cosangle) - (sinangle * x)) * d) / vec2(D);
}

vec3 maxscale()
{
    vec2 param = (sinangle * (-R)) / vec2(1.0 + (((R / d) * cosangle.x) * cosangle.y));
    vec2 c = bkwtrans(param);
    vec2 a = vec2(0.5, 0.375);
    vec2 param_1 = vec2(-a.x, c.y);
    vec2 _294 = fwtrans(param_1);
    vec2 param_2 = vec2(c.x, -a.y);
    vec2 _303 = fwtrans(param_2);
    vec2 lo = vec2(_294.x, _303.y) / vec2(1.0, 0.75);
    vec2 param_3 = vec2(a.x, c.y);
    vec2 _316 = fwtrans(param_3);
    vec2 param_4 = vec2(c.x, a.y);
    vec2 _324 = fwtrans(param_4);
    vec2 hi = vec2(_316.x, _324.y) / vec2(1.0, 0.75);
    return vec3(((hi + lo) * vec2(1.0, 0.75)) * 0.5, max(hi.x - lo.x, hi.y - lo.y));
}

void main()
{
    d = params.distance_cgwg;
    R = params.radius;
    sinangle = sin(vec2(params.tiltangle_x, params.tiltangle_y) + vec2(0.001000000047497451305389404296875));
    cosangle = cos(vec2(params.tiltangle_x, params.tiltangle_y) + vec2(0.001000000047497451305389404296875));
    gl_Position = global.MVP * Position;
    texCoord = TexCoord;
    stretch = maxscale();
}

