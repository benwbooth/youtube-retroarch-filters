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
    highp float BLUR_RADIUS;
    highp float BLOOM_THRESHOLD;
};

uniform Push param;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp vec3 downsample(highp sampler2D tex, highp vec2 coord, highp vec2 offset)
{
    return ((((texture(tex, coord - offset).xyz + texture(tex, coord + vec2(offset.x, -offset.y)).xyz) + (texture(tex, coord).xyz * 4.0)) + texture(tex, coord + offset).xyz) + texture(tex, coord - vec2(offset.x, -offset.y)).xyz) * 0.125;
}

void main()
{
    highp vec2 offset = (param.OutputSize.zw * 0.5) * param.BLUR_RADIUS;
    highp vec2 param_1 = vTexCoord;
    highp vec2 param_2 = offset;
    FragColor = vec4(pow(downsample(Source, param_1, param_2), vec3(param.BLOOM_THRESHOLD)), 1.0);
}

