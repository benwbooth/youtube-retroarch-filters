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

uniform highp sampler2D autocrop_compute;
uniform highp sampler2D autocrop_precut;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec2 zoom(highp vec2 co, highp float zoom_factor)
{
    return vec2(0.5) + ((co - vec2(0.5)) / vec2(zoom_factor));
}

void main()
{
    highp vec2 co = vTexCoord;
    if (global.AUTOCROP_MAX > 0.0)
    {
        highp float z = texture(autocrop_compute, vec2(0.125)).w;
        highp vec2 param = co;
        highp float param_1 = z;
        co = zoom(param, param_1);
    }
    FragColor = vec4(texture(autocrop_precut, co).xyz, 1.0);
}

