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
    highp float FSR_SHARPENING;
    highp float FSR_FILMGRAIN;
    highp float FSR_GRAINCOLOR;
    highp float FSR_GRAINPDF;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
uvec4 con0;

void FsrRcasCon(inout uvec4 con, inout highp float sharpness)
{
    sharpness = exp2(-sharpness);
    highp vec2 hSharp = vec2(sharpness);
    con.x = floatBitsToUint(sharpness);
    con.y = packHalf2x16(hSharp);
    con.z = 0u;
    con.w = 0u;
}

highp vec4 FsrRcasLoadF(ivec2 p)
{
    return texelFetch(Source, p, 0);
}

void FsrRcasInputF(highp float r, highp float g, highp float b)
{
}

highp float AF1_x(highp float a)
{
    return a;
}

highp float AMax3F1(highp float x, highp float y, highp float z)
{
    return max(x, max(y, z));
}

highp float AMin3F1(highp float x, highp float y, highp float z)
{
    return min(x, min(y, z));
}

uint AU1_x(uint a)
{
    return a;
}

highp float APrxMedRcpF1(highp float a)
{
    uint param = 2129764351u;
    highp float b = uintBitsToFloat(AU1_x(param) - floatBitsToUint(a));
    highp float param_1 = 2.0;
    return b * (((-b) * a) + AF1_x(param_1));
}

highp float ASatF1(highp float x)
{
    highp float param = 0.0;
    highp float param_1 = 1.0;
    return clamp(x, AF1_x(param), AF1_x(param_1));
}

highp float ARcpF1(highp float x)
{
    highp float param = 1.0;
    return AF1_x(param) / x;
}

