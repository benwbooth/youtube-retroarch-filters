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
    highp vec3 cscrn = pow(screen.xyz, vec3(2.2000000476837158203125));
    highp vec3 cphos = pow(phosphor.xyz, vec3(2.2000000476837158203125));
    highp float t = (255.0 * phosphor.w) + (fract((phosphor.z * 255.0) / 4.0) * 1024.0);
    cphos *= vec3(params.phosphor_amplitude * pow(t, -params.phosphor_power));
    highp vec3 col = pow(cscrn + cphos, vec3(0.4545454680919647216796875));
    FragColor = vec4(col, 1.0);
}

