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
    float STEPS;
    float DEBUG;
    float linear_gamma;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 t1;

void main()
{
    gl_Position = global.MVP * vec4(Position.xy, 0.0, 1.0);
    vTexCoord = TexCoord;
    t1 = params.SourceSize.zw;
}

