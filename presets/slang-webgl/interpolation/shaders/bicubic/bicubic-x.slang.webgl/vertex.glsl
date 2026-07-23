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
    float Bicubic_OutputGamma;
    float B_ANTI_RINGING;
    float B_LINEAR_GAMMA;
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
    vec2 ps = vec2(params.SourceSize.z, params.SourceSize.w);
    float dx = ps.x;
    float dy = ps.y;
    vTexCoord = (TexCoord - (vec2(0.5, 0.0) * ps)) * 1.00010001659393310546875;
    t1 = vTexCoord.xyxy + vec4(-dx, 0.0, 0.0, 0.0);
    t2 = vTexCoord.xyxy + vec4(dx, 0.0, 2.0 * dx, 0.0);
}

