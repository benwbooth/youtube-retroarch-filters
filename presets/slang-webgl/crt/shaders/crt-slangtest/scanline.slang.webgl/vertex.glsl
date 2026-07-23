#version 300 es

struct UBO1
{
    mat4 MVP;
};

uniform UBO1 _19;

struct UBO
{
    vec4 SourceSize;
    float OUT_GAMMA;
    float BOOST;
};

uniform UBO global;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = _19.MVP * Position;
    vTexCoord = TexCoord;
}

