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
    vec4 REFSize;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 t1;
out float scale_factor;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
    vec2 ps = vec2(1.0 / params.REFSize.x, 1.0 / params.REFSize.y);
    float dx = ps.x;
    float dy = ps.y;
    t1 = vec4(dx, 0.0, 0.0, dy);
    scale_factor = params.OutputSize.x / params.REFSize.x;
}

