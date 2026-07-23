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
    highp float LUT_selector_param;
    highp float H_InputGamma;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D SamplerLUT1;
uniform highp sampler2D SamplerLUT2;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 mixfix(highp vec3 a, highp vec3 b, highp float c)
{
    highp vec3 _23;
    if (a.z < 1.0)
    {
        _23 = mix(a, b, vec3(c));
    }
    else
    {
        _23 = a;
    }
    return _23;
}

void main()
{
    highp vec3 imgColor = texture(Source, vTexCoord).xyz;
    highp vec3 color;
    if (params.LUT_selector_param < 0.5)
    {
        color = imgColor;
    }
    else
    {
        highp vec3 color2 = vec3(0.0);
        highp float mixer = 0.0;
        highp float red = ((imgColor.x * 31.0) + 0.4999000132083892822265625) / 1024.0;
        highp float green = ((imgColor.y * 31.0) + 0.4999000132083892822265625) / 32.0;
        highp float blue1 = (floor(imgColor.z * 31.0) / 32.0) + red;
        highp float blue2 = (ceil(imgColor.z * 31.0) / 32.0) + red;
        mixer = clamp(max((imgColor.z - blue1) / (blue2 - blue1), 0.0), 0.0, 32.0);
        highp vec3 color1;
        if (params.LUT_selector_param < 1.5)
        {
            color1 = texture(SamplerLUT1, vec2(blue1, green)).xyz;
            color2 = texture(SamplerLUT1, vec2(blue2, green)).xyz;
        }
        else
        {
            color1 = texture(SamplerLUT2, vec2(blue1, green)).xyz;
            color2 = texture(SamplerLUT2, vec2(blue2, green)).xyz;
        }
        highp vec3 param = color1;
        highp vec3 param_1 = color2;
        highp float param_2 = mixer;
        color = mixfix(param, param_1, param_2);
    }
    FragColor = vec4(pow(color, vec3(params.H_InputGamma, params.H_InputGamma, params.H_InputGamma)), 1.0);
}

