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
    uint FrameCount;
    uint CurrentSubFrame;
    uint TotalSubFrames;
    float WORKING_BITS;
    float DAC_BITS;
    float DITHER;
    float ENCODER_SETUP;
    float VIDEO_MODE;
    float SYS_BIAS_Y;
    float SYS_BIAS_U;
    float SYS_BIAS_V;
    float SYS_GAIN_Y;
    float SYS_GAIN_U;
    float SYS_GAIN_V;
    float DEBUG_DITHER;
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
    float gain_y = pow(10.0, config.SYS_GAIN_Y / 20.0);
    float gain_u = pow(10.0, config.SYS_GAIN_U / 20.0);
    float gain_v = pow(10.0, config.SYS_GAIN_V / 20.0);
    gain = vec3(gain_y, gain_u, gain_v);
    float bias_y = config.SYS_BIAS_Y * 0.00999999977648258209228515625;
    float bias_u = config.SYS_BIAS_U * 0.00999999977648258209228515625;
    float bias_v = config.SYS_BIAS_V * 0.00999999977648258209228515625;
    bias = vec3(bias_y, bias_u, bias_v);
}

