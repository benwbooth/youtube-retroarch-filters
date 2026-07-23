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
};

uniform Push param;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp vec3 upsample(highp sampler2D tex, highp vec2 coord, highp vec2 offset)
{
    highp vec3 _116 = ((((texture(tex, coord + vec2(0.0, (-offset.y) * 2.0)).xyz + ((texture(tex, coord + vec2(-offset.x, -offset.y)).xyz + texture(tex, coord + vec2(offset.x, -offset.y)).xyz) * 2.0)) + texture(tex, coord + vec2((-offset.x) * 2.0, 0.0)).xyz) + texture(tex, coord + vec2(offset.x * 2.0, 0.0)).xyz) + ((texture(tex, coord + vec2(-offset.x, offset.y)).xyz + texture(tex, coord + vec2(offset.x, offset.y)).xyz) * 2.0)) + texture(tex, coord + vec2(0.0, offset.y * 2.0)).xyz;
    return _116 / vec3(12.0);
}

void main()
{
    highp vec2 offset = (param.SourceSize.zw * 0.5) * param.BLUR_RADIUS;
    highp vec2 param_1 = vTexCoord;
    highp vec2 param_2 = offset;
    FragColor = vec4(upsample(Source, param_1, param_2), 1.0);
}

