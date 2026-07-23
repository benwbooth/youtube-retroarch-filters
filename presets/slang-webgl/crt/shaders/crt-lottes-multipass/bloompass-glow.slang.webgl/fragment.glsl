#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
};

uniform UBO global;

struct Push
{
    highp float hardScan;
    highp float hardPix;
    highp float warpX;
    highp float warpY;
    highp float maskDark;
    highp float maskLight;
    highp float scaleInLinearGamma;
    highp float shadowMask;
    highp float brightBoost;
    highp float hardBloomScan;
    highp float hardBloomPix;
    highp float bloomAmount;
    highp float shape;
};

uniform Push param;

uniform highp sampler2D ORIG_LINEARIZED;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 ToLinear(highp vec3 c)
{
    return c;
}

highp vec3 Fetch(inout highp vec2 pos, highp vec2 off)
{
    pos = (floor((pos * global.SourceSize.xy) + off) + vec2(0.5)) / global.SourceSize.xy;
    highp vec3 param_1 = texture(ORIG_LINEARIZED, pos).xyz * param.brightBoost;
    return ToLinear(param_1);
}

highp vec2 Dist(inout highp vec2 pos)
{
    pos *= global.SourceSize.xy;
    return -((pos - floor(pos)) - vec2(0.5));
}

highp float Gaus(highp float pos, highp float scale)
{
    return exp2(scale * pow(abs(pos), param.shape));
}

highp vec3 Horz5(highp vec2 pos, highp float off)
{
    highp vec2 param_1 = pos;
    highp vec2 param_2 = vec2(-2.0, off);
    highp vec3 _125 = Fetch(param_1, param_2);
    highp vec3 a = _125;
    highp vec2 param_3 = pos;
    highp vec2 param_4 = vec2(-1.0, off);
    highp vec3 _133 = Fetch(param_3, param_4);
    highp vec3 b = _133;
    highp vec2 param_5 = pos;
    highp vec2 param_6 = vec2(0.0, off);
    highp vec3 _141 = Fetch(param_5, param_6);
    highp vec3 c = _141;
    highp vec2 param_7 = pos;
    highp vec2 param_8 = vec2(1.0, off);
    highp vec3 _149 = Fetch(param_7, param_8);
    highp vec3 d = _149;
    highp vec2 param_9 = pos;
    highp vec2 param_10 = vec2(2.0, off);
    highp vec3 _157 = Fetch(param_9, param_10);
    highp vec3 e = _157;
    highp vec2 param_11 = pos;
    highp vec2 _161 = Dist(param_11);
    highp float dst = _161.x;
    highp float scale = param.hardPix;
    highp float param_12 = dst - 2.0;
    highp float param_13 = scale;
    highp float wa = Gaus(param_12, param_13);
    highp float param_14 = dst - 1.0;
    highp float param_15 = scale;
    highp float wb = Gaus(param_14, param_15);
    highp float param_16 = dst + 0.0;
    highp float param_17 = scale;
    highp float wc = Gaus(param_16, param_17);
    highp float param_18 = dst + 1.0;
    highp float param_19 = scale;
    highp float wd = Gaus(param_18, param_19);
    highp float param_20 = dst + 2.0;
    highp float param_21 = scale;
    highp float we = Gaus(param_20, param_21);
    return (((((a * wa) + (b * wb)) + (c * wc)) + (d * wd)) + (e * we)) / vec3((((wa + wb) + wc) + wd) + we);
}

