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
out vec2 texCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 t1;
out vec4 t2;
out vec4 t3;

void main()
{
    gl_Position = global.MVP * Position;
    texCoord = TexCoord;
    vec2 ps = vec2(params.SourceSize.z, params.SourceSize.w);
    float dx = ps.x;
    float dy = ps.y;
    t1 = texCoord.xxxy + vec4(-dx, 0.0, dx, -dy);
    t2 = texCoord.xxxy + vec4(-dx, 0.0, dx, 0.0);
    t3 = texCoord.xxxy + vec4(-dx, 0.0, dx, dy);
}

