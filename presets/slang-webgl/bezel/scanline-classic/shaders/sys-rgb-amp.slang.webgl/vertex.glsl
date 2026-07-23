#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    float SYS_BIAS_R;
    float SYS_BIAS_G;
    float SYS_BIAS_B;
    float SYS_GAIN_R;
    float SYS_GAIN_G;
    float SYS_GAIN_B;
};

uniform Push config;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec3 gain;
out vec3 bias;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    gain = vec3(pow(10.0, config.SYS_GAIN_R / 20.0), pow(10.0, config.SYS_GAIN_G / 20.0), pow(10.0, config.SYS_GAIN_B / 20.0));
    bias = vec3(config.SYS_BIAS_R * 0.00999999977648258209228515625, config.SYS_BIAS_G * 0.00999999977648258209228515625, config.SYS_BIAS_B * 0.00999999977648258209228515625);
}

