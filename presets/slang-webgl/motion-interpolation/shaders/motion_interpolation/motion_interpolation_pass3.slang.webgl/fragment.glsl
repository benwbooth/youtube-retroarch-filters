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
    highp float MOTION_SCALE_FACTOR;
    highp float MOTION_MIX_FACTOR;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D Pass0;
uniform highp sampler2D OriginalHistory1;
uniform highp sampler2D Original;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 uv = vTexCoord;
    highp vec4 col = texture(Source, uv);
    highp float testShift = params.MOTION_MIX_FACTOR;
    highp vec2 FinalUvShift = texture(Pass0, uv).xy / vec2(params.MOTION_SCALE_FACTOR);
    highp vec4 previousFrame = texture(OriginalHistory1, uv - (FinalUvShift * 0.5));
    highp vec4 nextFrame = texture(Original, uv - (FinalUvShift * 0.5));
    FragColor = mix(previousFrame, nextFrame, vec4(testShift));
}

