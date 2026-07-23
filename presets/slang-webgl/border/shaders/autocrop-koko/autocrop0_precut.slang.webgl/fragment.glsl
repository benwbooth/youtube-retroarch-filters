#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp float AUTOCROP_MAX;
    highp float AUTOCROP_MIN;
    highp float AUTOCROP_SAMPLES;
    highp float AUTOCROP_SAMPLE_SIZE;
    highp float AUTOCROP_TRANSITION_SPEED;
    highp float AUTOCROP_STEADINESS;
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

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 co = vTexCoord;
    if (global.AUTOCROP_MAX > 0.0)
    {
        co = clamp(co, params.OriginalSize.zw * global.AUTOCROP_MIN, vec2(1.0) - (params.OriginalSize.zw * global.AUTOCROP_MIN));
    }
    FragColor = vec4(texture(Source, co).xyz, 1.0);
}

