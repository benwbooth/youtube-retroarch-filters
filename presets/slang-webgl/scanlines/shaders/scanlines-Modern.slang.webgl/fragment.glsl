#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float sinCompX;
    highp float sinCompY;
    highp float densY;
    highp float densX;
    highp float colAtten;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec2 omega;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 sine_comp = vec2(params.sinCompX, params.sinCompY);
    highp vec3 res = texture(Source, vTexCoord).xyz;
    highp vec2 tex_omega_product = vTexCoord * omega;
    highp vec2 sine_wave = sin(tex_omega_product);
    highp vec2 scaled_sine_wave = sine_comp * sine_wave;
    highp float total_sine_fluctuation = scaled_sine_wave.x + scaled_sine_wave.y;
    highp vec3 dist_linear = abs(res - vec3(0.5)) * 2.0;
    highp vec3 dist = dist_linear * dist_linear;
    highp vec3 final_brightness = (vec3(1.0) - (((vec3(1.0) - dist) * (params.sinCompX + params.sinCompY)) * params.colAtten)) + ((vec3(1.0) - dist) * total_sine_fluctuation);
    highp vec3 scanline = res * final_brightness;
    FragColor = vec4(scanline, 1.0);
}

