#version 300 es
precision highp float;
precision highp int;

const float _17[5] = float[](0.0, 1.0, 2.0, 3.0, 4.0);
const float _24[5] = float[](0.134658336639404296875, 0.1305153369903564453125, 0.118835575878620147705078125, 0.10164546966552734375, 0.08167444169521331787109375);

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
};

uniform Push registers;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec2 lower_bound;
in highp vec2 upper_bound;
in highp vec2 texel;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 out_color = texture(Source, clamp(vTexCoord, lower_bound, upper_bound)) * _24[0];
    for (int i = 1; i < 5; i++)
    {
        out_color.w += (texture(Source, clamp(vTexCoord + vec2(_17[i] * texel.x, 0.0), lower_bound, upper_bound)).w * _24[i]);
        out_color.w += (texture(Source, clamp(vTexCoord - vec2(_17[i] * texel.x, 0.0), lower_bound, upper_bound)).w * _24[i]);
    }
    FragColor = out_color;
}

