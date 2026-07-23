#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp vec4 FinalViewportSize;
    highp vec4 internal1Size;
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp float phosphor_power;
    highp float phosphor_amplitude;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D phosphorFeedback;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 screen = texture(Source, vTexCoord);
    highp vec4 phosphor = texture(phosphorFeedback, vTexCoord);
    highp vec3 lum = vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625);
    highp float bscrn = dot(pow(screen.xyz, vec3(2.2000000476837158203125)), lum);
    highp float bphos = dot(pow(phosphor.xyz, vec3(2.2000000476837158203125)), lum);
    highp float t = (1.0 + (255.0 * phosphor.w)) + (fract((phosphor.z * 255.0) / 4.0) * 1024.0);
    highp float _70;
    if (t > 1023.0)
    {
        _70 = 0.0;
    }
    else
    {
        _70 = bphos * pow(t, -params.phosphor_power);
    }
    bphos = _70;
    highp vec4 _94;
    if (bscrn >= bphos)
    {
        _94 = vec4(screen.xy, (floor((screen.z * 255.0) / 4.0) * 4.0) / 255.0, 0.0039215688593685626983642578125);
    }
    else
    {
        _94 = vec4(phosphor.xy, ((floor((phosphor.z * 255.0) / 4.0) * 4.0) + floor(t / 256.0)) / 255.0, (fract(t / 256.0) * 256.0) / 255.0);
    }
    FragColor = _94;
}

