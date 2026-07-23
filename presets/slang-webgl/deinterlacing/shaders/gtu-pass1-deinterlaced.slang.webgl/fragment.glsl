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
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp float compositeConnection;
    highp float interlaceMode;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float bicubic1D(inout highp float x)
{
    x = abs(x);
    highp float x2 = x * x;
    highp float x3 = x2 * x;
    if (x < 1.0)
    {
        return (((7.0 * x3) + ((-12.0) * x2)) + 5.333333492279052734375) / 6.0;
    }
    else
    {
        if (x < 2.0)
        {
            return (((((-2.3333332538604736328125) * x3) + (12.0 * x2)) + ((-20.0) * x)) + 10.66666698455810546875) / 6.0;
        }
    }
    return 0.0;
}

highp vec4 bicubicSample4(highp vec4 Cm1, highp vec4 C0, highp vec4 C1, highp vec4 C2, highp float t)
{
    highp float param = 1.0 + t;
    highp float _107 = bicubic1D(param);
    highp float w0 = _107;
    highp float param_1 = t;
    highp float _111 = bicubic1D(param_1);
    highp float w1 = _111;
    highp float param_2 = 1.0 - t;
    highp float _116 = bicubic1D(param_2);
    highp float w2 = _116;
    highp float param_3 = 2.0 - t;
    highp float _121 = bicubic1D(param_3);
    highp float w3 = _121;
    highp float wsum = ((w0 + w1) + w2) + w3;
    highp vec4 c = ((((Cm1 * w0) + (C0 * w1)) + (C1 * w2)) + (C2 * w3)) / vec4(max(wsum, 9.9999999747524270787835121154785e-07));
    return clamp(c, vec4(0.0), vec4(1.0));
}

highp float sinc1(highp float x)
{
    if (abs(x) < 9.9999999747524270787835121154785e-07)
    {
        return 1.0;
    }
    highp float pix = 3.1415927410125732421875 * x;
    return sin(pix) / pix;
}

highp float lanczos25(inout highp float x)
{
    x = abs(x);
    if (x >= 2.5)
    {
        return 0.0;
    }
    highp float param = x;
    highp float param_1 = x / 2.5;
    return sinc1(param) * sinc1(param_1);
}

highp vec4 lanczosSample5(highp vec4 Cm2, highp vec4 Cm1, highp vec4 C0, highp vec4 C1, highp vec4 C2, highp float t)
{
    highp float param = 2.0 + t;
    highp float _195 = lanczos25(param);
    highp float w0 = _195;
    highp float param_1 = 1.0 + t;
    highp float _200 = lanczos25(param_1);
    highp float w1 = _200;
    highp float param_2 = t;
    highp float _204 = lanczos25(param_2);
    highp float w2 = _204;
    highp float param_3 = 1.0 - t;
    highp float _209 = lanczos25(param_3);
    highp float w3 = _209;
    highp float param_4 = 2.0 - t;
    highp float _214 = lanczos25(param_4);
    highp float w4 = _214;
    highp float sum = (((w0 + w1) + w2) + w3) + w4;
    highp vec4 col = ((((Cm2 * w0) + (Cm1 * w1)) + (C0 * w2)) + (C1 * w3)) + (C2 * w4);
    col /= vec4(max(sum, 9.9999999747524270787835121154785e-07));
    highp vec4 cmin = min(min(min(min(Cm2, Cm1), C0), C1), C2);
    highp vec4 cmax = max(max(max(max(Cm2, Cm1), C0), C1), C2);
    return clamp(col, cmin, cmax);
}

highp float gaussianW(highp float x)
{
    return exp((-(x * x)) * 0.78125);
}

