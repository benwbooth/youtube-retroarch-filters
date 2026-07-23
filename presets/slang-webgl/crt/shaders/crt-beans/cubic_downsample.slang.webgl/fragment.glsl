#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO _222;

struct Push
{
    highp vec4 SourceSize;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 pos = vTexCoord * params.SourceSize.xy;
    highp vec2 center = floor(pos - vec2(0.5)) + vec2(0.5);
    highp vec2 x = (pos - center) + vec2(1.0);
    highp vec2 weight0 = ((x * x) * ((abs(x) * 0.25) - vec2(0.75))) + vec2(1.0);
    x = pos - center;
    highp vec2 weight1 = ((x * x) * ((abs(x) * 0.25) - vec2(0.75))) + vec2(1.0);
    x = (pos - center) - vec2(1.0);
    highp vec2 weight2 = ((x * x) * ((abs(x) * 0.25) - vec2(0.75))) + vec2(1.0);
    x = (pos - center) - vec2(2.0);
    highp vec2 weight3 = ((x * x) * ((abs(x) * 0.25) - vec2(0.75))) + vec2(1.0);
    highp vec2 scale0 = weight0 + weight1;
    highp vec2 scale1 = weight2 + weight3;
    highp vec2 coord0 = ((center - vec2(1.0)) + (weight1 / scale0)) * params.SourceSize.zw;
    highp vec2 coord1 = ((center + vec2(1.0)) + (weight3 / scale1)) * params.SourceSize.zw;
    highp vec3 value = (((textureLod(Source, vec2(coord0.x, coord0.y), 0.0).xyz * scale0.x) + (textureLod(Source, vec2(coord1.x, coord0.y), 0.0).xyz * scale1.x)) * scale0.y) + (((textureLod(Source, vec2(coord0.x, coord1.y), 0.0).xyz * scale0.x) + (textureLod(Source, vec2(coord1.x, coord1.y), 0.0).xyz * scale1.x)) * scale1.y);
    highp vec2 weight_sum = scale0 + scale1;
    value /= vec3(weight_sum.x * weight_sum.y);
    FragColor = vec4(value, 1.0);
}

