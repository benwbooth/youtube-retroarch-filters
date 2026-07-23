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

in highp vec4 TexCoord01;
in highp vec4 TexCoord23;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 texel0 = texture(Source, TexCoord01.xy).xyz;
    highp vec3 texel1 = texture(Source, TexCoord01.zw).xyz;
    highp vec3 texel2 = texture(Source, TexCoord23.xy).xyz;
    highp vec3 texel3 = texture(Source, TexCoord23.zw).xyz;
    highp vec3 outTexel = (((texel0 + texel1) + texel2) + texel3) / vec3(4.0);
    FragColor = vec4(outTexel, 1.0);
}

