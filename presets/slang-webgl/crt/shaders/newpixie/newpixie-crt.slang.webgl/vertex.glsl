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
    float use_frame;
    float curvature;
    float wiggle_toggle;
    float scanroll;
    float vignette;
    float ghosting;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = vec2(TexCoord.x, 1.0 - TexCoord.y);
}

