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
    float PRINT_RESOLUTION_TEXT_ON;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
float PRINT_RESOLUTION_TEXT_ON;

void main()
{
    PRINT_RESOLUTION_TEXT_ON = params.PRINT_RESOLUTION_TEXT_ON;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

