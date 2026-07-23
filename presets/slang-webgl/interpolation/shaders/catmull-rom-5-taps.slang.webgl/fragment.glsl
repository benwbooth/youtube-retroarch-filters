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
    highp vec2 w0 = f2 - ((f3 + f) * 0.5);
    highp vec2 w1 = ((f3 * 1.5) - (f2 * 2.5)) + vec2(1.0);
    highp vec2 w3 = (f3 - f2) * 0.5;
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
    highp vec3 CT = texture(Source, vec2(Sample[1].x, Sample[0].y)).xyz;
    highp vec3 CL = texture(Source, vec2(Sample[0].x, Sample[1].y)).xyz;
    highp vec3 CC = texture(Source, vec2(Sample[1].x, Sample[1].y)).xyz;
    highp vec3 CR = texture(Source, vec2(Sample[2].x, Sample[1].y)).xyz;
    highp vec3 CB = texture(Source, vec2(Sample[1].x, Sample[2].y)).xyz;
    highp vec3 Ct = CT * sampleWeight[0];
    highp vec3 Cl = CL * sampleWeight[1];
    highp vec3 Cc = CC * sampleWeight[2];
    highp vec3 Cr = CR * sampleWeight[3];
    highp vec3 Cb = CB * sampleWeight[4];
    highp float WeightMultiplier = 1.0 / ((((sampleWeight[0] + sampleWeight[1]) + sampleWeight[2]) + sampleWeight[3]) + sampleWeight[4]);
    highp vec3 color = ((((Ct + Cl) + Cc) + Cr) + Cb) * WeightMultiplier;
    highp vec3 aux = color;
    highp vec3 min_sample = min(min(min(CC, CT), CL), min(CR, CB));
    highp vec3 max_sample = max(max(max(CC, CT), CL), max(CR, CB));
    color = clamp(color, min_sample, max_sample);
    color = mix(aux, color, step(vec3(0.0), ((CL - CC) * (CC - CR)) + ((CB - CC) * (CC - CT))));
    FragColor = vec4(color, 1.0);
}

