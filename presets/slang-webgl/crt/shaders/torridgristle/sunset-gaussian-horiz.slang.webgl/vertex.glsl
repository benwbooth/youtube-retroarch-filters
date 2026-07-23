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
out vec2 blurCoordinates[5];

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    blurCoordinates[0] = vTexCoord;
    blurCoordinates[1] = vTexCoord + (params.OutputSize.zw * vec2(1.40733301639556884765625, 0.0));
    blurCoordinates[2] = vTexCoord - (params.OutputSize.zw * vec2(1.40733301639556884765625, 0.0));
    blurCoordinates[3] = vTexCoord + (params.OutputSize.zw * vec2(3.2942149639129638671875, 0.0));
    blurCoordinates[4] = vTexCoord - (params.OutputSize.zw * vec2(3.2942149639129638671875, 0.0));
}

