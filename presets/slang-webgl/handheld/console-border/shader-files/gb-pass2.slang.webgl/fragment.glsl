#version 300 es
precision highp float;
precision highp int;

const float _17[5] = float[](0.0, 1.0, 2.0, 3.0, 4.0);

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
    highp float shadow_blur1;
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
    highp float weights[5] = float[](0.12999999523162841796875, 0.12999999523162841796875, 0.12999999523162841796875 - (registers.shadow_blur1 / 100.0), 0.12999999523162841796875 - ((3.0 * registers.shadow_blur1) / 100.0), 0.12999999523162841796875 - ((5.0 * registers.shadow_blur1) / 100.0));
    highp vec4 out_color = texture(Source, clamp(vTexCoord, lower_bound, upper_bound)) * weights[0];
    for (int i = 1; i < 5; i++)
    {
        out_color.w += (texture(Source, clamp(vTexCoord + vec2(_17[i] * texel.x, 0.0), lower_bound, upper_bound)).w * weights[i]);
        out_color.w += (texture(Source, clamp(vTexCoord - vec2(_17[i] * texel.x, 0.0), lower_bound, upper_bound)).w * weights[i]);
    }
    FragColor = out_color;
}

