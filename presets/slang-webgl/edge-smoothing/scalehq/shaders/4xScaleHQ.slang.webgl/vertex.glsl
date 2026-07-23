#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
};

uniform UBO global;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 t1;
out vec4 t2;
out vec4 t3;
out vec4 t4;
out vec4 t5;
out vec4 t6;
vec3 dt;

void main()
{
    dt = vec3(1.0);
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    float x = 0.5 * global.SourceSize.z;
    float y = 0.5 * global.SourceSize.w;
    vec2 dg1 = vec2(x, y);
    vec2 dg2 = vec2(-x, y);
    vec2 sd1 = dg1 * 0.5;
    vec2 sd2 = dg2 * 0.5;
    vec2 ddx = vec2(x, 0.0);
    vec2 ddy = vec2(0.0, y);
    t1 = vec4(vTexCoord - sd1, vTexCoord - ddy);
    t2 = vec4(vTexCoord - sd2, vTexCoord + ddx);
    t3 = vec4(vTexCoord + sd1, vTexCoord + ddy);
    t4 = vec4(vTexCoord + sd2, vTexCoord - ddx);
    t5 = vec4(vTexCoord - dg1, vTexCoord - dg2);
    t6 = vec4(vTexCoord + dg1, vTexCoord + dg2);
}

