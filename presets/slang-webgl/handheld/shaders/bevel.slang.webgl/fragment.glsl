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
    highp float BEVEL_LEVEL;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 bevel(highp vec2 pos, highp vec3 color)
{
    highp float r = sqrt(dot(pos, vec2(1.0)));
    highp vec3 delta = mix(vec3(params.BEVEL_LEVEL), vec3(1.0 - params.BEVEL_LEVEL), color);
    highp vec3 weight = delta * (1.0 - r);
    return color + weight;
}

void main()
{
    highp vec2 position = fract(vTexCoord * params.SourceSize.xy);
    highp vec3 color = pow(texture(Source, vTexCoord).xyz, vec3(2.400000095367431640625));
    highp vec2 param = position;
    highp vec3 param_1 = color;
    color = clamp(bevel(param, param_1), vec3(0.0), vec3(1.0));
    FragColor = vec4(pow(color, vec3(0.4545454680919647216796875)), 1.0);
}

