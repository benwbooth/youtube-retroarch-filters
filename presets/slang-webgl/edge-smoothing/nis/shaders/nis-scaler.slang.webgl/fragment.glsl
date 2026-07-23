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
    highp float NIS_SHARPNESS;
};

uniform Push params;

uniform highp sampler2D NISCoef;
uniform highp sampler2D NISLuma;
uniform highp sampler2D Original;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float kDetectRatio;
highp float kDetectThres;
highp float kMinContrastRatio;
highp float kSharpStartY;
highp float kSharpStrengthMin;
highp float kSharpLimitMin;
highp float kRatioNorm;
highp float kSharpScaleY;
highp float kSharpStrengthScale;
highp float kSharpLimitScale;
highp float kContrastBoost;
highp float kEps;
highp float P[36];

void NISConfigSDR(inout highp float sharpness)
{
    sharpness = clamp(sharpness, 0.0, 1.0);
    highp float slider = sharpness - 0.5;
    highp float MaxScale = (slider >= 0.0) ? 1.25 : 1.75;
    highp float MinScale = (slider >= 0.0) ? 1.25 : 1.0;
    highp float LimitScale = (slider >= 0.0) ? 1.25 : 1.0;
    kDetectRatio = 2.201171875;
    kDetectThres = 0.0625;
    kMinContrastRatio = 2.0;
    highp float kMaxContrastRatio = 10.0;
    kSharpStartY = 0.449999988079071044921875;
    highp float kSharpEndY = 0.89999997615814208984375;
    kSharpStrengthMin = max(0.0, 0.4000000059604644775390625 + ((slider * MinScale) * 1.2000000476837158203125));
    highp float kSharpStrengthMax = 1.60000002384185791015625 + ((slider * MaxScale) * 1.7999999523162841796875);
    kSharpLimitMin = max(0.100000001490116119384765625, 0.14000000059604644775390625 + ((slider * LimitScale) * 0.319999992847442626953125));
    highp float kSharpLimitMax = 0.5 + ((slider * LimitScale) * 0.60000002384185791015625);
    kRatioNorm = 1.0 / (kMaxContrastRatio - kMinContrastRatio);
    kSharpScaleY = 1.0 / (kSharpEndY - kSharpStartY);
    kSharpStrengthScale = kSharpStrengthMax - kSharpStrengthMin;
    kSharpLimitScale = kSharpLimitMax - kSharpLimitMin;
    kContrastBoost = 1.0;
    kEps = 0.0039215688593685626983642578125;
}

highp vec4 GetEdgeMap(int bi, int bj)
{
    highp float g_0 = abs(((((P[((0 + bi) * 6) + (0 + bj)] + P[((0 + bi) * 6) + (1 + bj)]) + P[((0 + bi) * 6) + (2 + bj)]) - P[((2 + bi) * 6) + (0 + bj)]) - P[((2 + bi) * 6) + (1 + bj)]) - P[((2 + bi) * 6) + (2 + bj)]);
    highp float g_45 = abs(((((P[((1 + bi) * 6) + (0 + bj)] + P[((0 + bi) * 6) + (0 + bj)]) + P[((0 + bi) * 6) + (1 + bj)]) - P[((2 + bi) * 6) + (1 + bj)]) - P[((2 + bi) * 6) + (2 + bj)]) - P[((1 + bi) * 6) + (2 + bj)]);
    highp float g_90 = abs(((((P[((0 + bi) * 6) + (0 + bj)] + P[((1 + bi) * 6) + (0 + bj)]) + P[((2 + bi) * 6) + (0 + bj)]) - P[((0 + bi) * 6) + (2 + bj)]) - P[((1 + bi) * 6) + (2 + bj)]) - P[((2 + bi) * 6) + (2 + bj)]);
    highp float g_135 = abs(((((P[((1 + bi) * 6) + (0 + bj)] + P[((2 + bi) * 6) + (0 + bj)]) + P[((2 + bi) * 6) + (1 + bj)]) - P[((0 + bi) * 6) + (1 + bj)]) - P[((0 + bi) * 6) + (2 + bj)]) - P[((1 + bi) * 6) + (2 + bj)]);
    highp float g_0_90_max = max(g_0, g_90);
    highp float g_0_90_min = min(g_0, g_90);
    highp float g_45_135_max = max(g_45, g_135);
    highp float g_45_135_min = min(g_45, g_135);
    if ((g_0_90_max + g_45_135_max) == 0.0)
    {
        return vec4(0.0);
    }
    highp float e_0_90 = min(g_0_90_max / (g_0_90_max + g_45_135_max), 1.0);
    highp float e_45_135 = 1.0 - e_0_90;
    bool c_0_90 = ((g_0_90_max > (g_0_90_min * kDetectRatio)) && (g_0_90_max > kDetectThres)) && (g_0_90_max > g_45_135_min);
    bool c_45_135 = ((g_45_135_max > (g_45_135_min * kDetectRatio)) && (g_45_135_max > kDetectThres)) && (g_45_135_max > g_0_90_min);
    bool c_g_0_90 = g_0_90_max == g_0;
    bool c_g_45_135 = g_45_135_max == g_45;
    highp float f_e_0_90 = (c_0_90 && c_45_135) ? e_0_90 : 1.0;
    highp float f_e_45_135 = (c_0_90 && c_45_135) ? e_45_135 : 1.0;
    highp float weight_0 = (c_0_90 && c_g_0_90) ? f_e_0_90 : 0.0;
    highp float weight_90 = (c_0_90 && (!c_g_0_90)) ? f_e_0_90 : 0.0;
    highp float weight_45 = (c_45_135 && c_g_45_135) ? f_e_45_135 : 0.0;
    highp float weight_135 = (c_45_135 && (!c_g_45_135)) ? f_e_45_135 : 0.0;
    return vec4(weight_0, weight_90, weight_45, weight_135);
}

