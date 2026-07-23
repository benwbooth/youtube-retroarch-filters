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
    highp float BlurWeightH;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 PIXEL_SIZE = params.SourceSize.zw;
    highp vec4 C = texture(Source, vTexCoord);
    highp float L = 0.0;
    highp float J = 0.0;
    for (int i = 1; float(i) <= params.BlurWeightH; i++)
    {
        L = 1.0 / float(i);
        J = (0.5 * float(i)) * PIXEL_SIZE.x;
        C = mix(C, mix(texture(Source, vTexCoord + vec2(J, 0.0)), texture(Source, vTexCoord - vec2(J, 0.0)), vec4(0.5)), vec4(L));
    }
    FragColor = C;
}

