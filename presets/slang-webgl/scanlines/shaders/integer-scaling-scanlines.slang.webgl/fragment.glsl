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
    highp float ScanlineWidth;
    highp float ScreenWidth;
    highp float ScreenHeight;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp float Scale;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 InPixels = (vTexCoord * params.SourceSize.xy) * vec2(Scale);
    if (floor(mod(InPixels.y, Scale)) < params.ScanlineWidth)
    {
        FragColor = vec4(texture(Source, vTexCoord).xyz, 1.0);
    }
    else
    {
        FragColor = vec4(0.0, 0.0, 0.0, 1.0);
    }
}

