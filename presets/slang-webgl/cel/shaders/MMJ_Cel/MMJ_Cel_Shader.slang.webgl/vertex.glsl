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
    float WhtCutoff;
    float BlkCutoff;
    float ShdLevels;
    float SatModify;
    float OtlModify;
    float ShdWeight;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 TEX0;
out vec4 TEX1;
out vec4 TEX2;
out vec4 TEX3;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    TEX0 = vTexCoord.xyxy;
    vec2 _48 = vec2(params.SourceSize.z, 0.0);
    vec4 offset;
    offset.z = _48.x;
    offset.w = _48.y;
    vec2 _55 = -_48;
    offset.x = _55.x;
    offset.y = _55.y;
    TEX1 = TEX0 + offset;
    vec2 _67 = vec2(0.0, params.SourceSize.w);
    offset.z = _67.x;
    offset.w = _67.y;
    vec2 _72 = -_67;
    offset.x = _72.x;
    offset.y = _72.y;
    TEX2 = TEX0 + offset;
    TEX3 = TEX1 + offset;
}

