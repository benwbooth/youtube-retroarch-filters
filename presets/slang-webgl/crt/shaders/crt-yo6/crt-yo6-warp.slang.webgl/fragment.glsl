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

uniform highp sampler2D TEX_CRT;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 _packed = texture(TEX_CRT, vTexCoord).xyz;
    highp vec2 dudv = ((_packed.xy * 255.0) / vec2(16.0)) - vec2(7.0);
    highp vec2 uv0 = vTexCoord * params.SourceSize.xy;
    highp vec2 uv = (uv0 + dudv) / params.SourceSize.xy;
    FragColor = vec4(texture(Source, uv).xyz * _packed.z, 1.0);
}

