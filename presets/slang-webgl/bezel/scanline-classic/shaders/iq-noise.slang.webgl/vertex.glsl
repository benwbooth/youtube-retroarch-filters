#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    uint CurrentSubFrame;
    uint TotalSubFrames;
    float OriginalFPS;
    float NOISE_MODE;
    float NOISE_AWGN_DB;
    float NOISE_PHASE_JITTER_DEG;
    float NOISE_GHOST1_DB;
    float NOISE_GHOST1_PIX;
    float NOISE_IMPULSE_RATE;
    float NOISE_IMPULSE_DB;
};

uniform Push config;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

