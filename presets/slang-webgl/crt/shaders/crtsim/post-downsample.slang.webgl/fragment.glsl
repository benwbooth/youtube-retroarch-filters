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
    highp float bloom_scale_down;
};

uniform Push params;

uniform highp sampler2D Original;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 bloom = vec4(0.0);
    highp vec2 BloomScale = vec2(params.bloom_scale_down);
    bloom += texture(Original, vTexCoord + (vec2(0.0) * BloomScale));
    bloom += texture(Original, vTexCoord + (vec2(0.0, 1.0) * BloomScale));
    bloom += texture(Original, vTexCoord + (vec2(0.0, -1.0) * BloomScale));
    bloom += texture(Original, vTexCoord + (vec2(-0.86602497100830078125, 0.5) * BloomScale));
    bloom += texture(Original, vTexCoord + (vec2(-0.86602497100830078125, -0.5) * BloomScale));
    bloom += texture(Original, vTexCoord + (vec2(0.86602497100830078125, 0.5) * BloomScale));
    bloom += texture(Original, vTexCoord + (vec2(0.86602497100830078125, -0.5) * BloomScale));
    bloom *= 0.14285714924335479736328125;
    FragColor = bloom;
}

