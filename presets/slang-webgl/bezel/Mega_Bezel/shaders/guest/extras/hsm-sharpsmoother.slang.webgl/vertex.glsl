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
    float max_w;
    float min_w;
    float smoot;
    float lumad;
    float mtric;
    float SHARPSMOOTHER_ON;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 t1;
out vec4 t2;
out vec4 t3;
out vec4 t4;
vec3 dt;

void main()
{
    dt = vec3(1.0);
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    if (params.SHARPSMOOTHER_ON < 0.5)
    {
        return;
    }
    float x = 1.0 * (1.0 / params.SourceSize.x);
    float y = 1.0 * (1.0 / params.SourceSize.y);
    vec2 dg1 = vec2(x, y);
    vec2 dg2 = vec2(-x, y);
    vec2 dx = vec2(x, 0.0);
    vec2 dy = vec2(0.0, y);
    t1 = vec4(vTexCoord - dg1, vTexCoord - dy);
    t2 = vec4(vTexCoord - dg2, vTexCoord + dx);
    t3 = vec4(vTexCoord + dg1, vTexCoord + dy);
    t4 = vec4(vTexCoord + dg2, vTexCoord - dx);
}

