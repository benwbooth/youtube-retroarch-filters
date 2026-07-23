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
out vec4 TexCoord01;
layout(location = 1) in vec2 TexCoord;
out vec4 TexCoord23;

void main()
{
    gl_Position = global.MVP * Position;
    vec2 HalfTargetTexelDims = params.SourceSize.zw * 0.5;
    vec2 _49 = TexCoord + (vec2(-0.5) * HalfTargetTexelDims);
    TexCoord01.x = _49.x;
    TexCoord01.y = _49.y;
    vec2 _60 = TexCoord + (vec2(0.5, -0.5) * HalfTargetTexelDims);
    TexCoord01.z = _60.x;
    TexCoord01.w = _60.y;
    vec2 _72 = TexCoord + (vec2(-0.5, 0.5) * HalfTargetTexelDims);
    TexCoord23.x = _72.x;
    TexCoord23.y = _72.y;
    vec2 _81 = TexCoord + (vec2(0.5) * HalfTargetTexelDims);
    TexCoord23.z = _81.x;
    TexCoord23.w = _81.y;
}