void FsrRcasF(out highp float pixR, out highp float pixG, out highp float pixB, uvec2 ip, uvec4 con)
{
    ivec2 sp = ivec2(ip);
    ivec2 param = sp + ivec2(0, -1);
    highp vec3 b = FsrRcasLoadF(param).xyz;
    ivec2 param_1 = sp + ivec2(-1, 0);
    highp vec3 d = FsrRcasLoadF(param_1).xyz;
    ivec2 param_2 = sp;
    highp vec3 e = FsrRcasLoadF(param_2).xyz;
    ivec2 param_3 = sp + ivec2(1, 0);
    highp vec3 f = FsrRcasLoadF(param_3).xyz;
    ivec2 param_4 = sp + ivec2(0, 1);
    highp vec3 h = FsrRcasLoadF(param_4).xyz;
    highp float bR = b.x;
    highp float bG = b.y;
    highp float bB = b.z;
    highp float dR = d.x;
    highp float dG = d.y;
    highp float dB = d.z;
    highp float eR = e.x;
    highp float eG = e.y;
    highp float eB = e.z;
    highp float fR = f.x;
    highp float fG = f.y;
    highp float fB = f.z;
    highp float hR = h.x;
    highp float hG = h.y;
    highp float hB = h.z;
    highp float param_5 = bR;
    highp float param_6 = bG;
    highp float param_7 = bB;
    FsrRcasInputF(param_5, param_6, param_7);
    bR = param_5;
    bG = param_6;
    bB = param_7;
    highp float param_8 = dR;
    highp float param_9 = dG;
    highp float param_10 = dB;
    FsrRcasInputF(param_8, param_9, param_10);
    dR = param_8;
    dG = param_9;
    dB = param_10;
    highp float param_11 = eR;
    highp float param_12 = eG;
    highp float param_13 = eB;
    FsrRcasInputF(param_11, param_12, param_13);
    eR = param_11;
    eG = param_12;
    eB = param_13;
    highp float param_14 = fR;
    highp float param_15 = fG;
    highp float param_16 = fB;
    FsrRcasInputF(param_14, param_15, param_16);
    fR = param_14;
    fG = param_15;
    fB = param_16;
    highp float param_17 = hR;
    highp float param_18 = hG;
    highp float param_19 = hB;
    FsrRcasInputF(param_17, param_18, param_19);
    hR = param_17;
    hG = param_18;
    hB = param_19;
    highp float param_20 = 0.5;
    highp float param_21 = 0.5;
    highp float bL = (bB * AF1_x(param_20)) + ((bR * AF1_x(param_21)) + bG);
    highp float param_22 = 0.5;
    highp float param_23 = 0.5;
    highp float dL = (dB * AF1_x(param_22)) + ((dR * AF1_x(param_23)) + dG);
    highp float param_24 = 0.5;
    highp float param_25 = 0.5;
    highp float eL = (eB * AF1_x(param_24)) + ((eR * AF1_x(param_25)) + eG);
    highp float param_26 = 0.5;
    highp float param_27 = 0.5;
    highp float fL = (fB * AF1_x(param_26)) + ((fR * AF1_x(param_27)) + fG);
    highp float param_28 = 0.5;
    highp float param_29 = 0.5;
    highp float hL = (hB * AF1_x(param_28)) + ((hR * AF1_x(param_29)) + hG);
    highp float param_30 = 0.25;
    highp float param_31 = 0.25;
    highp float param_32 = 0.25;
    highp float param_33 = 0.25;
    highp float nz = ((((AF1_x(param_30) * bL) + (AF1_x(param_31) * dL)) + (AF1_x(param_32) * fL)) + (AF1_x(param_33) * hL)) - eL;
    highp float param_34 = bL;
    highp float param_35 = dL;
    highp float param_36 = eL;
    highp float param_37 = AMax3F1(param_34, param_35, param_36);
    highp float param_38 = fL;
    highp float param_39 = hL;
    highp float param_40 = bL;
    highp float param_41 = dL;
    highp float param_42 = eL;
    highp float param_43 = AMin3F1(param_40, param_41, param_42);
    highp float param_44 = fL;
    highp float param_45 = hL;
    highp float param_46 = AMax3F1(param_37, param_38, param_39) - AMin3F1(param_43, param_44, param_45);
    highp float param_47 = abs(nz) * APrxMedRcpF1(param_46);
    nz = ASatF1(param_47);
    highp float param_48 = -0.5;
    highp float param_49 = 1.0;
    nz = (AF1_x(param_48) * nz) + AF1_x(param_49);
    highp float param_50 = bR;
    highp float param_51 = dR;
    highp float param_52 = fR;
    highp float mn4R = min(AMin3F1(param_50, param_51, param_52), hR);
    highp float param_53 = bG;
    highp float param_54 = dG;
    highp float param_55 = fG;
    highp float mn4G = min(AMin3F1(param_53, param_54, param_55), hG);
    highp float param_56 = bB;
    highp float param_57 = dB;
    highp float param_58 = fB;
    highp float mn4B = min(AMin3F1(param_56, param_57, param_58), hB);
    highp float param_59 = bR;
    highp float param_60 = dR;
    highp float param_61 = fR;
    highp float mx4R = max(AMax3F1(param_59, param_60, param_61), hR);
    highp float param_62 = bG;
    highp float param_63 = dG;
    highp float param_64 = fG;
    highp float mx4G = max(AMax3F1(param_62, param_63, param_64), hG);
    highp float param_65 = bB;
    highp float param_66 = dB;
    highp float param_67 = fB;
    highp float mx4B = max(AMax3F1(param_65, param_66, param_67), hB);
    highp vec2 peakC = vec2(1.0, -4.0);
    highp float param_68 = 4.0;
    highp float param_69 = AF1_x(param_68) * mx4R;
    highp float hitMinR = min(mn4R, eR) * ARcpF1(param_69);
    highp float param_70 = 4.0;
    highp float param_71 = AF1_x(param_70) * mx4G;
    highp float hitMinG = min(mn4G, eG) * ARcpF1(param_71);
    highp float param_72 = 4.0;
    highp float param_73 = AF1_x(param_72) * mx4B;
    highp float hitMinB = min(mn4B, eB) * ARcpF1(param_73);
    highp float param_74 = 4.0;
    highp float param_75 = (AF1_x(param_74) * mn4R) + peakC.y;
    highp float hitMaxR = (peakC.x - max(mx4R, eR)) * ARcpF1(param_75);
    highp float param_76 = 4.0;
    highp float param_77 = (AF1_x(param_76) * mn4G) + peakC.y;
    highp float hitMaxG = (peakC.x - max(mx4G, eG)) * ARcpF1(param_77);
    highp float param_78 = 4.0;
    highp float param_79 = (AF1_x(param_78) * mn4B) + peakC.y;
    highp float hitMaxB = (peakC.x - max(mx4B, eB)) * ARcpF1(param_79);
    highp float lobeR = max(-hitMinR, hitMaxR);
    highp float lobeG = max(-hitMinG, hitMaxG);
    highp float lobeB = max(-hitMinB, hitMaxB);
    highp float param_80 = -0.1875;
    highp float param_81 = lobeR;
    highp float param_82 = lobeG;
    highp float param_83 = lobeB;
    highp float param_84 = 0.0;
    highp float lobe = max(AF1_x(param_80), min(AMax3F1(param_81, param_82, param_83), AF1_x(param_84))) * uintBitsToFloat(con.x);
    highp float param_85 = 4.0;
    highp float param_86 = 1.0;
    highp float param_87 = (AF1_x(param_85) * lobe) + AF1_x(param_86);
    highp float rcpL = APrxMedRcpF1(param_87);
    pixR = (((((lobe * bR) + (lobe * dR)) + (lobe * hR)) + (lobe * fR)) + eR) * rcpL;
    pixG = (((((lobe * bG) + (lobe * dG)) + (lobe * hG)) + (lobe * fG)) + eG) * rcpL;
    pixB = (((((lobe * bB) + (lobe * dB)) + (lobe * hB)) + (lobe * fB)) + eB) * rcpL;
}