highp vec3 Horz7(highp vec2 pos, highp float off)
{
    highp vec2 param_1 = pos;
    highp vec2 param_2 = vec2(-3.0, off);
    highp vec3 _243 = Fetch(param_1, param_2);
    highp vec3 a = _243;
    highp vec2 param_3 = pos;
    highp vec2 param_4 = vec2(-2.0, off);
    highp vec3 _250 = Fetch(param_3, param_4);
    highp vec3 b = _250;
    highp vec2 param_5 = pos;
    highp vec2 param_6 = vec2(-1.0, off);
    highp vec3 _257 = Fetch(param_5, param_6);
    highp vec3 c = _257;
    highp vec2 param_7 = pos;
    highp vec2 param_8 = vec2(0.0, off);
    highp vec3 _264 = Fetch(param_7, param_8);
    highp vec3 d = _264;
    highp vec2 param_9 = pos;
    highp vec2 param_10 = vec2(1.0, off);
    highp vec3 _271 = Fetch(param_9, param_10);
    highp vec3 e = _271;
    highp vec2 param_11 = pos;
    highp vec2 param_12 = vec2(2.0, off);
    highp vec3 _278 = Fetch(param_11, param_12);
    highp vec3 f = _278;
    highp vec2 param_13 = pos;
    highp vec2 param_14 = vec2(3.0, off);
    highp vec3 _286 = Fetch(param_13, param_14);
    highp vec3 g = _286;
    highp vec2 param_15 = pos;
    highp vec2 _290 = Dist(param_15);
    highp float dst = _290.x;
    highp float scale = param.hardBloomPix;
    highp float param_16 = dst - 3.0;
    highp float param_17 = scale;
    highp float wa = Gaus(param_16, param_17);
    highp float param_18 = dst - 2.0;
    highp float param_19 = scale;
    highp float wb = Gaus(param_18, param_19);
    highp float param_20 = dst - 1.0;
    highp float param_21 = scale;
    highp float wc = Gaus(param_20, param_21);
    highp float param_22 = dst + 0.0;
    highp float param_23 = scale;
    highp float wd = Gaus(param_22, param_23);
    highp float param_24 = dst + 1.0;
    highp float param_25 = scale;
    highp float we = Gaus(param_24, param_25);
    highp float param_26 = dst + 2.0;
    highp float param_27 = scale;
    highp float wf = Gaus(param_26, param_27);
    highp float param_28 = dst + 3.0;
    highp float param_29 = scale;
    highp float wg = Gaus(param_28, param_29);
    return (((((((a * wa) + (b * wb)) + (c * wc)) + (d * wd)) + (e * we)) + (f * wf)) + (g * wg)) / vec3((((((wa + wb) + wc) + wd) + we) + wf) + wg);
}

highp float BloomScan(highp vec2 pos, highp float off)
{
    highp vec2 param_1 = pos;
    highp vec2 _392 = Dist(param_1);
    highp float dst = _392.y;
    highp float param_2 = dst + off;
    highp float param_3 = param.hardBloomScan;
    return Gaus(param_2, param_3);
}

highp vec3 Bloom(highp vec2 pos)
{
    highp vec2 param_1 = pos;
    highp float param_2 = -2.0;
    highp vec3 a = Horz5(param_1, param_2);
    highp vec2 param_3 = pos;
    highp float param_4 = -1.0;
    highp vec3 b = Horz7(param_3, param_4);
    highp vec2 param_5 = pos;
    highp float param_6 = 0.0;
    highp vec3 c = Horz7(param_5, param_6);
    highp vec2 param_7 = pos;
    highp float param_8 = 1.0;
    highp vec3 d = Horz7(param_7, param_8);
    highp vec2 param_9 = pos;
    highp float param_10 = 2.0;
    highp vec3 e = Horz5(param_9, param_10);
    highp vec2 param_11 = pos;
    highp float param_12 = -2.0;
    highp float wa = BloomScan(param_11, param_12);
    highp vec2 param_13 = pos;
    highp float param_14 = -1.0;
    highp float wb = BloomScan(param_13, param_14);
    highp vec2 param_15 = pos;
    highp float param_16 = 0.0;
    highp float wc = BloomScan(param_15, param_16);
    highp vec2 param_17 = pos;
    highp float param_18 = 1.0;
    highp float wd = BloomScan(param_17, param_18);
    highp vec2 param_19 = pos;
    highp float param_20 = 2.0;
    highp float we = BloomScan(param_19, param_20);
    return ((((a * wa) + (b * wb)) + (c * wc)) + (d * wd)) + (e * we);
}

void main()
{
    highp vec2 pos = vTexCoord;
    highp vec2 param_1 = pos;
    FragColor = vec4(Bloom(param_1) * param.bloomAmount, 1.0);
}

