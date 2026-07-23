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
    highp float ADAPT_SPEED;
};

uniform Push param;

uniform highp sampler2D MovingAverageFeedback;
uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

void main()
{
    FragColor = vec4(mix(texture(MovingAverageFeedback, vTexCoord).xyz, textureLod(Source, vTexCoord, 9000.099609375).xyz, vec3(param.ADAPT_SPEED)), 1.0);
}

