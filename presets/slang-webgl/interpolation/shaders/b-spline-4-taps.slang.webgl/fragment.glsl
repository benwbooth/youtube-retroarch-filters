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

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 texSize = params.SourceSize.xy;
    highp vec2 invTexSize = vec2(1.0) / texSize;
    highp vec2 iTc = vTexCoord * texSize;
    highp vec2 tc = floor(iTc - vec2(0.5)) + vec2(0.5);
    highp vec2 f = iTc - tc;
    highp vec2 f2 = f * f;
    highp vec2 f3 = f2 * f;
    highp vec2 of = vec2(1.0) - f;
    highp vec2 of2 = of * of;
    highp vec2 of3 = of2 * of;
    highp vec2 w0 = of3 / vec2(6.0);
    highp vec2 w1 = ((vec2(4.0) + (f3 * 3.0)) - (f2 * 6.0)) / vec2(6.0);
    highp vec2 w2 = ((vec2(4.0) + (of3 * 3.0)) - (of2 * 6.0)) / vec2(6.0);
    highp vec2 w3 = f3 / vec2(6.0);
    highp vec2 Weight[2];
    Weight[0] = w0 + w1;
    Weight[1] = w2 + w3;
    highp vec2 Sample[2];
    Sample[0] = tc - (vec2(1.0) - (w1 / Weight[0]));
    Sample[1] = (tc + vec2(1.0)) + (w3 / Weight[1]);
    Sample[0] *= invTexSize;
    Sample[1] *= invTexSize;
    highp float sampleWeight[4];
    sampleWeight[0] = Weight[0].x * Weight[0].y;
    sampleWeight[1] = Weight[1].x * Weight[0].y;
    sampleWeight[2] = Weight[0].x * Weight[1].y;
    sampleWeight[3] = Weight[1].x * Weight[1].y;
    highp vec3 Ctl = texture(Source, vec2(Sample[0].x, Sample[0].y)).xyz * sampleWeight[0];
    highp vec3 Ctr = texture(Source, vec2(Sample[1].x, Sample[0].y)).xyz * sampleWeight[1];
    highp vec3 Cbl = texture(Source, vec2(Sample[0].x, Sample[1].y)).xyz * sampleWeight[2];
    highp vec3 Cbr = texture(Source, vec2(Sample[1].x, Sample[1].y)).xyz * sampleWeight[3];
    FragColor = vec4(((Ctl + Ctr) + Cbl) + Cbr, 1.0);
}

