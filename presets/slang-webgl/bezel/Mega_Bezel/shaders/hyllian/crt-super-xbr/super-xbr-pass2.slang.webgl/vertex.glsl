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
    float MODE;
    float XBR_EDGE_SHP;
    float XBR_TEXTURE_SHP;
    float XBR_EDGE_STR_P2;
    float SUPERXBR_ON;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 t1;
out vec4 t2;
out vec4 t3;
out vec4 t4;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
    float dx = params.SourceSize.z;
    float dy = params.SourceSize.w;
    t1 = vTexCoord.xyxy + vec4((-2.0) * dx, (-2.0) * dy, dx, dy);
    t2 = vTexCoord.xyxy + vec4(-dx, (-2.0) * dy, 0.0, dy);
    t3 = vTexCoord.xyxy + vec4((-2.0) * dx, -dy, dx, 0.0);
    t4 = vTexCoord.xyxy + vec4(-dx, -dy, 0.0, 0.0);
}

