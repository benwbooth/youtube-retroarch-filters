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
    float brighten_scanlines;
    float brighten_lcd;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
vec2 omega;

void main()
{
    omega = vec2(6.283185482025146484375) * params.OriginalSize.xy;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

