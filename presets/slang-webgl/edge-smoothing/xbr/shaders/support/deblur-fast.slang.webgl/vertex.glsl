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
    float OFFSET_F;
    float DEBLUR_F;
    float SMART_F;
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
    vTexCoord = TexCoord * 1.00010001659393310546875;
    vec2 d = ((params.OutputSize.xy * params.OFFSET_F) * params.OriginalSize.zw) * params.SourceSize.zw;
    t1 = vTexCoord.xxxy + vec4(-d.x, 0.0, d.x, -d.y);
    t2 = vTexCoord.xxxy + vec4(-d.x, 0.0, d.x, 0.0);
    t3 = vTexCoord.xxxy + vec4(-d.x, 0.0, d.x, d.y);
}

