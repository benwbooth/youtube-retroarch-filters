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
    float XBR_BLENDING;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float aa_factor;
out vec4 t1;
out vec4 t2;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
    float dx = global.SourceSize.z;
    float dy = global.SourceSize.w;
    aa_factor = (2.0 * global.OutputSize.z) * global.SourceSize.x;
    t1 = vTexCoord.xyyy + vec4(0.0, -dy, 0.0, dy);
    t2 = vTexCoord.xxxy + vec4(-dx, 0.0, dx, 0.0);
}