highp float prng(highp vec2 uv, highp float time)
{
    return fract(sin(dot(uv + vec2(fract(time)), vec2(12.98980045318603515625, 78.233001708984375))) * 43758.546875);
}

highp float pdf(inout highp float _noise, highp float shape)
{
    highp float orig = (_noise * 2.0) - 1.0;
    _noise = pow(abs(orig), shape);
    _noise *= sign(orig);
    _noise -= sign(orig);
    return _noise * 0.5;
}

highp vec3 AF3_x(highp float a)
{
    return vec3(a);
}

void FsrLfgaF(inout highp vec3 c, highp vec3 t, highp float a)
{
    highp float param = a;
    highp float param_1 = 1.0;
    c += ((t * AF3_x(param)) * min(AF3_x(param_1) - c, c));
}

void main()
{
    highp float param_1 = params.FSR_SHARPENING;
    uvec4 param;
    FsrRcasCon(param, param_1);
    con0 = param;
    uvec2 gxy = uvec2(vTexCoord * params.OutputSize.xy);
    highp vec3 Gamma2Color = vec3(0.0);
    uvec2 param_5 = gxy;
    uvec4 param_6 = con0;
    highp float param_2;
    highp float param_3;
    highp float param_4;
    FsrRcasF(param_2, param_3, param_4, param_5, param_6);
    Gamma2Color.x = param_2;
    Gamma2Color.y = param_3;
    Gamma2Color.z = param_4;
    if (params.FSR_FILMGRAIN > 0.0)
    {
        if (params.FSR_GRAINCOLOR == 0.0)
        {
            highp vec2 param_7 = vTexCoord;
            highp float param_8 = float(params.FrameCount) * 0.10999999940395355224609375;
            highp float param_9 = prng(param_7, param_8);
            highp float param_10 = params.FSR_GRAINPDF;
            highp float _810 = pdf(param_9, param_10);
            highp float _noise = _810;
            highp vec3 param_11 = Gamma2Color;
            highp vec3 param_12 = vec3(_noise);
            highp float param_13 = params.FSR_FILMGRAIN;
            FsrLfgaF(param_11, param_12, param_13);
            Gamma2Color = param_11;
        }
        else
        {
            highp vec2 param_14 = vTexCoord;
            highp float param_15 = float(params.FrameCount) * 0.10999999940395355224609375;
            highp float param_16 = prng(param_14, param_15);
            highp float param_17 = params.FSR_GRAINPDF;
            highp float _835 = pdf(param_16, param_17);
            highp vec2 param_18 = vTexCoord;
            highp float param_19 = float(params.FrameCount) * 0.12999999523162841796875;
            highp float param_20 = prng(param_18, param_19);
            highp float param_21 = params.FSR_GRAINPDF;
            highp float _849 = pdf(param_20, param_21);
            highp vec2 param_22 = vTexCoord;
            highp float param_23 = float(params.FrameCount) * 0.17000000178813934326171875;
            highp float param_24 = prng(param_22, param_23);
            highp float param_25 = params.FSR_GRAINPDF;
            highp float _863 = pdf(param_24, param_25);
            highp vec3 rgbNoise = vec3(_835, _849, _863);
            highp vec3 param_26 = Gamma2Color;
            highp vec3 param_27 = rgbNoise;
            highp float param_28 = params.FSR_FILMGRAIN;
            FsrLfgaF(param_26, param_27, param_28);
            Gamma2Color = param_26;
        }
    }
    FragColor = vec4(Gamma2Color, 1.0);
}

