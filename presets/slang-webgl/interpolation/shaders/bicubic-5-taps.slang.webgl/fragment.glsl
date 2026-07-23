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
    highp float B;
    highp float C;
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
    highp vec2 lf = vec2(1.0) + f;
    highp vec2 lf2 = lf * lf;
    highp vec2 lf3 = lf2 * lf;
    highp vec2 rf = vec2(2.0) - f;
    highp vec2 rf2 = rf * rf;
    highp vec2 rf3 = rf2 * rf;
    highp vec2 w0 = ((((lf3 * ((-params.B) - (6.0 * params.C))) + (lf2 * ((6.0 * params.B) + (30.0 * params.C)))) + (lf * (((-12.0) * params.B) - (48.0 * params.C)))) + vec2((8.0 * params.B) + (24.0 * params.C))) / vec2(6.0);
    highp vec2 w1 = (((f3 * ((12.0 - (9.0 * params.B)) - (6.0 * params.C))) + (f2 * (((-18.0) + (12.0 * params.B)) + (6.0 * params.C)))) + vec2(6.0 - (2.0 * params.B))) / vec2(6.0);
    highp vec2 w3 = ((((rf3 * ((-params.B) - (6.0 * params.C))) + (rf2 * ((6.0 * params.B) + (30.0 * params.C)))) + (rf * (((-12.0) * params.B) - (48.0 * params.C)))) + vec2((8.0 * params.B) + (24.0 * params.C))) / vec2(6.0);
    highp vec2 w2 = ((vec2(1.0) - w0) - w1) - w3;
    highp vec2 Weight[3];
    Weight[0] = w0;
    Weight[1] = w1 + w2;
    Weight[2] = w3;
    highp vec2 Sample[3];
    Sample[0] = tc - vec2(1.0);
    Sample[1] = tc + (w2 / Weight[1]);
    Sample[2] = tc + vec2(2.0);
    Sample[0] *= invTexSize;
    Sample[1] *= invTexSize;
    Sample[2] *= invTexSize;
    highp float sampleWeight[5];
    sampleWeight[0] = Weight[1].x * Weight[0].y;
    sampleWeight[1] = Weight[0].x * Weight[1].y;
    sampleWeight[2] = Weight[1].x * Weight[1].y;
    sampleWeight[3] = Weight[2].x * Weight[1].y;
    sampleWeight[4] = Weight[1].x * Weight[2].y;
    highp vec3 Ct = texture(Source, vec2(Sample[1].x, Sample[0].y)).xyz * sampleWeight[0];
    highp vec3 Cl = texture(Source, vec2(Sample[0].x, Sample[1].y)).xyz * sampleWeight[1];
    highp vec3 Cc = texture(Source, vec2(Sample[1].x, Sample[1].y)).xyz * sampleWeight[2];
    highp vec3 Cr = texture(Source, vec2(Sample[2].x, Sample[1].y)).xyz * sampleWeight[3];
    highp vec3 Cb = texture(Source, vec2(Sample[1].x, Sample[2].y)).xyz * sampleWeight[4];
    highp float WeightMultiplier = 1.0 / ((((sampleWeight[0] + sampleWeight[1]) + sampleWeight[2]) + sampleWeight[3]) + sampleWeight[4]);
    FragColor = vec4(((((Ct + Cl) + Cc) + Cr) + Cb) * WeightMultiplier, 1.0);
}

