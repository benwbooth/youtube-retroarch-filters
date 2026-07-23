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
    float Tuning_Sharp;
    float Tuning_Persistence_R;
    float Tuning_Persistence_G;
    float Tuning_Persistence_B;
    float Tuning_Bleed;
    float Tuning_Artifacts;
    float NTSCLerp;
    float NTSCArtifactScale;
    float animate_artifacts;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

