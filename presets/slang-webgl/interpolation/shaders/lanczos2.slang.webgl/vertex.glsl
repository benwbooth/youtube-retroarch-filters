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
out vec4 t1;
out vec4 t2;
out vec4 t3;
out vec4 t4;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
    vec2 ps = params.SourceSize.zw;
    float dx = ps.x;
    float dy = ps.y;
    t1 = vTexCoord.xxyy + vec4(-dx, 0.0, -dy, 0.0);
    t2 = vTexCoord.xxyy + vec4(dx, 2.0 * dx, -dy, 0.0);
    t3 = vTexCoord.xxyy + vec4(-dx, 0.0, dy, 2.0 * dy);
    t4 = vTexCoord.xxyy + vec4(dx, 2.0 * dx, dy, 2.0 * dy);
}

