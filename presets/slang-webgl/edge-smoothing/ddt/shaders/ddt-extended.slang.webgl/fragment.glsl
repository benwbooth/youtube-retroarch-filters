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

in highp vec2 loc;
in highp vec4 t1;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float reduce(highp vec3 color)
{
    return dot(color, vec3(65536.0, 255.0, 1.0));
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
    highp vec3 C00 = texture(Source, (vTexCoord - g1) - g2).xyz;
    highp vec3 C01 = texture(Source, vTexCoord - g2).xyz;
    highp vec3 C02 = texture(Source, (vTexCoord + g1) - g2).xyz;
    highp vec3 C03 = texture(Source, (vTexCoord + (g1 * 2.0)) - g2).xyz;
    highp vec3 C10 = texture(Source, vTexCoord - g1).xyz;
    highp vec3 C20 = texture(Source, (vTexCoord - g1) + g2).xyz;
    highp vec3 C13 = texture(Source, vTexCoord + (g1 * 2.0)).xyz;
    highp vec3 C23 = texture(Source, (vTexCoord + (g1 * 2.0)) + g2).xyz;
    highp vec3 C30 = texture(Source, (vTexCoord - g1) + (g2 * 2.0)).xyz;
    highp vec3 C31 = texture(Source, vTexCoord + (g2 * 2.0)).xyz;
    highp vec3 C32 = texture(Source, (vTexCoord + g1) + (g2 * 2.0)).xyz;
    highp vec3 C33 = texture(Source, (vTexCoord + (g1 * 2.0)) + (g2 * 2.0)).xyz;
    highp vec3 param = A;
    highp float a = reduce(param);
    highp vec3 param_1 = B;
    highp float b = reduce(param_1);
    highp vec3 param_2 = C;
    highp float c = reduce(param_2);
    highp vec3 param_3 = D;
    highp float d = reduce(param_3);
    highp vec3 param_4 = C00;
    highp float c00 = reduce(param_4);
    highp vec3 param_5 = C01;
    highp float c01 = reduce(param_5);
    highp vec3 param_6 = C02;
    highp float c02 = reduce(param_6);
    highp vec3 param_7 = C03;
    highp float c03 = reduce(param_7);
    highp vec3 param_8 = C10;
    highp float c10 = reduce(param_8);
    highp vec3 param_9 = C20;
    highp float c20 = reduce(param_9);
    highp vec3 param_10 = C13;
    highp float c13 = reduce(param_10);
    highp vec3 param_11 = C23;
    highp float c23 = reduce(param_11);
    highp vec3 param_12 = C30;
    highp float c30 = reduce(param_12);
    highp vec3 param_13 = C31;
    highp float c31 = reduce(param_13);
    highp vec3 param_14 = C32;
    highp float c32 = reduce(param_14);
    highp vec3 param_15 = C33;
    highp float c33 = reduce(param_15);
    highp float p = abs(pos.x);
    highp float q = abs(pos.y);
    highp float k = distance(pos, g1 * params.SourceSize.xy);
    highp float l = distance(pos, g2 * params.SourceSize.xy);
    highp float count1 = 0.0;
    highp float count2 = 0.0;
    count1 += float(abs(c00 - a) < abs(c01 - c10));
    count2 += float(abs(c00 - a) > abs(c01 - c10));
    count1 += float(abs(c01 - b) < abs(c02 - a));
    count2 += float(abs(c01 - b) > abs(c02 - a));
    count1 += float(abs(c02 - c13) < abs(c03 - b));
    count2 += float(abs(c02 - c13) > abs(c03 - b));
    count1 += float(abs(c10 - c) < abs(c20 - a));
    count2 += float(abs(c10 - c) > abs(c20 - a));
    count1 += float(abs(b - c23) < abs(c13 - d));
    count2 += float(abs(b - c23) > abs(c13 - d));
    count1 += float(abs(c20 - c31) < abs(c - c30));
    count2 += float(abs(c20 - c31) > abs(c - c30));
    count1 += float(abs(c32 - c) < abs(c31 - d));
    count2 += float(abs(c32 - c) > abs(c31 - d));
    count1 += float(abs(c33 - d) < abs(c32 - c23));
    count2 += float(abs(c33 - d) > abs(c32 - c23));
    bool _523 = count1 >= 5.0;
    bool _540;
    if (!_523)
    {
        _540 = (abs(a - d) < abs(b - c)) && (count2 <= 4.0);
    }
    else
    {
        _540 = _523;
    }
    if (_540)
    {
        if (k < l)
        {
            C = (A + D) - B;
        }
        else
        {
            if (k >= l)
            {
                B = (A + D) - C;
            }
        }
    }
    else
    {
        bool _566 = count2 >= 5.0;
        bool _579;
        if (!_566)
        {
            _579 = abs(a - d) > abs(b - c);
        }
        else
        {
            _579 = _566;
        }
        if (_579)
        {
            D = (B + C) - A;
        }
    }
    highp float param_16 = p;
    highp float param_17 = q;
    highp vec3 param_18 = A;
    highp vec3 param_19 = B;
    highp vec3 param_20 = C;
    highp vec3 param_21 = D;
    highp vec3 color = bilinear(param_16, param_17, param_18, param_19, param_20, param_21);
    FragColor = vec4(color, 1.0);
}

