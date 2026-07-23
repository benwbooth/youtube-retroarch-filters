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
    float split_dist;
    float interlace_zoom;
    float interlace_eye_swap;
    float aspect_mod;
    float crop;
    float vert;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 leftCoord;
out vec2 rightCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = (((TexCoord - vec2(0.5)) * params.interlace_zoom) * vec2(params.aspect_mod, 1.0)) + vec2(0.5);
    leftCoord = vTexCoord + vec2(0.25, 0.0);
    rightCoord = vTexCoord - vec2(0.25, 0.0);
}

