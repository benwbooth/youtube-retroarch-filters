#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    uint CurrentSubFrame;
    uint TotalSubFrames;
    highp float bfi_mode;
    highp float bfidummy0;
    highp float bfidummy1;
    highp float bfidummy2;
    highp float bfidummy3;
    highp float bfidummy4;
    highp float bfidummy5;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
in highp vec4 bfi;
int mode;

void main()
{
    mode = int(params.bfi_mode);
    FragColor = vec4(texture(Source, vTexCoord).xyz, 1.0);
    if (params.TotalSubFrames < 2u)
    {
        return;
    }
    else
    {
        FragColor *= bfi;
    }
}