highp vec4 gaussianSample7(highp vec4 Cm3, highp vec4 Cm2, highp vec4 Cm1, highp vec4 C0, highp vec4 C1, highp vec4 C2, highp vec4 C3, highp float t)
{
    highp float param = 3.0 + t;
    highp float w0 = gaussianW(param);
    highp float param_1 = 2.0 + t;
    highp float w1 = gaussianW(param_1);
    highp float param_2 = 1.0 + t;
    highp float w2 = gaussianW(param_2);
    highp float param_3 = t;
    highp float w3 = gaussianW(param_3);
    highp float param_4 = 1.0 - t;
    highp float w4 = gaussianW(param_4);
    highp float param_5 = 2.0 - t;
    highp float w5 = gaussianW(param_5);
    highp float param_6 = 3.0 - t;
    highp float w6 = gaussianW(param_6);
    highp float sum = (((((w0 + w1) + w2) + w3) + w4) + w5) + w6;
    highp vec4 col = ((((((Cm3 * w0) + (Cm2 * w1)) + (Cm1 * w2)) + (C0 * w3)) + (C1 * w4)) + (C2 * w5)) + (C3 * w6);
    col /= vec4(max(sum, 9.9999999747524270787835121154785e-07));
    highp vec4 cmin = min(min(min(min(min(min(Cm3, Cm2), Cm1), C0), C1), C2), C3);
    highp vec4 cmax = max(max(max(max(max(max(Cm3, Cm2), Cm1), C0), C1), C2), C3);
    return clamp(col, cmin, cmax);
}

void main()
{
    highp vec2 uv = vTexCoord;
    highp vec4 c = texture(Source, uv);
    highp float src_h = params.OriginalSize.y;
    highp float trigger = 375.0;
    highp float mode = floor(params.interlaceMode + 0.5);
    if ((mode > 0.5) && (src_h >= trigger))
    {
        highp float dy = params.SourceSize.w;
        highp vec4 Sm2 = texture(Source, vec2(uv.x, clamp(uv.y - (2.0 * dy), 0.0, 1.0)));
        highp vec4 Sm1 = texture(Source, vec2(uv.x, clamp(uv.y - (1.0 * dy), 0.0, 1.0)));
        highp vec4 S0 = c;
        highp vec4 S1 = texture(Source, vec2(uv.x, clamp(uv.y + (1.0 * dy), 0.0, 1.0)));
        highp vec4 S2 = texture(Source, vec2(uv.x, clamp(uv.y + (2.0 * dy), 0.0, 1.0)));
        highp vec4 c_tri = ((Sm1 * 0.25) + (S0 * 0.5)) + (S1 * 0.25);
        highp vec4 param = Sm1;
        highp vec4 param_1 = S0;
        highp vec4 param_2 = S1;
        highp vec4 param_3 = S2;
        highp float param_4 = 0.5;
        highp vec4 c_bic = bicubicSample4(param, param_1, param_2, param_3, param_4);
        highp vec4 param_5 = Sm2;
        highp vec4 param_6 = Sm1;
        highp vec4 param_7 = S0;
        highp vec4 param_8 = S1;
        highp vec4 param_9 = S2;
        highp float param_10 = 0.5;
        highp vec4 c_lnz = lanczosSample5(param_5, param_6, param_7, param_8, param_9, param_10);
        highp vec4 c_gau = c_lnz;
        if (mode >= 3.5)
        {
            highp vec4 Sm3 = texture(Source, vec2(uv.x, clamp(uv.y - (3.0 * dy), 0.0, 1.0)));
            highp vec4 S3 = texture(Source, vec2(uv.x, clamp(uv.y + (3.0 * dy), 0.0, 1.0)));
            highp vec4 param_11 = Sm3;
            highp vec4 param_12 = Sm2;
            highp vec4 param_13 = Sm1;
            highp vec4 param_14 = S0;
            highp vec4 param_15 = S1;
            highp vec4 param_16 = S2;
            highp vec4 param_17 = S3;
            highp float param_18 = 0.5;
            c_gau = gaussianSample7(param_11, param_12, param_13, param_14, param_15, param_16, param_17, param_18);
        }
        if (mode >= 3.5)
        {
            c = c_gau;
        }
        else
        {
            if (mode >= 2.5)
            {
                c = c_lnz;
            }
            else
            {
                if (mode >= 1.5)
                {
                    c = c_bic;
                }
                else
                {
                    c = c_tri;
                }
            }
        }
    }
    if (params.compositeConnection > 0.0)
    {
        highp vec4 _607 = c;
        highp vec3 _623 = _607.xyz * mat3(vec3(0.2989999949932098388671875, 0.595715999603271484375, 0.211456000804901123046875), vec3(0.58700001239776611328125, -0.2744530141353607177734375, -0.52259099483489990234375), vec3(0.114000000059604644775390625, -0.3212629854679107666015625, 0.311134994029998779296875));
        c.x = _623.x;
        c.y = _623.y;
        c.z = _623.z;
    }
    FragColor = c;
}

