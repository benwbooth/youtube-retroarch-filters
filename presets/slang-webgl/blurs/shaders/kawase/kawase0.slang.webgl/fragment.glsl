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
    highp float bloom_threshold;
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

highp vec3 RGBtoYIQ(highp vec3 RGB)
{
    return RGB * mat3(vec3(0.29890000820159912109375, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(0.595899999141693115234375, -0.2743999958038330078125, -0.3215999901294708251953125), vec3(0.21150000393390655517578125, -0.52289998531341552734375, 0.311399996280670166015625));
}

highp vec3 YIQtoRGB(highp vec3 YIQ)
{
    return YIQ * mat3(vec3(1.0, 0.95599997043609619140625, 0.620999991893768310546875), vec3(1.0, -0.272000014781951904296875, -0.64740002155303955078125), vec3(1.0, -1.10599994659423828125, 1.70459997653961181640625));
}

void main()
{
    highp float param = 0.0;
    highp vec2 param_1 = vTexCoord;
    highp vec3 param_2 = reSample(param, param_1, Source).xyz;
    highp vec3 param_3 = RGBtoYIQ(param_2) - vec3(params.bloom_threshold, 0.0, 0.0);
    FragColor = vec4(YIQtoRGB(param_3), 1.0);
}

