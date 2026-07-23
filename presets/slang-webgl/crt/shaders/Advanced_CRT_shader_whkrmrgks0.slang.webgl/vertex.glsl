#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    vec4 SourceSize;
};

uniform UBO _19;

struct Push
{
    float cus;
    float vstr;
    float marginv;
    float dts;
    float AAz;
    float vex;
    float capa;
    float capaiter;
    float capashape;
    float scl;
    float gma;
    float sling;
};

uniform Push _37;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = _19.MVP * Position;
    vTexCoord = TexCoord;
}

