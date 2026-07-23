#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OutputSize;
    float WORKING_BITS;
    float UPSAMPLER_INPUT;
    float GAMMA_CORRECT_BLENDING;
};

uniform Push config;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 scale;
out vec2 fc_norm;
out vec2 taps;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    scale = floor(config.OutputSize.xy / config.SourceSize.xy);
    fc_norm = vec2(0.5);
    float A_s = 21.4129505157470703125;
    vec2 taps_calc = (scale * (A_s - 13.0)) / vec2(2.190000057220458984375);
    taps.x = ceil(taps_calc.x);
    if (mod(taps.x, 2.0) == 0.0)
    {
        taps.x += 1.0;
    }
    taps.y = ceil(taps_calc.y);
    if (mod(taps.y, 2.0) == 0.0)
    {
        taps.y += 1.0;
    }
    taps = clamp(taps, vec2(5.0), vec2(65.0));
}

