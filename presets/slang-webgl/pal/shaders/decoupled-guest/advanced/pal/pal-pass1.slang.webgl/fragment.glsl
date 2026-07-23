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
uniform highp sampler2D PalPass1Feedback;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 rgb2yuv(highp vec3 rgb)
{
    return rgb * mat3(vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(-0.14712999761104583740234375, -0.2888599932193756103515625, 0.43599998950958251953125), vec3(0.6150000095367431640625, -0.51498997211456298828125, -0.100010000169277191162109375));
}

void main()
{
    highp vec3 param = texture(Source, vTexCoord).xyz;
    highp vec3 ycolor = rgb2yuv(param);
    highp vec4 pcolor = texture(PalPass1Feedback, vTexCoord);
    FragColor = vec4(ycolor.yz, pcolor.xy);
}

