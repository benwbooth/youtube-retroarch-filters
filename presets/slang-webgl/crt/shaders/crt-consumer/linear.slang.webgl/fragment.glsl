#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    highp float u_gamma;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 res = texture(Source, vTexCoord).xyz;
    highp vec3 _34 = pow(res, vec3(params.u_gamma));
    FragColor.x = _34.x;
    FragColor.y = _34.y;
    FragColor.z = _34.z;
}

