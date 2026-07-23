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
    highp float BIL_FALLBACK;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 loc;
in highp vec4 t1;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float luma(highp vec3 color)
{
    return dot(color, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
}

highp vec3 bilinear(highp float p, highp float q, highp vec3 A, highp vec3 B, highp vec3 C, highp vec3 D)
{
    return (((A * ((1.0 - p) * (1.0 - q))) + (B * (p * (1.0 - q)))) + (C * ((1.0 - p) * q))) + (D * (p * q));
}

void main()
{
    highp vec2 pos = fract(loc) - vec2(0.5);
    highp vec2 dir = sign(pos);
    highp vec2 g1 = dir * t1.xy;
    highp vec2 g2 = dir * t1.zw;
    highp vec3 A = texture(Source, vTexCoord).xyz;
    highp vec3 B = texture(Source, vTexCoord + g1).xyz;
    highp vec3 C = texture(Source, vTexCoord + g2).xyz;
    highp vec3 D = texture(Source, (vTexCoord + g1) + g2).xyz;
    highp vec3 param = A;
    highp float a = luma(param);
    highp vec3 param_1 = B;
    highp float b = luma(param_1);
    highp vec3 param_2 = C;
    highp float c = luma(param_2);
    highp vec3 param_3 = D;
    highp float d = luma(param_3);
    highp float p = abs(pos.x);
    highp float q = abs(pos.y);
    highp float k = distance(pos, g1 * params.SourceSize.xy);
    highp float l = distance(pos, g2 * params.SourceSize.xy);
    highp float wd1 = abs(a - d);
    highp float wd2 = abs(b - c);
    highp float param_4 = p;
    highp float param_5 = q;
    highp vec3 param_6 = A;
    highp vec3 param_7 = B;
    highp vec3 param_8 = C;
    highp vec3 param_9 = D;
    highp vec3 color = bilinear(param_4, param_5, param_6, param_7, param_8, param_9);
    if (wd1 < wd2)
    {
        if (k < l)
        {
            C = (A + D) - B;
        }
        else
        {
            B = (A + D) - C;
        }
    }
    else
    {
        if (wd1 > wd2)
        {
            D = (B + C) - A;
        }
    }
    highp float param_10 = p;
    highp float param_11 = q;
    highp vec3 param_12 = A;
    highp vec3 param_13 = B;
    highp vec3 param_14 = C;
    highp vec3 param_15 = D;
    highp vec3 ddt = bilinear(param_10, param_11, param_12, param_13, param_14, param_15);
    color = mix(color, ddt, vec3(smoothstep(0.0, params.BIL_FALLBACK, abs(wd2 - wd1))));
    FragColor = vec4(color, 1.0);
}

