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
    highp vec2 samplePos = vTexCoord * params.SourceSize.xy;
    highp vec2 texPos1 = floor(samplePos - vec2(0.5)) + vec2(0.5);
    highp vec2 f = samplePos - texPos1;
    highp vec2 w0 = f * (vec2(-0.5) + (f * (vec2(1.0) - (f * 0.5))));
    highp vec2 w1 = vec2(1.0) + ((f * f) * (vec2(-2.5) + (f * 1.5)));
    highp vec2 w2 = f * (vec2(0.5) + (f * (vec2(2.0) - (f * 1.5))));
    highp vec2 w3 = (f * f) * (vec2(-0.5) + (f * 0.5));
    highp vec2 w12 = w1 + w2;
    highp vec2 offset12 = w2 / (w1 + w2);
    highp vec2 texPos0 = texPos1 - vec2(1.0);
    highp vec2 texPos3 = texPos1 + vec2(2.0);
    highp vec2 texPos12 = texPos1 + offset12;
    texPos0 *= params.SourceSize.zw;
    texPos3 *= params.SourceSize.zw;
    texPos12 *= params.SourceSize.zw;
    highp vec4 c00 = texture(Source, vec2(texPos0.x, texPos0.y));
    highp vec4 c10 = texture(Source, vec2(texPos12.x, texPos0.y));
    highp vec4 c20 = texture(Source, vec2(texPos3.x, texPos0.y));
    highp vec4 c01 = texture(Source, vec2(texPos0.x, texPos12.y));
    highp vec4 c11 = texture(Source, vec2(texPos12.x, texPos12.y));
    highp vec4 c21 = texture(Source, vec2(texPos3.x, texPos12.y));
    highp vec4 c02 = texture(Source, vec2(texPos0.x, texPos3.y));
    highp vec4 c12 = texture(Source, vec2(texPos12.x, texPos3.y));
    highp vec4 c22 = texture(Source, vec2(texPos3.x, texPos3.y));
    highp vec3 wx = vec3(w0.x, w12.x, w3.x);
    highp vec3 wy = vec3(w0.y, w12.y, w3.y);
    highp vec4 c1 = mat3x4(vec4(c00), vec4(c10), vec4(c20)) * wx;
    highp vec4 c2 = mat3x4(vec4(c01), vec4(c11), vec4(c21)) * wx;
    highp vec4 c3 = mat3x4(vec4(c02), vec4(c12), vec4(c22)) * wx;
    FragColor = mat3x4(vec4(c1), vec4(c2), vec4(c3)) * wy;
}

