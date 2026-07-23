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
    highp float F_COL;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float tau;
highp mat3 rgb2yiq;

highp vec2 Oscillator(highp float Fo, highp float Fs, highp float n)
{
    highp float phase = ((tau * Fo) * floor(n)) / Fs;
    return vec2(cos(phase), sin(phase));
}

void main()
{
    tau = 6.283185482025146484375;
    rgb2yiq = mat3(vec3(0.2989999949932098388671875, 0.596000015735626220703125, 0.2109999954700469970703125), vec3(0.58700001239776611328125, -0.273999989032745361328125, -0.5230000019073486328125), vec3(0.114000000059604644775390625, -0.3219999969005584716796875, 0.3120000064373016357421875));
    highp float Fs = params.SourceSize.x;
    highp float Fcol = Fs * params.F_COL;
    highp float n = floor(vTexCoord.x * params.OutputSize.x);
    highp vec3 cRGB = texture(Source, vTexCoord).xyz;
    highp vec3 cYIQ = rgb2yiq * cRGB;
    highp float param = Fcol;
    highp float param_1 = Fs;
    highp float param_2 = n;
    highp vec2 cOsc = Oscillator(param, param_1, param_2);
    highp float sig = cYIQ.x + dot(cOsc, cYIQ.yz);
    FragColor = vec4(sig, 0.0, 0.0, 0.0);
}

