#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 FinalViewportSize;
};

uniform UBO global;

struct Push
{
    float viewSizeHD;
    float brightness;
    float intensityR;
    float intensityG;
    float intensityB;
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
int viewSizeHD;

void main()
{
    viewSizeHD = int(params.viewSizeHD);
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

