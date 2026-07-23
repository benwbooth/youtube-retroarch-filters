#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
};

uniform UBO global;

struct Push
{
    float SMALL_DETAILS;
    float WP4;
    float KA;
    float XBR_EQ_THRESHOLD;
    float FD;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 t1;
out vec4 t2;
out vec4 t3;
out vec4 t4;
out vec4 t5;
out vec4 t6;
out vec4 t7;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
    float dx = global.SourceSize.z;
    float dy = global.SourceSize.w;
    t1 = vTexCoord.xxxy + vec4(-dx, 0.0, dx, (-2.0) * dy);
    t2 = vTexCoord.xxxy + vec4(-dx, 0.0, dx, -dy);
    t3 = vTexCoord.xxxy + vec4(-dx, 0.0, dx, 0.0);
    t4 = vTexCoord.xxxy + vec4(-dx, 0.0, dx, dy);
    t5 = vTexCoord.xxxy + vec4(-dx, 0.0, dx, 2.0 * dy);
    t6 = vTexCoord.xyyy + vec4((-2.0) * dx, -dy, 0.0, dy);
    t7 = vTexCoord.xyyy + vec4(2.0 * dx, -dy, 0.0, dy);
}

