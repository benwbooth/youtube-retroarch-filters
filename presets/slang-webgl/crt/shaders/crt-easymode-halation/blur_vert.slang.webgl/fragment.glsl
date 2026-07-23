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
    highp vec3 col = vec3(0.0);
    highp float dy = params.SourceSize.w;
    highp float k_total = 0.0;
    for (int i = -4; i <= 4; i++)
    {
        highp float k = exp(((-0.3499999940395355224609375) * float(i)) * float(i));
        k_total += k;
        col += (texture(Source, vTexCoord + vec2(0.0, float(i) * dy)).xyz * k);
    }
    FragColor = vec4(col / vec3(k_total), 1.0);
}

