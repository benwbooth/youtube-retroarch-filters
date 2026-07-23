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

in highp vec2 textureCoords;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

void main()
{
    highp vec2 locationWithinTexel = fract(textureCoords);
    highp vec2 texelsPerPixel = params.OutputSize.zw * params.SourceSize.xy;
    highp vec2 interpolationAmount = clamp(locationWithinTexel / texelsPerPixel, vec2(0.0), vec2(0.5)) + clamp(((locationWithinTexel - vec2(1.0)) / texelsPerPixel) + vec2(0.5), vec2(0.0), vec2(0.5));
    highp vec2 finalTextureCoords = (floor(textureCoords) + interpolationAmount) * params.SourceSize.zw;
    FragColor = vec4(texture(Source, finalTextureCoords).xyz, 1.0);
}

