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
out vec4 t01;
out vec4 t02;
out vec4 t03;
out vec4 t04;
out vec4 t05;
out vec4 t06;
out vec4 t07;
out vec4 t08;
out vec4 t09;
out vec4 t10;
out vec4 t11;
out vec4 t12;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    float dx1 = params.SourceSize.z;
    float dx2 = params.SourceSize.z + params.SourceSize.z;
    float dy1 = params.SourceSize.w;
    float dy2 = params.SourceSize.w + params.SourceSize.w;
    t01 = vTexCoord.xyxy + vec4(-dx2, -dy2, -dx1, -dy2);
    t02 = vTexCoord.xyxy + vec4(0.0, -dy2, dx1, -dy2);
    t03 = vTexCoord.xyxy + vec4(dx2, -dy2, -dx2, -dy1);
    t04 = vTexCoord.xyxy + vec4(-dx1, -dy1, 0.0, -dy1);
    t05 = vTexCoord.xyxy + vec4(dx1, -dy1, dx2, -dy1);
    t06 = vTexCoord.xyxy + vec4(-dx2, 0.0, -dx1, 0.0);
    t07 = vTexCoord.xyxy + vec4(dx1, 0.0, dx2, 0.0);
    t08 = vTexCoord.xyxy + vec4(-dx2, dy1, -dx1, dy1);
    t09 = vTexCoord.xyxy + vec4(0.0, dy1, dx1, dy1);
    t10 = vTexCoord.xyxy + vec4(dx2, dy1, -dx2, dy2);
    t11 = vTexCoord.xyxy + vec4(-dx1, dy2, 0.0, dy2);
    t12 = vTexCoord.xyxy + vec4(dx1, dy2, dx2, dy2);
}

