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
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 t1;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00039994716644287109375;
    vec2 ps = vec2(1.0 / params.SourceSize.x, 1.0 / params.SourceSize.y);
    float dx = ps.x;
    float dy = ps.y;
    t1 = vec2(dx, dy);
}

