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
    highp float SIGMA;
    highp float BSIGMA;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float normpdf(highp float x, highp float sigma)
{
    return (0.3989399969577789306640625 * exp((((-0.5) * x) * x) / (sigma * sigma))) / sigma;
}

highp float normpdf3(highp vec3 v, highp float sigma)
{
    return (0.3989399969577789306640625 * exp(((-0.5) * dot(v, v)) / (sigma * sigma))) / sigma;
}

void main()
{
    highp vec2 fragcoord = vTexCoord * params.OutputSize.xy;
    highp vec3 c = texture(Source, fragcoord / params.OutputSize.xy).xyz;
    highp vec3 final_colour = vec3(0.0);
    highp float Z = 0.0;
    highp float kernel[15];
    for (int j = 0; j <= 7; j++)
    {
        highp float param = float(j);
        highp float param_1 = params.SIGMA;
        highp float _113 = normpdf(param, param_1);
        kernel[7 - j] = _113;
        kernel[7 + j] = _113;
    }
    highp float param_2 = 0.0;
    highp float param_3 = params.BSIGMA;
    highp float bZ = 1.0 / normpdf(param_2, param_3);
    for (int i = -7; i <= 7; i++)
    {
        for (int j_1 = -7; j_1 <= 7; j_1++)
        {
            highp vec3 cc = texture(Source, (fragcoord + vec2(float(i), float(j_1))) / params.OutputSize.xy).xyz;
            highp vec3 param_4 = cc - c;
            highp float param_5 = params.BSIGMA;
            highp float factor = ((normpdf3(param_4, param_5) * bZ) * kernel[7 + j_1]) * kernel[7 + i];
            Z += factor;
            final_colour += (cc * factor);
        }
    }
    FragColor = vec4(final_colour / vec3(Z), 1.0);
}

