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
    float CRTgamma;
    float monitorgamma;
    float d;
    float R;
    float cornersize;
    float cornersmooth;
    float x_tilt;
    float y_tilt;
    float overscan_x;
    float overscan_y;
    float mask_type;
    float DOTMASK;
    float DOTMASK_brightboost;
    float SHARPER;
    float scanline_weight;
    float CURVATURE;
    float interlace_detect;
    float lum;
    float invert_aspect;
    float vertical_scanlines;
    float xsize;
    float ysize;
    float geom_center_x;
    float geom_center_y;
    float box_scale;
    float in_res_x;
    float in_res_y;
    float ub_rotate;
};

uniform Push registers;

out vec2 sinangle;
out vec2 cosangle;
layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec3 stretch;
out vec2 TextureSize;
out vec2 ilfac;
out vec2 one;
vec2 height;
vec2 width;
vec4 SourceSize;
vec2 ScaledOutputSize;
vec2 aspect;
vec2 overscan;

float intersect(vec2 xy)
{
    float A = dot(xy, xy) + (registers.d * registers.d);
    float B = 2.0 * ((registers.R * (dot(xy, sinangle) - ((registers.d * cosangle.x) * cosangle.y))) - (registers.d * registers.d));
    float C = (registers.d * registers.d) + ((((2.0 * registers.R) * registers.d) * cosangle.x) * cosangle.y);
    return ((-B) - sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
}

vec2 bkwtrans(vec2 xy)
{
    vec2 param = xy;
    float c = intersect(param);
    vec2 point = ((vec2(c) * xy) - (vec2(-registers.R, -registers.R) * sinangle)) / vec2(registers.R, registers.R);
    vec2 poc = point / cosangle;
    vec2 tang = sinangle / cosangle;
    float A = dot(tang, tang) + 1.0;
    float B = (-2.0) * dot(poc, tang);
    float C = dot(poc, poc) - 1.0;
    float a = ((-B) + sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    vec2 uv = (point - (sinangle * a)) / cosangle;
    float r = max(abs(registers.R * acos(a)), 9.9999997473787516355514526367188e-06);
    return (uv * r) / vec2(sin(r / registers.R));
}

vec2 fwtrans(inout vec2 uv)
{
    float r = max(abs(sqrt(dot(uv, uv))), 9.9999997473787516355514526367188e-06);
    uv *= (sin(r / registers.R) / r);
    float x = 1.0 - cos(r / registers.R);
    float D = ((registers.d / registers.R) + ((x * cosangle.x) * cosangle.y)) + dot(uv, sinangle);
    return (((uv * cosangle) - (sinangle * x)) * registers.d) / vec2(D);
}

vec3 maxscale()
{
    vec2 param = (sinangle * (-registers.R)) / vec2(1.0 + (((registers.R / registers.d) * cosangle.x) * cosangle.y));
    vec2 c = bkwtrans(param);
    vec2 a = vec2(0.5) * aspect;
    vec2 param_1 = vec2(-a.x, c.y);
    vec2 _383 = fwtrans(param_1);
    vec2 param_2 = vec2(c.x, -a.y);
    vec2 _392 = fwtrans(param_2);
    vec2 lo = vec2(_383.x, _392.y) / aspect;
    vec2 param_3 = vec2(a.x, c.y);
    vec2 _404 = fwtrans(param_3);
    vec2 param_4 = vec2(c.x, a.y);
    vec2 _412 = fwtrans(param_4);
    vec2 hi = vec2(_404.x, _412.y) / aspect;
    return vec3(((hi + lo) * aspect) * 0.5, max(hi.x - lo.x, hi.y - lo.y));
}

void main()
{
    vec2 _38;
    if (registers.ysize > 0.001000000047497451305389404296875)
    {
        _38 = vec2(registers.ysize, 1.0 / registers.ysize);
    }
    else
    {
        _38 = global.SourceSize.yw;
    }
    height = _38;
    vec2 _65;
    if (registers.xsize > 0.001000000047497451305389404296875)
    {
        _65 = vec2(registers.xsize, 1.0 / registers.xsize);
    }
    else
    {
        _65 = global.SourceSize.xz;
    }
    width = _65;
    SourceSize = vec4(width.x, height.x, width.y, height.y);
    ScaledOutputSize = vec2(registers.in_res_x, registers.in_res_y) * registers.box_scale;
    float _112;
    if (registers.invert_aspect > 0.5)
    {
        _112 = 1.0;
    }
    else
    {
        _112 = 0.75;
    }
    aspect = vec2(_112);
    overscan = vec2(1.0099999904632568359375);
    gl_Position = global.MVP * Position;
    vTexCoord = mix(TexCoord, vec2(1.0 - TexCoord.y, TexCoord.x), vec2(registers.ub_rotate));
    vec2 corrected_size = vec2(registers.in_res_x, registers.in_res_y) * registers.box_scale;
    vec2 scale = vec2(1920.0, 1080.0) / corrected_size;
    vec2 middle = vec2(registers.geom_center_x, registers.geom_center_y) + vec2(0.5);
    vec2 diff = vTexCoord - middle;
    vTexCoord = middle + (diff * scale);
    sinangle = sin(vec2(registers.x_tilt, registers.y_tilt));
    cosangle = cos(vec2(registers.x_tilt, registers.y_tilt));
    stretch = maxscale();
    if (registers.vertical_scanlines < 0.5)
    {
        TextureSize = vec2(registers.SHARPER * SourceSize.x, SourceSize.y);
        ilfac = vec2(1.0, clamp(floor(SourceSize.y / ((registers.interlace_detect > 0.5) ? 200.0 : 1000.0)), 1.0, 2.0));
        one = ilfac / TextureSize;
    }
    else
    {
        TextureSize = vec2(SourceSize.x, registers.SHARPER * SourceSize.y);
        ilfac = vec2(clamp(floor(SourceSize.x / ((registers.interlace_detect > 0.5) ? 200.0 : 1000.0)), 1.0, 2.0), 1.0);
        one = ilfac / TextureSize;
    }
}

