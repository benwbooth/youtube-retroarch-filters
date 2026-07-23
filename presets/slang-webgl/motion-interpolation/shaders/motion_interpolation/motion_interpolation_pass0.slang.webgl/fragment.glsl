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
};

uniform Push params;

uniform highp sampler2D OriginalHistory1;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float PixV(highp sampler2D Target, highp vec2 Shift, highp vec2 iuv, highp vec2 texelSize)
{
    highp vec4 c = texture(Target, iuv);
    c += texture(Target, (iuv + Shift) + (vec2(1.0, 0.0) * texelSize));
    c += texture(Target, (iuv + Shift) + (vec2(0.0, 1.0) * texelSize));
    c += texture(Target, (iuv + Shift) + (vec2(-1.0, 0.0) * texelSize));
    c += texture(Target, (iuv + Shift) + (vec2(0.0, -1.0) * texelSize));
    return (c.x + c.y) + c.z;
}

void main()
{
    highp vec2 uv = vTexCoord;
    highp vec2 texelSize = params.SourceSize.zw;
    highp vec2 param = vec2(0.0);
    highp vec2 param_1 = uv;
    highp vec2 param_2 = texelSize;
    highp float PrevValue = PixV(OriginalHistory1, param, param_1, param_2);
    highp vec2 param_3 = vec2(0.0);
    highp vec2 param_4 = uv;
    highp vec2 param_5 = texelSize;
    highp float LastMatch = abs(PrevValue - PixV(Source, param_3, param_4, param_5));
    highp vec2 FinalUvShift;
    for (int Circle = 1; Circle < 4; Circle++)
    {
        for (int j = 0; j < (4 * Circle); j++)
        {
            highp float circleF = float(Circle);
            highp float jF = float(j);
            highp float FirstValue = 6.280000209808349609375 / (4.0 * circleF);
            highp vec2 CheckUvShift = vec2(sin(FirstValue * jF), cos(FirstValue * jF));
            highp vec2 param_6 = (CheckUvShift * texelSize) * circleF;
            highp vec2 param_7 = uv;
            highp vec2 param_8 = texelSize;
            highp float currentValue = PixV(Source, param_6, param_7, param_8);
            highp float _181 = abs(PrevValue - currentValue);
            highp float CheckValue = _181;
            if (_181 < LastMatch)
            {
                LastMatch = CheckValue;
                FinalUvShift = CheckUvShift;
            }
        }
    }
    FragColor = vec4(FinalUvShift, 0.0, 1.0);
}

