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
    highp float hue_degrees;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 RGBtoYIQ(highp vec3 RGB)
{
    return RGB * mat3(vec3(0.29890000820159912109375, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(0.595899999141693115234375, -0.2743999958038330078125, -0.3215999901294708251953125), vec3(0.21150000393390655517578125, -0.52289998531341552734375, 0.311399996280670166015625));
}

highp vec3 YIQtoRGB(highp vec3 YIQ)
{
    return YIQ * mat3(vec3(1.0, 0.95599997043609619140625, 0.620999991893768310546875), vec3(1.0, -0.272000014781951904296875, -0.64740002155303955078125), vec3(1.0, -1.10599994659423828125, 1.70459997653961181640625));
}

void main()
{
    highp vec3 rgb = texture(Source, vTexCoord).xyz;
    highp vec3 param = rgb;
    highp vec3 yiq = RGBtoYIQ(param);
    highp float hue_radians = params.hue_degrees * 0.01745329238474369049072265625;
    highp float hue = atan(yiq.z, yiq.y) + hue_radians;
    highp float chroma = sqrt((yiq.z * yiq.z) + (yiq.y * yiq.y));
    highp vec3 color = vec3(yiq.x, chroma * cos(hue), chroma * sin(hue));
    highp vec3 param_1 = color;
    FragColor = vec4(YIQtoRGB(param_1), 1.0);
}

