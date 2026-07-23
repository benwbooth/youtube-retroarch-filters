#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    mat4 MVP;
    vec4 SourceSize;
    uint FrameCount;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float lod;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    lod = log2(params.SourceSize.y / 8.0);
}

