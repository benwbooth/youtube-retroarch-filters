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
    float CS_SHARPNESS;
    float IR_SCALE;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 t1;
out vec4 t2;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
    float dx = params.SourceSize.z * params.IR_SCALE;
    float dy = params.SourceSize.w * params.IR_SCALE;
    t1 = vTexCoord.xyyy + vec4(0.0, -dy, 0.0, dy);
    t2 = vTexCoord.xxxy + vec4(-dx, 0.0, dx, 0.0);
}

