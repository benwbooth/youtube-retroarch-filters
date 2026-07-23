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
    highp float sharpness;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec2 f(highp vec2 x, highp float n)
{
    highp float c = (2.0 / (1.0 - params.sharpness)) - 1.0;
    return pow(x, vec2(c)) / vec2(pow(n, c - 1.0));
}

void main()
{
    highp vec2 SStep = (vTexCoord * params.SourceSize.xy) + vec2(0.5);
    highp vec2 SStepInt = floor(SStep);
    highp vec2 SStepFra = SStep - SStepInt;
    highp vec2 param = SStepFra;
    highp float param_1 = 0.5;
    highp vec2 f0 = f(param, param_1);
    highp vec2 param_2 = vec2(1.0) - SStepFra;
    highp float param_3 = 0.5;
    highp vec2 f2 = vec2(1.0) - f(param_2, param_3);
    bvec2 _83 = greaterThanEqual(SStepFra, vec2(0.5));
    SStep = ((vec2(_83.x ? f2.x : f0.x, _83.y ? f2.y : f0.y) + SStepInt) - vec2(0.5)) * params.SourceSize.zw;
    FragColor = texture(Source, SStep);
}

