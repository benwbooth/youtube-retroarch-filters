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

highp float AF1_x(highp float a)
{
    return a;
}

highp float ARcpF1(highp float x)
{
    highp float param = 1.0;
    return AF1_x(param) / x;
}

void FsrEasuCon(inout uvec4 con0, inout uvec4 con1, inout uvec4 con2, inout uvec4 con3, highp float inputViewportInPixelsX, highp float inputViewportInPixelsY, highp float inputSizeInPixelsX, highp float inputSizeInPixelsY, highp float outputSizeInPixelsX, highp float outputSizeInPixelsY)
{
    highp float param = outputSizeInPixelsX;
    con0.x = floatBitsToUint(inputViewportInPixelsX * ARcpF1(param));
    highp float param_1 = outputSizeInPixelsY;
    con0.y = floatBitsToUint(inputViewportInPixelsY * ARcpF1(param_1));
    highp float param_2 = 0.5;
    highp float param_3 = outputSizeInPixelsX;
    highp float param_4 = 0.5;
    con0.z = floatBitsToUint(((AF1_x(param_2) * inputViewportInPixelsX) * ARcpF1(param_3)) - AF1_x(param_4));
    highp float param_5 = 0.5;
    highp float param_6 = outputSizeInPixelsY;
    highp float param_7 = 0.5;
    con0.w = floatBitsToUint(((AF1_x(param_5) * inputViewportInPixelsY) * ARcpF1(param_6)) - AF1_x(param_7));
    highp float param_8 = inputSizeInPixelsX;
    con1.x = floatBitsToUint(ARcpF1(param_8));
    highp float param_9 = inputSizeInPixelsY;
    con1.y = floatBitsToUint(ARcpF1(param_9));
    highp float param_10 = 1.0;
    highp float param_11 = inputSizeInPixelsX;
    con1.z = floatBitsToUint(AF1_x(param_10) * ARcpF1(param_11));
    highp float param_12 = -1.0;
    highp float param_13 = inputSizeInPixelsY;
    con1.w = floatBitsToUint(AF1_x(param_12) * ARcpF1(param_13));
    highp float param_14 = -1.0;
    highp float param_15 = inputSizeInPixelsX;
    con2.x = floatBitsToUint(AF1_x(param_14) * ARcpF1(param_15));
    highp float param_16 = 2.0;
    highp float param_17 = inputSizeInPixelsY;
    con2.y = floatBitsToUint(AF1_x(param_16) * ARcpF1(param_17));
    highp float param_18 = 1.0;
    highp float param_19 = inputSizeInPixelsX;
    con2.z = floatBitsToUint(AF1_x(param_18) * ARcpF1(param_19));
    highp float param_20 = 2.0;
    highp float param_21 = inputSizeInPixelsY;
    con2.w = floatBitsToUint(AF1_x(param_20) * ARcpF1(param_21));
    highp float param_22 = 0.0;
    highp float param_23 = inputSizeInPixelsX;
    con3.x = floatBitsToUint(AF1_x(param_22) * ARcpF1(param_23));
    highp float param_24 = 4.0;
    highp float param_25 = inputSizeInPixelsY;
    con3.y = floatBitsToUint(AF1_x(param_24) * ARcpF1(param_25));
    con3.w = 0u;
    con3.z = 0u;
}

highp vec2 AF2_x(highp float a)
{
    return vec2(a);
}

uint AU1_x(uint a)
{
    return a;
}

highp float APrxLoRcpF1(highp float a)
{
    uint param = 2129690299u;
    return uintBitsToFloat(AU1_x(param) - floatBitsToUint(a));
}

highp float ASatF1(highp float x)
{
    highp float param = 0.0;
    highp float param_1 = 1.0;
    return clamp(x, AF1_x(param), AF1_x(param_1));
}

highp float APrxLoRsqF1(highp float a)
{
    uint param = 1597275508u;
    uint param_1 = 1u;
    return uintBitsToFloat(AU1_x(param) - (floatBitsToUint(a) >> AU1_x(param_1)));
}

