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

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    float dx = params.SourceSize.z;
    t1 = vTexCoord.xxxy + vec4((-4.0) * dx, (-3.0) * dx, (-2.0) * dx, 0.0);
    t2 = vTexCoord.xxxy + vec4(-dx, 0.0, dx, 0.0);
    t3 = vTexCoord.xxxy + vec4(2.0 * dx, 3.0 * dx, 4.0 * dx, 0.0);
}

