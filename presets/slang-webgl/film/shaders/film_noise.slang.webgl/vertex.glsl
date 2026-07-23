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
    float x_off_r;
    float y_off_r;
    float x_off_g;
    float y_off_g;
    float x_off_b;
    float y_off_b;
    float grain_str;
    float hotspot;
    float vignette;
    float noise_toggle;
    float jitter;
    float vig_flicker;
    float vig_amt;
    float technicolor;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 centerCoord;
out float hash_num1;
out float hash_num2;
out float hash_num3;
out float frame_hash;
out vec2 noiseCoord;
float time;

float hash(float n)
{
    return fract(sin(n) * 43758.546875);
}

void main()
{
    time = mod(float(params.FrameCount), 4268.0);
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    centerCoord = TexCoord - vec2(0.5);
    float param = sin(mod(time, 403.0));
    centerCoord.y += ((0.0030000000260770320892333984375 * hash(param)) * params.jitter);
    float param_1 = mod(time, 147.0);
    hash_num1 = sin(hash(param_1));
    float param_2 = cos(mod(time, 292.0));
    hash_num2 = hash(param_2);
    float param_3 = mod(time, 361.0);
    hash_num3 = cos(hash(param_3));
    float param_4 = time;
    frame_hash = hash(param_4);
    float _112;
    if (hash_num1 > 0.1500000059604644775390625)
    {
        _112 = vTexCoord.x;
    }
    else
    {
        _112 = 1.0 - vTexCoord.x;
    }
    noiseCoord.x = _112;
    float _131;
    if (((hash_num1 + hash_num2) - 0.5) > 0.660000026226043701171875)
    {
        _131 = vTexCoord.y;
    }
    else
    {
        _131 = 1.0 - vTexCoord.y;
    }
    noiseCoord.y = _131;
}