highp vec3 AF3_x(highp float a)
{
    return vec3(a);
}

void main()
{
    highp float param_4 = params.SourceSize.x;
    highp float param_5 = params.SourceSize.y;
    highp float param_6 = params.SourceSize.x;
    highp float param_7 = params.SourceSize.y;
    highp float param_8 = params.OutputSize.x;
    highp float param_9 = params.OutputSize.y;
    uvec4 param;
    uvec4 param_1;
    uvec4 param_2;
    uvec4 param_3;
    FsrEasuCon(param, param_1, param_2, param_3, param_4, param_5, param_6, param_7, param_8, param_9);
    uvec4 con0 = param;
    uvec4 con1 = param_1;
    uvec4 con2 = param_2;
    uvec4 con3 = param_3;
    uvec2 gxy = uvec2(vTexCoord * params.OutputSize.xy);
    highp vec2 pp = (vec2(gxy) * uintBitsToFloat(con0.xy)) + uintBitsToFloat(con0.zw);
    highp vec2 fp = floor(pp);
    pp -= fp;
    ivec2 sp = ivec2(fp);
    highp vec3 b = texelFetch(Source, sp + ivec2(0, -1), 0).xyz;
    highp vec3 c = texelFetch(Source, sp + ivec2(1, -1), 0).xyz;
    highp vec3 e = texelFetch(Source, sp + ivec2(-1, 0), 0).xyz;
    highp vec3 f = texelFetch(Source, sp + ivec2(0), 0).xyz;
    highp vec3 g = texelFetch(Source, sp + ivec2(1, 0), 0).xyz;
    highp vec3 h = texelFetch(Source, sp + ivec2(2, 0), 0).xyz;
    highp vec3 i = texelFetch(Source, sp + ivec2(-1, 1), 0).xyz;
    highp vec3 j = texelFetch(Source, sp + ivec2(0, 1), 0).xyz;
    highp vec3 k = texelFetch(Source, sp + ivec2(1), 0).xyz;
    highp vec3 l = texelFetch(Source, sp + ivec2(2, 1), 0).xyz;
    highp vec3 n = texelFetch(Source, sp + ivec2(0, 2), 0).xyz;
    highp vec3 o = texelFetch(Source, sp + ivec2(1, 2), 0).xyz;
    highp float param_10 = 0.5;
    highp float param_11 = 0.5;
    highp float bL = (b.z * AF1_x(param_10)) + ((b.x * AF1_x(param_11)) + b.y);
    highp float param_12 = 0.5;
    highp float param_13 = 0.5;
    highp float cL = (c.z * AF1_x(param_12)) + ((c.x * AF1_x(param_13)) + c.y);
    highp float param_14 = 0.5;
    highp float param_15 = 0.5;
    highp float eL = (e.z * AF1_x(param_14)) + ((e.x * AF1_x(param_15)) + e.y);
    highp float param_16 = 0.5;
    highp float param_17 = 0.5;
    highp float fL = (f.z * AF1_x(param_16)) + ((f.x * AF1_x(param_17)) + f.y);
    highp float param_18 = 0.5;
    highp float param_19 = 0.5;
    highp float gL = (g.z * AF1_x(param_18)) + ((g.x * AF1_x(param_19)) + g.y);
    highp float param_20 = 0.5;
    highp float param_21 = 0.5;
    highp float hL = (h.z * AF1_x(param_20)) + ((h.x * AF1_x(param_21)) + h.y);
    highp float param_22 = 0.5;
    highp float param_23 = 0.5;
    highp float iL = (i.z * AF1_x(param_22)) + ((i.x * AF1_x(param_23)) + i.y);
    highp float param_24 = 0.5;
    highp float param_25 = 0.5;
    highp float jL = (j.z * AF1_x(param_24)) + ((j.x * AF1_x(param_25)) + j.y);
    highp float param_26 = 0.5;
    highp float param_27 = 0.5;
    highp float kL = (k.z * AF1_x(param_26)) + ((k.x * AF1_x(param_27)) + k.y);
    highp float param_28 = 0.5;
    highp float param_29 = 0.5;
    highp float lL = (l.z * AF1_x(param_28)) + ((l.x * AF1_x(param_29)) + l.y);
    highp float param_30 = 0.5;
    highp float param_31 = 0.5;
    highp float nL = (n.z * AF1_x(param_30)) + ((n.x * AF1_x(param_31)) + n.y);
    highp float param_32 = 0.5;
    highp float param_33 = 0.5;
    highp float oL = (o.z * AF1_x(param_32)) + ((o.x * AF1_x(param_33)) + o.y);
    highp float param_34 = 0.0;
    highp vec2 dir = AF2_x(param_34);
    highp float param_35 = 0.0;
    highp float len = AF1_x(param_35);
    highp float param_36 = 1.0;
    highp float param_37 = 1.0;
    highp float w = (AF1_x(param_36) - pp.x) * (AF1_x(param_37) - pp.y);
    highp float dc = gL - fL;
    highp float cb = fL - eL;
    highp float lenX = max(abs(dc), abs(cb));
    highp float param_38 = lenX;
    lenX = APrxLoRcpF1(param_38);
    highp float dirX = gL - eL;
    dir.x += (dirX * w);
    highp float param_39 = abs(dirX) * lenX;
    lenX = ASatF1(param_39);
    lenX *= lenX;
    len += (lenX * w);
    highp float ec = jL - fL;
    highp float ca = fL - bL;
    highp float lenY = max(abs(ec), abs(ca));
    highp float param_40 = lenY;
    lenY = APrxLoRcpF1(param_40);
    highp float dirY = jL - bL;
    dir.y += (dirY * w);
    highp float param_41 = abs(dirY) * lenY;
    lenY = ASatF1(param_41);
    lenY *= lenY;
    len += (lenY * w);
    highp float param_42 = 1.0;
    highp float w_1 = pp.x * (AF1_x(param_42) - pp.y);
    highp float dc_1 = hL - gL;
    highp float cb_1 = gL - fL;
    highp float lenX_1 = max(abs(dc_1), abs(cb_1));
    highp float param_43 = lenX_1;
    lenX_1 = APrxLoRcpF1(param_43);
    highp float dirX_1 = hL - fL;
    dir.x += (dirX_1 * w_1);
    highp float param_44 = abs(dirX_1) * lenX_1;
    lenX_1 = ASatF1(param_44);
    lenX_1 *= lenX_1;
    len += (lenX_1 * w_1);
    highp float ec_1 = kL - gL;
    highp float ca_1 = gL - cL;
    highp float lenY_1 = max(abs(ec_1), abs(ca_1));
    highp float param_45 = lenY_1;
    lenY_1 = APrxLoRcpF1(param_45);
    highp float dirY_1 = kL - cL;
    dir.y += (dirY_1 * w_1);
    highp float param_46 = abs(dirY_1) * lenY_1;
    lenY_1 = ASatF1(param_46);
    lenY_1 *= lenY_1;
    len += (lenY_1 * w_1);
    highp float param_47 = 1.0;
    highp float w_2 = (AF1_x(param_47) - pp.x) * pp.y;
    highp float dc_2 = kL - jL;
    highp float cb_2 = jL - iL;
    highp float lenX_2 = max(abs(dc_2), abs(cb_2));
    highp float param_48 = lenX_2;
    lenX_2 = APrxLoRcpF1(param_48);
    highp float dirX_2 = kL - iL;
    dir.x += (dirX_2 * w_2);
    highp float param_49 = abs(dirX_2) * lenX_2;
    lenX_2 = ASatF1(param_49);
    lenX_2 *= lenX_2;
    len += (lenX_2 * w_2);
    highp float ec_2 = nL - jL;
    highp float ca_2 = jL - fL;
    highp float lenY_2 = max(abs(ec_2), abs(ca_2));
    highp float param_50 = lenY_2;
    lenY_2 = APrxLoRcpF1(param_50);
    highp float dirY_2 = nL - fL;
    dir.y += (dirY_2 * w_2);
    highp float param_51 = abs(dirY_2) * lenY_2;
    lenY_2 = ASatF1(param_51);
    lenY_2 *= lenY_2;
    len += (lenY_2 * w_2);
    highp float w_3 = pp.x * pp.y;
    highp float dc_3 = lL - kL;
    highp float cb_3 = kL - jL;
    highp float lenX_3 = max(abs(dc_3), abs(cb_3));
    highp float param_52 = lenX_3;
    lenX_3 = APrxLoRcpF1(param_52);
    highp float dirX_3 = lL - jL;
    dir.x += (dirX_3 * w_3);
    highp float param_53 = abs(dirX_3) * lenX_3;
    lenX_3 = ASatF1(param_53);
    lenX_3 *= lenX_3;
    len += (lenX_3 * w_3);
    highp float ec_3 = oL - kL;
    highp float ca_3 = kL - gL;
    highp float lenY_3 = max(abs(ec_3), abs(ca_3));
    highp float param_54 = lenY_3;
    lenY_3 = APrxLoRcpF1(param_54);
    highp float dirY_3 = oL - gL;
    dir.y += (dirY_3 * w_3);
    highp float param_55 = abs(dirY_3) * lenY_3;
    lenY_3 = ASatF1(param_55);
    lenY_3 *= lenY_3;
    len += (lenY_3 * w_3);
    highp vec2 dir2 = dir * dir;
    highp float dirR = dir2.x + dir2.y;
    highp float param_56 = 3.0517578125e-05;
    bool zro = dirR < AF1_x(param_56);
    highp float param_57 = dirR;
    dirR = APrxLoRsqF1(param_57);
    highp float _987;
    if (zro)
    {
        highp float param_58 = 1.0;
        _987 = AF1_x(param_58);
    }
    else
    {
        _987 = dirR;
    }
    dirR = _987;
    highp float _996;
    if (zro)
    {
        highp float param_59 = 1.0;
        _996 = AF1_x(param_59);
    }
    else
    {
        _996 = dir.x;
    }
    dir.x = _996;
    highp float param_60 = dirR;
    dir *= AF2_x(param_60);
    highp float param_61 = 0.5;
    len *= AF1_x(param_61);
    len *= len;
    highp float param_62 = max(abs(dir.x), abs(dir.y));
    highp float stretch = ((dir.x * dir.x) + (dir.y * dir.y)) * APrxLoRcpF1(param_62);
    highp float param_63 = 1.0;
    highp float param_64 = 1.0;
    highp float param_65 = 1.0;
    highp float param_66 = -0.5;
    highp vec2 len2 = vec2(AF1_x(param_63) + ((stretch - AF1_x(param_64)) * len), AF1_x(param_65) + (AF1_x(param_66) * len));
    highp float param_67 = 0.5;
    highp float param_68 = -0.2899999916553497314453125;
    highp float lob = AF1_x(param_67) + (AF1_x(param_68) * len);
    highp float param_69 = lob;
    highp float clp = APrxLoRcpF1(param_69);
    highp vec3 min4 = min(min(f, g), min(j, k));
    highp vec3 max4 = max(max(f, g), max(j, k));
    highp float param_70 = 0.0;
    highp vec3 aC = AF3_x(param_70);
    highp float param_71 = 0.0;
    highp float aW = AF1_x(param_71);
    highp vec2 v;
    v.x = ((0.0 - pp.x) * dir.x) + (((-1.0) - pp.y) * dir.y);
    v.y = ((0.0 - pp.x) * (-dir.y)) + (((-1.0) - pp.y) * dir.x);
    v *= len2;
    highp float d2 = min((v.x * v.x) + (v.y * v.y), clp);
    highp float param_72 = 0.4000000059604644775390625;
    highp float param_73 = -1.0;
    highp float wB = (AF1_x(param_72) * d2) + AF1_x(param_73);
    highp float param_74 = -1.0;
    highp float wA = (lob * d2) + AF1_x(param_74);
    wB *= wB;
    wA *= wA;
    highp float param_75 = 1.5625;
    highp float param_76 = -0.5625;
    wB = (AF1_x(param_75) * wB) + AF1_x(param_76);
    highp float w_4 = wB * wA;
    aC += (b * w_4);
    aW += w_4;
    highp vec2 v_1;
    v_1.x = ((1.0 - pp.x) * dir.x) + (((-1.0) - pp.y) * dir.y);
    v_1.y = ((1.0 - pp.x) * (-dir.y)) + (((-1.0) - pp.y) * dir.x);
    v_1 *= len2;
    highp float d2_1 = min((v_1.x * v_1.x) + (v_1.y * v_1.y), clp);
    highp float param_77 = 0.4000000059604644775390625;
    highp float param_78 = -1.0;
    highp float wB_1 = (AF1_x(param_77) * d2_1) + AF1_x(param_78);
    highp float param_79 = -1.0;
    highp float wA_1 = (lob * d2_1) + AF1_x(param_79);
    wB_1 *= wB_1;
    wA_1 *= wA_1;
    highp float param_80 = 1.5625;
    highp float param_81 = -0.5625;
    wB_1 = (AF1_x(param_80) * wB_1) + AF1_x(param_81);
    highp float w_5 = wB_1 * wA_1;
    aC += (c * w_5);
    aW += w_5;
    highp vec2 v_2;
    v_2.x = (((-1.0) - pp.x) * dir.x) + ((1.0 - pp.y) * dir.y);
    v_2.y = (((-1.0) - pp.x) * (-dir.y)) + ((1.0 - pp.y) * dir.x);
    v_2 *= len2;
    highp float d2_2 = min((v_2.x * v_2.x) + (v_2.y * v_2.y), clp);
    highp float param_82 = 0.4000000059604644775390625;
    highp float param_83 = -1.0;
    highp float wB_2 = (AF1_x(param_82) * d2_2) + AF1_x(param_83);
    highp float param_84 = -1.0;
    highp float wA_2 = (lob * d2_2) + AF1_x(param_84);
    wB_2 *= wB_2;
    wA_2 *= wA_2;
    highp float param_85 = 1.5625;
    highp float param_86 = -0.5625;
    wB_2 = (AF1_x(param_85) * wB_2) + AF1_x(param_86);
    highp float w_6 = wB_2 * wA_2;
    aC += (i * w_6);
    aW += w_6;
    highp vec2 v_3;
    v_3.x = ((0.0 - pp.x) * dir.x) + ((1.0 - pp.y) * dir.y);
    v_3.y = ((0.0 - pp.x) * (-dir.y)) + ((1.0 - pp.y) * dir.x);
    v_3 *= len2;
    highp float d2_3 = min((v_3.x * v_3.x) + (v_3.y * v_3.y), clp);
    highp float param_87 = 0.4000000059604644775390625;
    highp float param_88 = -1.0;
    highp float wB_3 = (AF1_x(param_87) * d2_3) + AF1_x(param_88);
    highp float param_89 = -1.0;
    highp float wA_3 = (lob * d2_3) + AF1_x(param_89);
    wB_3 *= wB_3;
    wA_3 *= wA_3;
    highp float param_90 = 1.5625;
    highp float param_91 = -0.5625;
    wB_3 = (AF1_x(param_90) * wB_3) + AF1_x(param_91);
    highp float w_7 = wB_3 * wA_3;
    aC += (j * w_7);
    aW += w_7;
    highp vec2 v_4;
    v_4.x = ((0.0 - pp.x) * dir.x) + ((0.0 - pp.y) * dir.y);
    v_4.y = ((0.0 - pp.x) * (-dir.y)) + ((0.0 - pp.y) * dir.x);
    v_4 *= len2;
    highp float d2_4 = min((v_4.x * v_4.x) + (v_4.y * v_4.y), clp);
    highp float param_92 = 0.4000000059604644775390625;
    highp float param_93 = -1.0;
    highp float wB_4 = (AF1_x(param_92) * d2_4) + AF1_x(param_93);
    highp float param_94 = -1.0;
    highp float wA_4 = (lob * d2_4) + AF1_x(param_94);
    wB_4 *= wB_4;
    wA_4 *= wA_4;
    highp float param_95 = 1.5625;
    highp float param_96 = -0.5625;
    wB_4 = (AF1_x(param_95) * wB_4) + AF1_x(param_96);
    highp float w_8 = wB_4 * wA_4;
    aC += (f * w_8);
    aW += w_8;
    highp vec2 v_5;
    v_5.x = (((-1.0) - pp.x) * dir.x) + ((0.0 - pp.y) * dir.y);
    v_5.y = (((-1.0) - pp.x) * (-dir.y)) + ((0.0 - pp.y) * dir.x);
    v_5 *= len2;
    highp float d2_5 = min((v_5.x * v_5.x) + (v_5.y * v_5.y), clp);
    highp float param_97 = 0.4000000059604644775390625;
    highp float param_98 = -1.0;
    highp float wB_5 = (AF1_x(param_97) * d2_5) + AF1_x(param_98);
    highp float param_99 = -1.0;
    highp float wA_5 = (lob * d2_5) + AF1_x(param_99);
    wB_5 *= wB_5;
    wA_5 *= wA_5;
    highp float param_100 = 1.5625;
    highp float param_101 = -0.5625;
    wB_5 = (AF1_x(param_100) * wB_5) + AF1_x(param_101);
    highp float w_9 = wB_5 * wA_5;
    aC += (e * w_9);
    aW += w_9;
    highp vec2 v_6;
    v_6.x = ((1.0 - pp.x) * dir.x) + ((1.0 - pp.y) * dir.y);
    v_6.y = ((1.0 - pp.x) * (-dir.y)) + ((1.0 - pp.y) * dir.x);
    v_6 *= len2;
    highp float d2_6 = min((v_6.x * v_6.x) + (v_6.y * v_6.y), clp);
    highp float param_102 = 0.4000000059604644775390625;
    highp float param_103 = -1.0;
    highp float wB_6 = (AF1_x(param_102) * d2_6) + AF1_x(param_103);
    highp float param_104 = -1.0;
    highp float wA_6 = (lob * d2_6) + AF1_x(param_104);
    wB_6 *= wB_6;
    wA_6 *= wA_6;
    highp float param_105 = 1.5625;
    highp float param_106 = -0.5625;
    wB_6 = (AF1_x(param_105) * wB_6) + AF1_x(param_106);
    highp float w_10 = wB_6 * wA_6;
    aC += (k * w_10);
    aW += w_10;
    highp vec2 v_7;
    v_7.x = ((2.0 - pp.x) * dir.x) + ((1.0 - pp.y) * dir.y);
    v_7.y = ((2.0 - pp.x) * (-dir.y)) + ((1.0 - pp.y) * dir.x);
    v_7 *= len2;
    highp float d2_7 = min((v_7.x * v_7.x) + (v_7.y * v_7.y), clp);
    highp float param_107 = 0.4000000059604644775390625;
    highp float param_108 = -1.0;
    highp float wB_7 = (AF1_x(param_107) * d2_7) + AF1_x(param_108);
    highp float param_109 = -1.0;
    highp float wA_7 = (lob * d2_7) + AF1_x(param_109);
    wB_7 *= wB_7;
    wA_7 *= wA_7;
    highp float param_110 = 1.5625;
    highp float param_111 = -0.5625;
    wB_7 = (AF1_x(param_110) * wB_7) + AF1_x(param_111);
    highp float w_11 = wB_7 * wA_7;
    aC += (l * w_11);
    aW += w_11;
    highp vec2 v_8;
    v_8.x = ((2.0 - pp.x) * dir.x) + ((0.0 - pp.y) * dir.y);
    v_8.y = ((2.0 - pp.x) * (-dir.y)) + ((0.0 - pp.y) * dir.x);
    v_8 *= len2;
    highp float d2_8 = min((v_8.x * v_8.x) + (v_8.y * v_8.y), clp);
    highp float param_112 = 0.4000000059604644775390625;
    highp float param_113 = -1.0;
    highp float wB_8 = (AF1_x(param_112) * d2_8) + AF1_x(param_113);
    highp float param_114 = -1.0;
    highp float wA_8 = (lob * d2_8) + AF1_x(param_114);
    wB_8 *= wB_8;
    wA_8 *= wA_8;
    highp float param_115 = 1.5625;
    highp float param_116 = -0.5625;
    wB_8 = (AF1_x(param_115) * wB_8) + AF1_x(param_116);
    highp float w_12 = wB_8 * wA_8;
    aC += (h * w_12);
    aW += w_12;
    highp vec2 v_9;
    v_9.x = ((1.0 - pp.x) * dir.x) + ((0.0 - pp.y) * dir.y);
    v_9.y = ((1.0 - pp.x) * (-dir.y)) + ((0.0 - pp.y) * dir.x);
    v_9 *= len2;
    highp float d2_9 = min((v_9.x * v_9.x) + (v_9.y * v_9.y), clp);
    highp float param_117 = 0.4000000059604644775390625;
    highp float param_118 = -1.0;
    highp float wB_9 = (AF1_x(param_117) * d2_9) + AF1_x(param_118);
    highp float param_119 = -1.0;
    highp float wA_9 = (lob * d2_9) + AF1_x(param_119);
    wB_9 *= wB_9;
    wA_9 *= wA_9;
    highp float param_120 = 1.5625;
    highp float param_121 = -0.5625;
    wB_9 = (AF1_x(param_120) * wB_9) + AF1_x(param_121);
    highp float w_13 = wB_9 * wA_9;
    aC += (g * w_13);
    aW += w_13;
    highp vec2 v_10;
    v_10.x = ((1.0 - pp.x) * dir.x) + ((2.0 - pp.y) * dir.y);
    v_10.y = ((1.0 - pp.x) * (-dir.y)) + ((2.0 - pp.y) * dir.x);
    v_10 *= len2;
    highp float d2_10 = min((v_10.x * v_10.x) + (v_10.y * v_10.y), clp);
    highp float param_122 = 0.4000000059604644775390625;
    highp float param_123 = -1.0;
    highp float wB_10 = (AF1_x(param_122) * d2_10) + AF1_x(param_123);
    highp float param_124 = -1.0;
    highp float wA_10 = (lob * d2_10) + AF1_x(param_124);
    wB_10 *= wB_10;
    wA_10 *= wA_10;
    highp float param_125 = 1.5625;
    highp float param_126 = -0.5625;
    wB_10 = (AF1_x(param_125) * wB_10) + AF1_x(param_126);
    highp float w_14 = wB_10 * wA_10;
    aC += (o * w_14);
    aW += w_14;
    highp vec2 v_11;
    v_11.x = ((0.0 - pp.x) * dir.x) + ((2.0 - pp.y) * dir.y);
    v_11.y = ((0.0 - pp.x) * (-dir.y)) + ((2.0 - pp.y) * dir.x);
    v_11 *= len2;
    highp float d2_11 = min((v_11.x * v_11.x) + (v_11.y * v_11.y), clp);
    highp float param_127 = 0.4000000059604644775390625;
    highp float param_128 = -1.0;
    highp float wB_11 = (AF1_x(param_127) * d2_11) + AF1_x(param_128);
    highp float param_129 = -1.0;
    highp float wA_11 = (lob * d2_11) + AF1_x(param_129);
    wB_11 *= wB_11;
    wA_11 *= wA_11;
    highp float param_130 = 1.5625;
    highp float param_131 = -0.5625;
    wB_11 = (AF1_x(param_130) * wB_11) + AF1_x(param_131);
    highp float w_15 = wB_11 * wA_11;
    aC += (n * w_15);
    aW += w_15;
    highp float param_132 = aW;
    highp float param_133 = ARcpF1(param_132);
    highp vec3 pix = min(max4, max(min4, aC * AF3_x(param_133)));
    FragColor = vec4(pix, 1.0);
}

