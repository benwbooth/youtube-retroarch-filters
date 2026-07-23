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
    highp float scanlineGain;
    highp float rgbExtraGain;
    highp float blurGain;
    highp float blurRadius;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 dot_size;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 off = dot_size * params.blurRadius;
    highp float srcGain = 1.0 - (0.75 * params.blurGain);
    highp vec4 blurred = (((texture(Source, vTexCoord) * (srcGain * (1.0 + params.rgbExtraGain))) + (texture(Source, vTexCoord + vec2(-off.x, 0.0)) * (0.25 * params.blurGain))) + (texture(Source, vTexCoord + vec2(off.x, 0.0)) * (0.25 * params.blurGain))) + (texture(Source, vTexCoord + vec2(0.0, off.y)) * (0.25 * params.blurGain));
    highp float scanLine = mod(float(int(vTexCoord.y * params.OutputSize.y)), 2.0);
    FragColor = blurred * mix(1.0, scanLine * scanLine, params.scanlineGain);
}

