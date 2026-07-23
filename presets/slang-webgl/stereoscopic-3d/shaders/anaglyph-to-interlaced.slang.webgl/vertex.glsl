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
    float anaglyph_selector;
    float eye_swap;
    float red;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
bool eye;

void main()
{
    eye = params.eye_swap != 0.0;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