highp vec4 GetInterpEdgeMap(highp vec4 e00, highp vec4 e01, highp vec4 e10, highp vec4 e11, highp float fx, highp float fy)
{
    highp vec4 h0 = mix(e00, e01, vec4(fx));
    highp vec4 h1 = mix(e10, e11, vec4(fx));
    return mix(h0, h1, vec4(fy));
}

highp float cScaler(int phase, int tap)
{
    return texelFetch(NISCoef, ivec2(tap, phase), 0).x;
}

highp float FilterNormal(inout int phase_x, inout int phase_y)
{
    phase_x = clamp(phase_x, 0, 63);
    phase_y = clamp(phase_y, 0, 63);
    highp float h_acc = 0.0;
    for (int j = 0; j < 6; j++)
    {
        highp float v_acc = 0.0;
        for (int i = 0; i < 6; i++)
        {
            int param = phase_y;
            int param_1 = i;
            v_acc += (P[(i * 6) + j] * cScaler(param, param_1));
        }
        int param_2 = phase_x;
        int param_3 = j;
        h_acc += (v_acc * cScaler(param_2, param_3));
    }
    return h_acc;
}

highp float cUSM(int phase, int tap)
{
    return texelFetch(NISCoef, ivec2(tap, phase + 64), 0).x;
}

highp float CalcLTI(highp float p0, highp float p1, highp float p2, highp float p3, highp float p4, highp float p5, int phase_index)
{
    bool selector = phase_index <= 32;
    highp float sel = selector ? p0 : p3;
    highp float a_min = min(min(p1, p2), sel);
    highp float a_max = max(max(p1, p2), sel);
    sel = selector ? p2 : p5;
    highp float b_min = min(min(p3, p4), sel);
    highp float b_max = max(max(p3, p4), sel);
    highp float a_cont = a_max - a_min;
    highp float b_cont = b_max - b_min;
    highp float cont_ratio = max(a_cont, b_cont) / (min(a_cont, b_cont) + kEps);
    return (1.0 - clamp((cont_ratio - kMinContrastRatio) * kRatioNorm, 0.0, 1.0)) * kContrastBoost;
}

highp float EvalPoly6(highp float pxl[6], inout int phase_int)
{
    phase_int = clamp(phase_int, 0, 63);
    highp float y = 0.0;
    for (int i = 0; i < 6; i++)
    {
        int param = phase_int;
        int param_1 = i;
        y += (cScaler(param, param_1) * pxl[i]);
    }
    highp float y_usm = 0.0;
    for (int i_1 = 0; i_1 < 6; i_1++)
    {
        int param_2 = phase_int;
        int param_3 = i_1;
        y_usm += (cUSM(param_2, param_3) * pxl[i_1]);
    }
    highp float y_scale = 1.0 - clamp((y - kSharpStartY) * kSharpScaleY, 0.0, 1.0);
    highp float y_sharpness = (y_scale * kSharpStrengthScale) + kSharpStrengthMin;
    y_usm *= y_sharpness;
    highp float y_sharpness_limit = ((y_scale * kSharpLimitScale) + kSharpLimitMin) * y;
    y_usm = min(y_sharpness_limit, max(-y_sharpness_limit, y_usm));
    highp float param_4 = pxl[0];
    highp float param_5 = pxl[1];
    highp float param_6 = pxl[2];
    highp float param_7 = pxl[3];
    highp float param_8 = pxl[4];
    highp float param_9 = pxl[5];
    int param_10 = phase_int;
    y_usm *= CalcLTI(param_4, param_5, param_6, param_7, param_8, param_9, param_10);
    return y + y_usm;
}

