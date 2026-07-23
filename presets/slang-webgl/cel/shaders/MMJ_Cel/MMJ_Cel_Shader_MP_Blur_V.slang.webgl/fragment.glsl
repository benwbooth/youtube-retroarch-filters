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
    highp vec4 MMJ_BlurPass_HSize;
    highp vec4 OriginalSize;
    highp float BlurWeightV;
};

uniform Push params;

uniform highp sampler2D MMJ_BlurPass_H;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 PIXEL_SIZE = params.OriginalSize.zw;
    highp vec4 C = texture(MMJ_BlurPass_H, vTexCoord);
    highp float L = 0.0;
    highp float J = 0.0;
    for (int i = 1; float(i) <= params.BlurWeightV; i++)
    {
        L = 1.0 / float(i);
        J = (0.5 * float(i)) * PIXEL_SIZE.y;
        C = mix(C, mix(texture(MMJ_BlurPass_H, vTexCoord + vec2(0.0, J)), texture(MMJ_BlurPass_H, vTexCoord - vec2(0.0, J)), vec4(0.5)), vec4(L));
    }
    FragColor = C;
}

