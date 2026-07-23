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
    highp float opacity;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 frame = texture(Source, vTexCoord);
    highp vec2 fragpos = floor(vTexCoord * params.OutputSize.xy);
    highp vec4 background;
    if (mod(fragpos.y, 2.0) == 0.0)
    {
        background = vec4(0.0, 0.0, 0.0, 1.0);
    }
    else
    {
        background = vec4(1.0, 1.0, 1.0, 0.0);
    }
    if (params.OutputSize.y > 1600.0)
    {
        if (mod(fragpos.y, 4.0) < 2.0)
        {
            background = vec4(0.0, 0.0, 0.0, 1.0);
        }
        else
        {
            background = vec4(1.0, 1.0, 1.0, 0.0);
        }
    }
    background.w *= (params.opacity / 100.0);
    FragColor = mix(frame, background, vec4(background.w));
}