highp float AddDirFilters(highp float fx, highp float fy, int fx_int, int fy_int, highp vec4 w)
{
    highp float f = 0.0;
    if (w.x > 0.0)
    {
        highp float interp0Deg[6];
        for (int i = 0; i < 6; i++)
        {
            interp0Deg[i] = mix(P[(i * 6) + 2], P[(i * 6) + 3], fx);
        }
        highp float param[6] = interp0Deg;
        int param_1 = fy_int;
        highp float _836 = EvalPoly6(param, param_1);
        f += (_836 * w.x);
    }
    if (w.y > 0.0)
    {
        highp float interp90Deg[6];
        for (int i_1 = 0; i_1 < 6; i_1++)
        {
            interp90Deg[i_1] = mix(P[12 + i_1], P[18 + i_1], fy);
        }
        highp float param_2[6] = interp90Deg;
        int param_3 = fx_int;
        highp float _876 = EvalPoly6(param_2, param_3);
        f += (_876 * w.y);
    }
    if (w.z > 0.0)
    {
        highp float pphase_b45 = 0.5 + (0.5 * (fx - fy));
        highp float t[7];
        t[1] = mix(P[13], P[8], pphase_b45);
        t[3] = mix(P[20], P[15], pphase_b45);
        t[5] = mix(P[27], P[22], pphase_b45);
        pphase_b45 -= 0.5;
        highp float _929;
        if (pphase_b45 >= 0.0)
        {
            _929 = P[2];
        }
        else
        {
            _929 = P[12];
        }
        highp float a = _929;
        highp float _941;
        if (pphase_b45 >= 0.0)
        {
            _941 = P[9];
        }
        else
        {
            _941 = P[19];
        }
        highp float b = _941;
        highp float _955;
        if (pphase_b45 >= 0.0)
        {
            _955 = P[16];
        }
        else
        {
            _955 = P[26];
        }
        highp float c = _955;
        highp float _969;
        if (pphase_b45 >= 0.0)
        {
            _969 = P[23];
        }
        else
        {
            _969 = P[33];
        }
        highp float d = _969;
        t[0] = mix(P[7], a, abs(pphase_b45));
        t[2] = mix(P[14], b, abs(pphase_b45));
        t[4] = mix(P[21], c, abs(pphase_b45));
        t[6] = mix(P[28], d, abs(pphase_b45));
        highp float pphase_p45 = fx + fy;
        highp float interp45Deg[6];
        if (pphase_p45 >= 1.0)
        {
            for (int i_2 = 0; i_2 < 6; i_2++)
            {
                interp45Deg[i_2] = t[i_2 + 1];
            }
            pphase_p45 -= 1.0;
        }
        else
        {
            for (int i_3 = 0; i_3 < 6; i_3++)
            {
                interp45Deg[i_3] = t[i_3];
            }
        }
        highp float param_4[6] = interp45Deg;
        int param_5 = int(pphase_p45 * 64.0);
        highp float _1062 = EvalPoly6(param_4, param_5);
        f += (_1062 * w.z);
    }
    if (w.w > 0.0)
    {
        highp float pphase_b135 = 0.5 * (fx + fy);
        highp float t_1[7];
        t_1[1] = mix(P[19], P[26], pphase_b135);
        t_1[3] = mix(P[14], P[21], pphase_b135);
        t_1[5] = mix(P[9], P[16], pphase_b135);
        pphase_b135 -= 0.5;
        highp float _1106;
        if (pphase_b135 >= 0.0)
        {
            _1106 = P[32];
        }
        else
        {
            _1106 = P[18];
        }
        highp float a_1 = _1106;
        highp float _1118;
        if (pphase_b135 >= 0.0)
        {
            _1118 = P[27];
        }
        else
        {
            _1118 = P[13];
        }
        highp float b_1 = _1118;
        highp float _1130;
        if (pphase_b135 >= 0.0)
        {
            _1130 = P[22];
        }
        else
        {
            _1130 = P[8];
        }
        highp float c_1 = _1130;
        highp float _1142;
        if (pphase_b135 >= 0.0)
        {
            _1142 = P[17];
        }
        else
        {
            _1142 = P[3];
        }
        highp float d_1 = _1142;
        t_1[0] = mix(P[25], a_1, abs(pphase_b135));
        t_1[2] = mix(P[20], b_1, abs(pphase_b135));
        t_1[4] = mix(P[15], c_1, abs(pphase_b135));
        t_1[6] = mix(P[10], d_1, abs(pphase_b135));
        highp float pphase_p135 = 1.0 + (fx - fy);
        highp float interp135Deg[6];
        if (pphase_p135 >= 1.0)
        {
            for (int i_4 = 0; i_4 < 6; i_4++)
            {
                interp135Deg[i_4] = t_1[i_4 + 1];
            }
            pphase_p135 -= 1.0;
        }
        else
        {
            for (int i_5 = 0; i_5 < 6; i_5++)
            {
                interp135Deg[i_5] = t_1[i_5];
            }
        }
        highp float param_6[6] = interp135Deg;
        int param_7 = int(pphase_p135 * 64.0);
        highp float _1232 = EvalPoly6(param_6, param_7);
        f += (_1232 * w.w);
    }
    return f;
}

