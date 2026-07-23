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
    float xbr_mode;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 texCoord;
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
    texCoord = TexCoord;
    float dx = params.SourceSize.z;
    float dy = params.SourceSize.w;
    vec2 texCoord1 = texCoord + vec2(1.0000000116860974230803549289703e-07);
    texCoord = texCoord1;
    t1 = texCoord1.xxxy + vec4(-dx, 0.0, dx, (-2.0) * dy);
    t2 = texCoord1.xxxy + vec4(-dx, 0.0, dx, -dy);
    t3 = texCoord1.xxxy + vec4(-dx, 0.0, dx, 0.0);
    t4 = texCoord1.xxxy + vec4(-dx, 0.0, dx, dy);
    t5 = texCoord1.xxxy + vec4(-dx, 0.0, dx, 2.0 * dy);
    t6 = texCoord1.xyyy + vec4((-2.0) * dx, -dy, 0.0, dy);
    t7 = texCoord1.xyyy + vec4(2.0 * dx, -dy, 0.0, dy);
}

