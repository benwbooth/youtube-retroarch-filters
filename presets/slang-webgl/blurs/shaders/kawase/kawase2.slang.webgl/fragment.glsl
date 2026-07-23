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
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp vec4 reSample(highp float d, highp vec2 uv, highp sampler2D decal)
{
    highp vec2 step1 = (vec2(d) + vec2(0.5)) * params.SourceSize.zw;
    highp vec4 color = vec4(0.0);
    color += (texture(decal, uv + step1) / vec4(4.0));
    color += (texture(decal, uv - step1) / vec4(4.0));
    highp vec2 step2 = step1;
    step2.x = -step2.x;
    color += (texture(decal, uv + step2) / vec4(4.0));
    color += (texture(decal, uv - step2) / vec4(4.0));
    return color;
}

void main()
{
    highp float param = 2.0;
    highp vec2 param_1 = vTexCoord;
    FragColor = reSample(param, param_1, Source);
}

