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
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    uint FrameCount;
    highp float percent;
    highp float enable_480i;
    highp float top_field_first;
    highp float input_gamma;
};

uniform Push registers;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 res = texture(Source, vTexCoord);
    highp float y = 0.0;
    highp float tick = float(registers.FrameCount);
    if (registers.SourceSize.y > 400.0)
    {
        y = ((registers.SourceSize.y * vTexCoord.y) + (tick * registers.enable_480i)) + registers.top_field_first;
    }
    else
    {
        y = ((2.0 * registers.SourceSize.y) * vTexCoord.y) + registers.top_field_first;
    }
    if (mod(y, 1.999989986419677734375) > 0.999989986419677734375)
    {
        res = res;
    }
    else
    {
        res = vec4(registers.percent) * res;
    }
    FragColor = pow(res, vec4(registers.input_gamma));
}

