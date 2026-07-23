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
    highp float bloom_scale_up;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 bloom = vec4(0.0);
    highp vec2 BloomScale = vec2(params.bloom_scale_up);
    bloom += texture(Source, vTexCoord + (vec2(0.0) * BloomScale));
    bloom += texture(Source, vTexCoord + (vec2(1.0, 0.0) * BloomScale));
    bloom += texture(Source, vTexCoord + (vec2(-1.0, 0.0) * BloomScale));
    bloom += texture(Source, vTexCoord + (vec2(0.5, -0.86602497100830078125) * BloomScale));
    bloom += texture(Source, vTexCoord + (vec2(-0.5, -0.86602497100830078125) * BloomScale));
    bloom += texture(Source, vTexCoord + (vec2(0.5, 0.86602497100830078125) * BloomScale));
    bloom += texture(Source, vTexCoord + (vec2(-0.5, 0.86602497100830078125) * BloomScale));
    bloom *= 0.14285714924335479736328125;
    FragColor = bloom;
}

