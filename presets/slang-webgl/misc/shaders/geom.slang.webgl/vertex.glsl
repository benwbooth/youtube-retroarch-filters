#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    vec4 SourceSize;
};

uniform UBO global;

struct Push
{
    uint FrameCount;
    float geom_target_gamma;
    float geom_monitor_gamma;
    float geom_d;
    float geom_R;
    float geom_cornersize;
    float geom_cornersmooth;
    float geom_x_tilt;
    float geom_y_tilt;
    float geom_overscan_x;
    float geom_overscan_y;
    float geom_sharper;
    float geom_curvature;
    float geom_lum;
    float geom_invert_aspect;
    float geom_lod_bias;
};

uniform Push reg;

out vec2 sinangle;
out vec2 cosangle;
layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec3 stretch;
out vec2 TextureSize;
vec2 aspect;
vec2 overscan;

float intersect(vec2 xy)
{
    float A = dot(xy, xy) + (reg.geom_d * reg.geom_d);
    float B = 2.0 * ((reg.geom_R * (dot(xy, sinangle) - ((reg.geom_d * cosangle.x) * cosangle.y))) - (reg.geom_d * reg.geom_d));
    float C = (reg.geom_d * reg.geom_d) + ((((2.0 * reg.geom_R) * reg.geom_d) * cosangle.x) * cosangle.y);
    return ((-B) - sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
}

vec2 bkwtrans(vec2 xy)
{
    vec2 param = xy;
    float c = intersect(param);
    vec2 point = ((vec2(c) * xy) - (vec2(-reg.geom_R, -reg.geom_R) * sinangle)) / vec2(reg.geom_R, reg.geom_R);
    vec2 poc = point / cosangle;
    vec2 tang = sinangle / cosangle;
    float A = dot(tang, tang) + 1.0;
    float B = (-2.0) * dot(poc, tang);
    float C = dot(poc, poc) - 1.0;
    float a = ((-B) + sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    vec2 uv = (point - (sinangle * a)) / cosangle;
    float r = max(abs(reg.geom_R * acos(a)), 9.9999997473787516355514526367188e-06);
    return (uv * r) / vec2(sin(r / reg.geom_R));
}

vec2 fwtrans(inout vec2 uv)
{
    float r = max(abs(sqrt(dot(uv, uv))), 9.9999997473787516355514526367188e-06);
    uv *= (sin(r / reg.geom_R) / r);
    float x = 1.0 - cos(r / reg.geom_R);
    float D = ((reg.geom_d / reg.geom_R) + ((x * cosangle.x) * cosangle.y)) + dot(uv, sinangle);
    return (((uv * cosangle) - (sinangle * x)) * reg.geom_d) / vec2(D);
}

vec3 maxscale()
{
    vec2 param = (sinangle * (-reg.geom_R)) / vec2(1.0 + (((reg.geom_R / reg.geom_d) * cosangle.x) * cosangle.y));
    vec2 c = bkwtrans(param);
    vec2 a = vec2(0.5) * aspect;
    vec2 param_1 = vec2(-a.x, c.y);
    vec2 _313 = fwtrans(param_1);
    vec2 param_2 = vec2(c.x, -a.y);
    vec2 _322 = fwtrans(param_2);
    vec2 lo = vec2(_313.x, _322.y) / aspect;
    vec2 param_3 = vec2(a.x, c.y);
    vec2 _334 = fwtrans(param_3);
    vec2 param_4 = vec2(c.x, a.y);
    vec2 _342 = fwtrans(param_4);
    vec2 hi = vec2(_334.x, _342.y) / aspect;
    return vec3(((hi + lo) * aspect) * 0.5, max(hi.x - lo.x, hi.y - lo.y));
}

void main()
{
    float _39;
    if (reg.geom_invert_aspect > 0.5)
    {
        _39 = 1.0;
    }
    else
    {
        _39 = 0.75;
    }
    aspect = vec2(_39);
    overscan = vec2(1.0099999904632568359375);
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * vec2(1.000010013580322265625);
    sinangle = sin(vec2(reg.geom_x_tilt, reg.geom_y_tilt));
    cosangle = cos(vec2(reg.geom_x_tilt, reg.geom_y_tilt));
    stretch = maxscale();
    TextureSize = vec2(reg.geom_sharper * global.SourceSize.x, global.SourceSize.y);
}