highp float getY(highp vec3 rgb)
{
    return ((0.2125999927520751953125 * rgb.x) + (0.715200006961822509765625 * rgb.y)) + (0.072200000286102294921875 * rgb.z);
}

void main()
{
    highp float param = params.NIS_SHARPNESS;
    NISConfigSDR(param);
    ivec2 dst = ivec2(vTexCoord * params.OutputSize.xy);
    highp float kScaleX = params.OriginalSize.x * params.OutputSize.z;
    highp float kScaleY = params.OriginalSize.y * params.OutputSize.w;
    highp float srcX = ((0.5 + float(dst.x)) * kScaleX) - 0.5;
    highp float srcY = ((0.5 + float(dst.y)) * kScaleY) - 0.5;
    int ix0 = int(floor(srcX));
    int iy0 = int(floor(srcY));
    highp float fx = srcX - floor(srcX);
    highp float fy = srcY - floor(srcY);
    int fx_int = int(fx * 64.0);
    int fy_int = int(fy * 64.0);
    ivec2 maxc = ivec2(params.OriginalSize.xy) - ivec2(1);
    for (int i = 0; i < 6; i++)
    {
        for (int j = 0; j < 6; j++)
        {
            ivec2 sp = clamp(ivec2(ix0 + (j - 2), iy0 + (i - 2)), ivec2(0), maxc);
            P[(i * 6) + j] = texelFetch(NISLuma, sp, 0).x;
        }
    }
    int param_1 = 1;
    int param_2 = 1;
    highp vec4 e00 = GetEdgeMap(param_1, param_2);
    int param_3 = 1;
    int param_4 = 2;
    highp vec4 e01 = GetEdgeMap(param_3, param_4);
    int param_5 = 2;
    int param_6 = 1;
    highp vec4 e10 = GetEdgeMap(param_5, param_6);
    int param_7 = 2;
    int param_8 = 2;
    highp vec4 e11 = GetEdgeMap(param_7, param_8);
    highp vec4 param_9 = e00;
    highp vec4 param_10 = e01;
    highp vec4 param_11 = e10;
    highp vec4 param_12 = e11;
    highp float param_13 = fx;
    highp float param_14 = fy;
    highp vec4 w = GetInterpEdgeMap(param_9, param_10, param_11, param_12, param_13, param_14);
    highp float baseWeight = (((1.0 - w.x) - w.y) - w.z) - w.w;
    int param_15 = fx_int;
    int param_16 = fy_int;
    highp float _1414 = FilterNormal(param_15, param_16);
    highp float opY = _1414 * baseWeight;
    highp float param_17 = fx;
    highp float param_18 = fy;
    int param_19 = fx_int;
    int param_20 = fy_int;
    highp vec4 param_21 = w;
    opY += AddDirFilters(param_17, param_18, param_19, param_20, param_21);
    highp vec2 coord = vec2((srcX + 0.5) * params.OriginalSize.z, (srcY + 0.5) * params.OriginalSize.w);
    highp vec3 op = textureLod(Original, coord, 0.0).xyz;
    highp vec3 param_22 = op;
    highp float y = getY(param_22);
    highp float corr = opY - y;
    op += vec3(corr);
    FragColor = vec4(clamp(op, vec3(0.0), vec3(1.0)), 1.0);
}

