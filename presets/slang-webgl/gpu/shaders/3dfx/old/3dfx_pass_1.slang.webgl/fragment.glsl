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

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float mod2(highp float x, highp float y)
{
    return x - (y * floor(x / y));
}

void main()
{
    highp vec3 outcolor = texture(Source, vTexCoord).xyz;
    highp vec2 res;
    res.x = params.SourceSize.x;
    res.y = params.SourceSize.y;
    highp float gammaed = 0.1500000059604644775390625;
    highp float leifx_linegamma = gammaed;
    highp vec2 dithet = vTexCoord * res;
    dithet.y = vTexCoord.y * res.y;
    highp float param = dithet.y;
    highp float param_1 = 2.0;
    highp float horzline1 = mod2(param, param_1);
    if (horzline1 < 1.0)
    {
        leifx_linegamma = 0.0;
    }
    highp float leifx_gamma = (1.2999999523162841796875 - gammaed) + leifx_linegamma;
    outcolor.x = pow(outcolor.x, 1.0 / leifx_gamma);
    outcolor.y = pow(outcolor.y, 1.0 / leifx_gamma);
    outcolor.z = pow(outcolor.z, 1.0 / leifx_gamma);
    FragColor = vec4(outcolor, 1.0);
}

