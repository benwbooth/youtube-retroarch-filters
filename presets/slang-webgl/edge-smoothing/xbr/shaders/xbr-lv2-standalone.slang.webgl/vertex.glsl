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
    float XBR_EQ_THRESHOLD;
    float XBR_LV2_COEFFICIENT;
    float XBR_BLENDING;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 texCoord;
layout(location = 1) in vec2 TexCoord;
out float aa_factor;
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
    texCoord = TexCoord * 1.00010001659393310546875;
    aa_factor = (2.0 * params.OutputSize.z) * params.SourceSize.x;
    float dx = params.SourceSize.z;
    float dy = params.SourceSize.w;
    t1 = texCoord.xxxy + vec4(-dx, 0.0, dx, (-2.0) * dy);
    t2 = texCoord.xxxy + vec4(-dx, 0.0, dx, -dy);
    t3 = texCoord.xxxy + vec4(-dx, 0.0, dx, 0.0);
    t4 = texCoord.xxxy + vec4(-dx, 0.0, dx, dy);
    t5 = texCoord.xxxy + vec4(-dx, 0.0, dx, 2.0 * dy);
    t6 = texCoord.xyyy + vec4((-2.0) * dx, -dy, 0.0, dy);
    t7 = texCoord.xyyy + vec4(2.0 * dx, -dy, 0.0, dy);
}

