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

uniform highp sampler2D SamplerLUT;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 mixfix(highp vec4 a, highp vec4 b, highp float c)
{
    highp vec4 _23;
    if (a.z < 1.0)
    {
        _23 = mix(a, b, vec4(c));
    }
    else
    {
        _23 = a;
    }
    return _23;
}

void main()
{
    highp vec2 LUT_Size = vec2(textureSize(SamplerLUT, 0));
    highp vec4 imgColor = texture(Source, vTexCoord);
    highp float red = ((imgColor.x * (LUT_Size.y - 1.0)) + 0.4999000132083892822265625) / (LUT_Size.y * LUT_Size.y);
    highp float green = ((imgColor.y * (LUT_Size.y - 1.0)) + 0.4999000132083892822265625) / LUT_Size.y;
    highp float blue1 = (floor(imgColor.z * (LUT_Size.y - 1.0)) / LUT_Size.y) + red;
    highp float blue2 = (ceil(imgColor.z * (LUT_Size.y - 1.0)) / LUT_Size.y) + red;
    highp float mixer = clamp(max((imgColor.z - blue1) / (blue2 - blue1), 0.0), 0.0, 32.0);
    highp vec4 color1 = texture(SamplerLUT, vec2(blue1, green));
    highp vec4 color2 = texture(SamplerLUT, vec2(blue2, green));
    highp vec4 param = color1;
    highp vec4 param_1 = color2;
    highp float param_2 = mixer;
    FragColor = mixfix(param, param_1, param_2);
}

