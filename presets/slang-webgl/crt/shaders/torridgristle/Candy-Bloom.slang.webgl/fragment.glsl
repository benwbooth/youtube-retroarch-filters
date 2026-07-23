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
    highp float GlowLevel;
    highp float GlowTightness;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D candy_ref;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 Picture = texture(Source, vTexCoord).xyz;
    highp float MaxRGB = max(Picture.x, max(Picture.y, Picture.z));
    highp float MinRGB = min(Picture.x, min(Picture.y, Picture.z));
    highp float YIQLuminance = ((0.2989999949932098388671875 * Picture.x) + (0.58700001239776611328125 * Picture.y)) + (0.114000000059604644775390625 * Picture.z);
    Picture /= vec3(MaxRGB);
    Picture = clamp(Picture, vec3(0.0), vec3(1.0));
    FragColor = vec4(mix(texture(candy_ref, vTexCoord).xyz, Picture, vec3(mix(1.0 - pow(1.0 - YIQLuminance, 2.0), YIQLuminance * YIQLuminance, params.GlowTightness) * params.GlowLevel)), 1.0);
}

