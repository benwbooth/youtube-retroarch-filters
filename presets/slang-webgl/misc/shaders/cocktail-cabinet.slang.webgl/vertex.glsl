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
    float height;
    float width;
    float location;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 vTexCoord1;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = ((TexCoord - vec2(0.5 - params.location, 0.5)) * mat2(vec2(0.0, 1.00010001659393310546875 * params.width), vec2((-2.0000998973846435546875) * params.height, 0.0))) + vec2(0.5, 0.0);
    vTexCoord1 = ((TexCoord - vec2(0.5 + params.location, 0.5)) * mat2(vec2(0.0, (-1.00010001659393310546875) * params.width), vec2(2.0000998973846435546875 * params.height, 0.0))) + vec2(0.5, 0.0);
}

