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
    highp float combFilter;
    highp float phaseOffset;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp float colorPhase;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp float current = texture(Source, vTexCoord).x;
    highp float signal;
    highp float I;
    highp float Q;
    if (params.combFilter > 0.0)
    {
        highp float prev6 = texture(Source, vTexCoord - vec2(6.0 / ((params.OutputSize.x * params.SourceSize.x) * params.SourceSize.z), 0.0)).x;
        signal = (current + prev6) * 0.5;
        highp float chromaSignal = current - signal;
        I = (chromaSignal * cos(colorPhase * 0.52359879016876220703125)) * 2.0;
        Q = (chromaSignal * sin(colorPhase * 0.52359879016876220703125)) * 2.0;
    }
    else
    {
        signal = current;
        I = (signal * cos(colorPhase * 0.52359879016876220703125)) * 2.0;
        Q = (signal * sin(colorPhase * 0.52359879016876220703125)) * 2.0;
    }
    FragColor = vec4(signal, I, Q, 1.0);
}

