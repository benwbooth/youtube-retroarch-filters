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
    highp float LEIFX_BLURFACTOR;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 outcolor = texture(Source, vTexCoord).xyz;
    highp vec2 pixel;
    pixel.x = params.SourceSize.z;
    pixel.y = params.SourceSize.w;
    highp vec3 pixel1 = texture(Source, vTexCoord + vec2(pixel.x * 0.1500000059604644775390625, 0.0)).xyz;
    highp vec3 pixel2 = texture(Source, vTexCoord + vec2((-pixel.x) * 0.2199999988079071044921875, 0.0)).xyz;
    highp vec3 pixel0 = texture(Source, vTexCoord + vec2(0.0)).xyz;
    highp float gary1 = dot(pixel1, vec3(1.0));
    highp float gary2 = dot(pixel2, vec3(1.0));
    highp float mean = 1.0;
    mean = gary1 - gary2;
    if (mean < 0.0)
    {
        mean *= (-1.0);
    }
    if (mean > 1.0)
    {
        mean = 1.0;
    }
    mean = pow(mean, params.LEIFX_BLURFACTOR);
    if (mean > 1.0)
    {
        mean = 1.0;
    }
    highp float blendy = 1.0 - mean;
    highp float blenda = 1.0 - blendy;
    pixel0 /= vec3(3.0);
    pixel1 /= vec3(3.0);
    pixel2 /= vec3(3.0);
    highp vec3 pixelblend = (pixel0 + pixel1) + pixel2;
    outcolor = (pixelblend * blendy) + (outcolor * blenda);
    FragColor = vec4(outcolor, 1.0);
}

