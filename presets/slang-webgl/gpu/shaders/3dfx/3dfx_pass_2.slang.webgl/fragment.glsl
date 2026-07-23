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
    highp float GAMMA_LEVEL;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 outcolor = texture(Source, vTexCoord).xyz;
    highp vec2 res;
    res.x = params.SourceSize.x;
    res.y = params.SourceSize.y;
    outcolor.x = pow(outcolor.x, 1.0 / params.GAMMA_LEVEL);
    outcolor.y = pow(outcolor.y, 1.0 / params.GAMMA_LEVEL);
    outcolor.z = pow(outcolor.z, 1.0 / params.GAMMA_LEVEL);
    FragColor = vec4(outcolor, 1.0);
}

