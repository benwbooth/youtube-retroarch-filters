#version 300 es
precision highp float;
precision highp int;

struct Colorimetry
{
    highp vec2 red_xy;
    highp vec2 green_xy;
    highp vec2 blue_xy;
    highp vec2 white_xy;
};

struct BradfordParams
{
    highp vec3 wref_RGB;
    highp vec2 rg_scale;
    highp float b_out;
    highp float p;
};

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float R_X;
    highp float R_Y;
    highp float G_X;
    highp float G_Y;
    highp float B_X;
    highp float B_Y;
    highp float W_X;
    highp float W_Y;
    highp float CHROMATIC_ADAPTATION;
    highp float ADAPTATION_LEVEL;
    highp float GAMUT_COMPRESSION;
    highp float COLORIMETRY_PRESET;
    highp float TONEMAP_TYPE;
    highp float USER_PICTURE;
    highp float USER_BRIGHTNESS;
};

uniform Push config;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec2 colorimetry_red_xy;
in highp vec2 colorimetry_green_xy;
in highp vec2 colorimetry_blue_xy;
in highp vec2 colorimetry_white_xy;
in highp float white_level;
in highp mat3 cat_transform;
in highp vec3 bradford_params_wref_RGB;
in highp vec2 bradford_params_rg_scale;
in highp float bradford_params_b_out;
in highp float bradford_params_p;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 luv_scale;
in highp vec2 ipt_scale;
in highp float max_luma_weight;
in highp vec3 ref_XYZ;
highp mat3 XYZ_TO_sRGB;
highp mat3 XYZ_TO_BT2020;
highp mat3 XYZ_TO_AdobeRGB;
highp mat3 XYZ_TO_DCIP3;
highp mat3 XYZ_TO_NTSC;
highp mat3 XYZ_TO_NTSC_J;
highp mat3 XYZ_TO_EBU;
highp mat3 XYZ_TO_SMPTE_C;
highp mat3 sRGB_TO_XYZ;
highp mat3 DCIP3_TO_XYZ;
highp mat3 NTSC_TO_XYZ;
highp mat3 NTSC_J_TO_XYZ;
highp mat3 EBU_TO_XYZ;
highp mat3 SMPTE_C_TO_XYZ;
highp mat3 BT2020_TO_XYZ;
highp mat3 XYZ_TO_LMS;
highp mat3 LMS_TO_XYZ;
highp mat3 RGB_TO_YIQ;
highp mat3 YIQ_TO_RGB;
highp mat3 RGB_TO_YPbPr;
highp mat3 YPbPr_TO_RGB;
highp mat3 RGB_TO_YCbCr;
highp mat3 YCbCr_TO_RGB;
highp mat3 ParkerCCorrection;
highp mat3 Parker9300Correction;

void unpack_gain_pair(highp float _packed, out highp float avg_gain, out highp float peak_gain)
{
    highp float combined = floor((_packed * 65535.0) + 0.5);
    highp float avg8 = floor(combined / 256.0);
    highp float peak8 = combined - (avg8 * 256.0);
    avg_gain = avg8 / 255.0;
    peak_gain = peak8 / 255.0;
}

highp float sdr_linear(highp float x)
{
    highp float _423;
    if (x < 0.017999999225139617919921875)
    {
        _423 = x / 4.5;
    }
    else
    {
        _423 = pow((x + 0.098999999463558197021484375) / 1.09899997711181640625, 2.22222232818603515625);
    }
    return _423;
}

highp vec3 xyY_to_XYZ(highp vec3 xyY)
{
    highp float x = xyY.x;
    highp float y = xyY.y;
    highp float Y = xyY.z;
    highp float z = (1.0 - x) - y;
    return vec3((Y * x) / y, Y, (Y * z) / y);
}

highp vec3 rgb_to_YrYgYb(highp vec3 rgb, Colorimetry colorimetry)
{
    highp vec3 red_XYZ = xyY_to_XYZ(vec3(colorimetry.red_xy.x, colorimetry.red_xy.y, 1.0));
    highp vec3 green_XYZ = xyY_to_XYZ(vec3(colorimetry.green_xy.x, colorimetry.green_xy.y, 1.0));
    highp vec3 blue_XYZ = xyY_to_XYZ(vec3(colorimetry.blue_xy.x, colorimetry.blue_xy.y, 1.0));
    highp vec3 white_XYZ = xyY_to_XYZ(vec3(colorimetry.white_xy.x, colorimetry.white_xy.y, 1.0));
    highp mat3 primary_XYZ = mat3(vec3(red_XYZ), vec3(green_XYZ), vec3(blue_XYZ));
    highp vec3 S = inverse(primary_XYZ) * white_XYZ;
    return rgb * S;
}

highp vec3 render_debug_card(highp vec2 uv, highp float safe_gain, highp float peak_gain, Colorimetry colorimetry, out highp float high_peak)
{
    highp float out_gray = 0.0;
    highp vec3 out_color = vec3(0.0);
    high_peak = 100.0;
    highp float row = floor(uv.y * 6.0);
    if (row < 1.0)
    {
        highp float step_index = floor(uv.x * 10.0);
        out_gray = clamp(step_index / 9.0, 0.0, 1.0);
        out_color = vec3(out_gray);
    }
    else
    {
        if (row < 2.0)
        {
            highp float step_index_1 = floor(uv.x * 10.0);
            highp float code = clamp(step_index_1 / 9.0, 0.0, 1.0);
            out_gray = sdr_linear(code);
            out_color = vec3(out_gray);
        }
        else
        {
            if (row < 3.0)
            {
                if (uv.x < 0.5)
                {
                    out_gray = safe_gain;
                }
                else
                {
                    out_gray = peak_gain;
                }
                out_color = vec3(out_gray);
            }
            else
            {
                if (row < 4.0)
                {
                    highp float step_index_2 = floor(uv.x * 10.0);
                    highp float t = clamp(step_index_2 / 9.0, 0.0, 1.0);
                    out_gray = pow(100.0, t);
                    out_color = vec3(out_gray);
                }
                else
                {
                    if (row < 5.0)
                    {
                        highp float bar = floor(uv.x * 7.0);
                        if (bar < 1.0)
                        {
                            out_color = vec3(1.0);
                        }
                        else
                        {
                            if (bar < 2.0)
                            {
                                out_color = vec3(1.0, 1.0, 0.0);
                            }
                            else
                            {
                                if (bar < 3.0)
                                {
                                    out_color = vec3(0.0, 1.0, 1.0);
                                }
                                else
                                {
                                    if (bar < 4.0)
                                    {
                                        out_color = vec3(0.0, 1.0, 0.0);
                                    }
                                    else
                                    {
                                        if (bar < 5.0)
                                        {
                                            out_color = vec3(1.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            if (bar < 6.0)
                                            {
                                                out_color = vec3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                out_color = vec3(0.0, 0.0, 1.0);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        out_color *= 0.75;
                    }
                    else
                    {
                        if (row < 6.0)
                        {
                            highp float bar_1 = floor(uv.x * 7.0);
                            if (bar_1 < 1.0)
                            {
                                out_color = vec3(1.0);
                            }
                            else
                            {
                                if (bar_1 < 2.0)
                                {
                                    out_color = vec3(1.0, 1.0, 0.0);
                                }
                                else
                                {
                                    if (bar_1 < 3.0)
                                    {
                                        out_color = vec3(0.0, 1.0, 1.0);
                                    }
                                    else
                                    {
                                        if (bar_1 < 4.0)
                                        {
                                            out_color = vec3(0.0, 1.0, 0.0);
                                        }
                                        else
                                        {
                                            if (bar_1 < 5.0)
                                            {
                                                out_color = vec3(1.0, 0.0, 1.0);
                                            }
                                            else
                                            {
                                                if (bar_1 < 6.0)
                                                {
                                                    out_color = vec3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    out_color = vec3(0.0, 0.0, 1.0);
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            out_color *= 4.0;
                        }
                    }
                }
            }
        }
    }
    highp vec3 param = out_color;
    Colorimetry param_1 = colorimetry;
    return rgb_to_YrYgYb(param, param_1);
}

highp float uncharted2_tonemap_partial(highp float x)
{
    return (((x * ((0.1500000059604644775390625 * x) + 0.0500000007450580596923828125)) + 0.0040000001899898052215576171875) / ((x * ((0.1500000059604644775390625 * x) + 0.5)) + 0.0599999986588954925537109375)) - 0.066666670143604278564453125;
}

highp float uncharted2_tonemap(highp float color, highp float exposure_bias)
{
    highp float param = color * exposure_bias;
    highp float curr = uncharted2_tonemap_partial(param);
    highp float param_1 = 11.19999980926513671875;
    highp float white_scale = 1.0 / uncharted2_tonemap_partial(param_1);
    return curr * white_scale;
}

highp vec3 YrYgYb_to_XYZ(highp vec3 YrYgYb, Colorimetry colorimetry)
{
    highp vec3 red_XYZ = xyY_to_XYZ(vec3(colorimetry.red_xy.x, colorimetry.red_xy.y, YrYgYb.x));
    highp vec3 green_XYZ = xyY_to_XYZ(vec3(colorimetry.green_xy.x, colorimetry.green_xy.y, YrYgYb.y));
    highp vec3 blue_XYZ = xyY_to_XYZ(vec3(colorimetry.blue_xy.x, colorimetry.blue_xy.y, YrYgYb.z));
    return (red_XYZ + green_XYZ) + blue_XYZ;
}

highp vec3 bradford_fast(highp vec3 color_XYZ, BradfordParams params)
{
    highp vec3 color_RGB = mat3(vec3(0.89509999752044677734375, -0.750199973583221435546875, 0.0388999991118907928466796875), vec3(0.2664000093936920166015625, 1.71350002288818359375, -0.06849999725818634033203125), vec3(-0.16140000522136688232421875, 0.0366999991238117218017578125, 1.02960002422332763671875)) * color_XYZ;
    highp vec2 adapted_RG = params.rg_scale * color_RGB.xy;
    highp float adapted_B = params.b_out * pow(color_RGB.z / params.wref_RGB.z, params.p);
    return mat3(vec3(0.986992895603179931640625, 0.4323053061962127685546875, -0.00852870009839534759521484375), vec3(-0.14705429971218109130859375, 0.518360316753387451171875, 0.0400427989661693572998046875), vec3(0.15996269881725311279296875, 0.049291200935840606689453125, 0.968486726284027099609375)) * vec3(adapted_RG, adapted_B);
}

highp vec3 XYZ_to_CIE_LUV(highp vec3 XYZ)
{
    highp float Y = XYZ.y / 1.0;
    highp float _503;
    if (Y > 0.00885600037872791290283203125)
    {
        _503 = (116.0 * pow(Y, 0.3333333432674407958984375)) - 16.0;
    }
    else
    {
        _503 = 903.29998779296875 * Y;
    }
    highp float L = _503;
    highp float denom = (XYZ.x + (15.0 * XYZ.y)) + (3.0 * XYZ.z);
    highp float _534;
    if (denom > 0.0)
    {
        _534 = (4.0 * XYZ.x) / denom;
    }
    else
    {
        _534 = 0.0;
    }
    highp float u = _534;
    highp float _548;
    if (denom > 0.0)
    {
        _548 = (9.0 * XYZ.y) / denom;
    }
    else
    {
        _548 = 0.0;
    }
    highp float v = _548;
    highp float U = (13.0 * L) * (u - 0.1978398263454437255859375);
    highp float V = (13.0 * L) * (v - 0.4683363139629364013671875);
    return vec3(L, U, V);
}

highp vec3 CIE_LUV_to_XYZ(highp vec3 LUV)
{
    highp float L = LUV.x;
    highp float U = LUV.y;
    highp float V = LUV.z;
    highp float u = 0.1978398263454437255859375 + (U / (13.0 * L));
    highp float v = 0.4683363139629364013671875 + (V / (13.0 * L));
    highp float _605;
    if (L > 8.0)
    {
        _605 = pow((L + 16.0) / 116.0, 3.0);
    }
    else
    {
        _605 = L / 903.29998779296875;
    }
    highp float Y = _605;
    highp float X = ((Y * 9.0) * u) / (4.0 * v);
    highp float Z = (Y * ((12.0 - (3.0 * u)) - (20.0 * v))) / (4.0 * v);
    return vec3(X, Y, Z);
}

highp vec3 ipt_signed_pow(highp vec3 v, highp float p)
{
    return sign(v) * pow(abs(v), vec3(p));
}

highp vec3 XYZ_to_IPT(highp vec3 XYZ)
{
    highp vec3 lms = mat3(vec3(0.40020000934600830078125, -0.22800000011920928955078125, 0.0), vec3(0.707499980926513671875, 1.14999997615814208984375, 0.0), vec3(-0.080700002610683441162109375, 0.061200000345706939697265625, 0.918399989604949951171875)) * XYZ;
    highp vec3 param = lms;
    highp float param_1 = 0.430000007152557373046875;
    highp vec3 lms_p = ipt_signed_pow(param, param_1);
    return mat3(vec3(0.4000000059604644775390625, 4.4549999237060546875, 0.805599987506866455078125), vec3(0.4000000059604644775390625, -4.8509998321533203125, 0.3571999967098236083984375), vec3(0.20000000298023223876953125, 0.3959999978542327880859375, -1.16279995441436767578125)) * lms_p;
}

highp vec3 IPT_to_XYZ(highp vec3 IPT)
{
    highp vec3 lms_p = mat3(vec3(1.0), vec3(0.0975688993930816650390625, -0.113880001008510589599609375, 0.0326150991022586822509765625), vec3(0.205226004123687744140625, 0.1332170069217681884765625, -0.67689001560211181640625)) * IPT;
    highp vec3 param = lms_p;
    highp float param_1 = 2.3255813121795654296875;
    highp vec3 lms = ipt_signed_pow(param, param_1);
    return mat3(vec3(1.85020005702972412109375, 0.366800010204315185546875, 0.0), vec3(-1.1382999420166015625, 0.643899977207183837890625, 0.0), vec3(0.23839999735355377197265625, -0.01070000045001506805419921875, 1.08889997005462646484375)) * lms;
}

highp vec3 reduce_luminance(highp vec3 color)
{
    highp float maxC = max(max(color.x, color.y), color.z);
    if (maxC > 1.0)
    {
        return color / vec3(maxC);
    }
    return color;
}

highp vec3 zebra(highp vec3 color, highp float low, highp float high, highp vec2 texCoord, highp vec2 outputSize, uint frameCount, highp float frequencyMult)
{
    bool _728 = color.x < low;
    bool _736;
    if (!_728)
    {
        _736 = color.x > high;
    }
    else
    {
        _736 = _728;
    }
    bool _743;
    if (!_736)
    {
        _743 = isinf(color.x);
    }
    else
    {
        _743 = _736;
    }
    bool _750;
    if (!_743)
    {
        _750 = isnan(color.x);
    }
    else
    {
        _750 = _743;
    }
    bool _754 = color.y < low;
    bool _762;
    if (!_754)
    {
        _762 = color.y > high;
    }
    else
    {
        _762 = _754;
    }
    bool _769;
    if (!_762)
    {
        _769 = isinf(color.y);
    }
    else
    {
        _769 = _762;
    }
    bool _776;
    if (!_769)
    {
        _776 = isnan(color.y);
    }
    else
    {
        _776 = _769;
    }
    bool _780 = color.z < low;
    bool _788;
    if (!_780)
    {
        _788 = color.z > high;
    }
    else
    {
        _788 = _780;
    }
    bool _795;
    if (!_788)
    {
        _795 = isinf(color.z);
    }
    else
    {
        _795 = _788;
    }
    bool _802;
    if (!_795)
    {
        _802 = isnan(color.z);
    }
    else
    {
        _802 = _795;
    }
    bvec3 outOfRange = bvec3(_750, _776, _802);
    if (!any(outOfRange))
    {
        return color;
    }
    highp float temporalPhase = float(frameCount) * 0.100000001490116119384765625;
    highp float temporalSquare = (sign(sin(temporalPhase)) * 0.5) + 0.5;
    highp float spatialPhase = (((texCoord.x + texCoord.y) * outputSize.x) / 2.0) * frequencyMult;
    highp float spatialSquare = (sin(spatialPhase) * 0.5) + 0.5;
    highp float modulation = abs(temporalSquare - spatialSquare);
    highp vec3 debugMask = vec3(outOfRange.x ? modulation : 1.0, outOfRange.y ? modulation : 1.0, outOfRange.z ? modulation : 1.0);
    return color * debugMask;
}

void main()
{
    XYZ_TO_sRGB = mat3(vec3(3.2406253814697265625, -0.968930721282958984375, 0.055710099637508392333984375), vec3(-1.53720796108245849609375, 1.87585604190826416015625, -0.20402109622955322265625), vec3(-0.4986285865306854248046875, 0.0415174998342990875244140625, 1.056995868682861328125));
    XYZ_TO_BT2020 = mat3(vec3(1.7166500091552734375, -0.66667997837066650390625, 0.01764000020921230316162109375), vec3(-0.355670988559722900390625, 1.61648094654083251953125, -0.0427710004150867462158203125), vec3(-0.253365993499755859375, 0.01576899923384189605712890625, 0.94210302829742431640625));
    XYZ_TO_AdobeRGB = mat3(vec3(2.0415899753570556640625, -0.969240009784698486328125, 0.01343999989330768585205078125), vec3(-0.565010011196136474609375, 1.87597000598907470703125, -0.11835999786853790283203125), vec3(-0.3447299897670745849609375, 0.041560001671314239501953125, 1.01516997814178466796875));
    XYZ_TO_DCIP3 = mat3(vec3(2.49349689483642578125, -0.8294889926910400390625, 0.0358459986746311187744140625), vec3(-0.931384027004241943359375, 1.76266396045684814453125, -0.076172001659870147705078125), vec3(-0.4027110040187835693359375, 0.02362499944865703582763671875, 0.95688498020172119140625));
    XYZ_TO_NTSC = mat3(vec3(1.90999996662139892578125, -0.98500001430511474609375, 0.0579999983310699462890625), vec3(-0.532000005245208740234375, 2.0, -0.1180000007152557373046875), vec3(-0.28799998760223388671875, 0.0280000008642673492431640625, 0.897000014781951904296875));
    XYZ_TO_NTSC_J = mat3(vec3(3.3770000934600830078125, -1.1342999935150146484375, 0.0601000003516674041748046875), vec3(-1.46089994907379150390625, 1.9974000453948974609375, -0.1787000000476837158203125), vec3(-0.53659999370574951171875, 0.05933000147342681884765625, 0.79379999637603759765625));
    XYZ_TO_EBU = mat3(vec3(3.0634000301361083984375, -0.96920001506805419921875, 0.067900002002716064453125), vec3(-1.3933999538421630859375, 1.87600004673004150390625, -0.228799998760223388671875), vec3(-0.4758000075817108154296875, 0.0416000001132488250732421875, 1.06910002231597900390625));
    XYZ_TO_SMPTE_C = mat3(vec3(3.506000041961669921875, -1.0690000057220458984375, 0.05629999935626983642578125), vec3(-1.739799976348876953125, 1.97780001163482666015625, -0.1969999969005584716796875), vec3(-0.544099986553192138671875, 0.0351000018417835235595703125, 1.049900054931640625));
    sRGB_TO_XYZ = mat3(vec3(0.4124000072479248046875, 0.2125999927520751953125, 0.01930000074207782745361328125), vec3(0.3576000034809112548828125, 0.715200006961822509765625, 0.119199998676776885986328125), vec3(0.1805000007152557373046875, 0.072200000286102294921875, 0.950500011444091796875));
    DCIP3_TO_XYZ = mat3(vec3(0.4866000115871429443359375, 0.2290000021457672119140625, 0.0), vec3(0.2657000124454498291015625, 0.691699981689453125, 0.0450999997556209564208984375), vec3(0.19820000231266021728515625, 0.07930000126361846923828125, 1.043900012969970703125));
    NTSC_TO_XYZ = mat3(vec3(0.60699999332427978515625, 0.2989999949932098388671875, 0.0), vec3(0.17299999296665191650390625, 0.586000025272369384765625, 0.06599999964237213134765625), vec3(0.20000000298023223876953125, 0.115000002086162567138671875, 1.11699998378753662109375));
    NTSC_J_TO_XYZ = mat3(vec3(0.39649999141693115234375, 0.22460000216960906982421875, 0.0205000005662441253662109375), vec3(0.3118999898433685302734375, 0.6740000247955322265625, 0.12809999287128448486328125), vec3(0.24469999969005584716796875, 0.10140000283718109130859375, 1.26400005817413330078125));
    EBU_TO_XYZ = mat3(vec3(0.430599987506866455078125, 0.22200000286102294921875, 0.02019999921321868896484375), vec3(0.3411000072956085205078125, 0.706600010395050048828125, 0.12919999659061431884765625), vec3(0.178499996662139892578125, 0.07140000164508819580078125, 0.939300000667572021484375));
    SMPTE_C_TO_XYZ = mat3(vec3(0.3935000002384185791015625, 0.21240000426769256591796875, 0.0186999998986721038818359375), vec3(0.365299999713897705078125, 0.70109999179840087890625, 0.1119000017642974853515625), vec3(0.19120000302791595458984375, 0.086599998176097869873046875, 0.9584000110626220703125));
    BT2020_TO_XYZ = mat3(vec3(0.637000024318695068359375, 0.2626999914646148681640625, 0.0), vec3(0.1446000039577484130859375, 0.677999973297119140625, 0.02810000069439411163330078125), vec3(0.16889999806880950927734375, 0.0593000017106533050537109375, 1.06099998950958251953125));
    XYZ_TO_LMS = mat3(vec3(0.89509999752044677734375, -0.750199973583221435546875, 0.0388999991118907928466796875), vec3(0.2664000093936920166015625, 1.71350002288818359375, -0.06849999725818634033203125), vec3(-0.16140000522136688232421875, 0.0366999991238117218017578125, 1.02960002422332763671875));
    LMS_TO_XYZ = mat3(vec3(0.986992895603179931640625, 0.4323053061962127685546875, -0.00852870009839534759521484375), vec3(-0.14705429971218109130859375, 0.518360316753387451171875, 0.0400427989661693572998046875), vec3(0.15996269881725311279296875, 0.049291200935840606689453125, 0.968486726284027099609375));
    RGB_TO_YIQ = mat3(vec3(0.2989999949932098388671875, 0.595899999141693115234375, 0.21150000393390655517578125), vec3(0.58700001239776611328125, -0.2745999991893768310546875, -0.522700011730194091796875), vec3(0.114000000059604644775390625, -0.3212999999523162841796875, 0.3111999928951263427734375));
    YIQ_TO_RGB = mat3(vec3(1.0), vec3(0.95599997043609619140625, -0.272000014781951904296875, -1.10599994659423828125), vec3(0.620999991893768310546875, -0.647000014781951904296875, 1.70299994945526123046875));
    RGB_TO_YPbPr = mat3(vec3(0.2989999949932098388671875, -0.16873599588871002197265625, 0.5), vec3(0.58700001239776611328125, -0.3312639892101287841796875, -0.418687999248504638671875), vec3(0.114000000059604644775390625, 0.5, -0.081312000751495361328125));
    YPbPr_TO_RGB = mat3(vec3(1.0), vec3(0.0, -0.3441359996795654296875, 1.77199995517730712890625), vec3(1.401999950408935546875, -0.71413600444793701171875, 0.0));
    RGB_TO_YCbCr = mat3(vec3(0.2125999927520751953125, -0.114600002765655517578125, 0.5), vec3(0.715200006961822509765625, -0.385399997234344482421875, -0.4541999995708465576171875), vec3(0.072200000286102294921875, 0.5, -0.0458000004291534423828125));
    YCbCr_TO_RGB = mat3(vec3(1.0), vec3(0.0, -0.1872999966144561767578125, 1.85559999942779541015625), vec3(1.574800014495849609375, -0.468100011348724365234375, 0.0));
    ParkerCCorrection = mat3(vec3(1.29030001163482666015625, -0.0035999999381601810455322265625, 0.03170000016689300537109375), vec3(-0.2703000009059906005859375, 0.951499998569488525390625, 0.19799999892711639404296875), vec3(-0.01989999972283840179443359375, 0.0520999990403652191162109375, 1.1663000583648681640625));
    Parker9300Correction = mat3(vec3(1.54680001735687255859375, -0.0186999998986721038818359375, 0.009499999694526195526123046875), vec3(-0.1976999938488006591796875, 0.89600002765655517578125, 0.223100006580352783203125), vec3(-0.34909999370574951171875, 0.122599996626377105712890625, 1.21350002288818359375));
    highp vec4 src = texture(Source, vTexCoord);
    highp vec3 YrYgYb = src.xyz;
    highp float param = src.w;
    highp float param_1;
    highp float param_2;
    unpack_gain_pair(param, param_1, param_2);
    highp float avg_gain = param_1;
    highp float peak_gain = param_2;
    highp float safe_gain = max(avg_gain, 1.1920928955078125e-07);
    highp float high_peak;
    if (false)
    {
        highp vec2 param_3 = vTexCoord;
        highp float param_4 = safe_gain;
        highp float param_5 = peak_gain;
        Colorimetry param_6 = Colorimetry(colorimetry_red_xy, colorimetry_green_xy, colorimetry_blue_xy, colorimetry_white_xy);
        highp float param_7;
        highp vec3 _1241 = render_debug_card(param_3, param_4, param_5, param_6, param_7);
        high_peak = param_7;
        YrYgYb = _1241;
    }
    else
    {
        highp float source_peak = max((white_level * 100.0) * peak_gain, 1.1920928955078125e-07);
        if (true)
        {
            YrYgYb /= vec3(safe_gain);
            source_peak /= safe_gain;
        }
        highp float low_peak = 100.0;
        high_peak = max(source_peak, 100.0) / low_peak;
        YrYgYb /= vec3(low_peak);
    }
    if (config.TONEMAP_TYPE < 0.5)
    {
    }
    else
    {
        if (config.TONEMAP_TYPE < 1.5)
        {
            highp float Y_in = (YrYgYb.x + YrYgYb.y) + YrYgYb.z;
            highp float Y_out = Y_in / (1.0 + Y_in);
            YrYgYb *= (Y_out / max(Y_in, 1.1920928955078125e-07));
        }
        else
        {
            if (config.TONEMAP_TYPE < 2.5)
            {
                highp float Y_in_1 = (YrYgYb.x + YrYgYb.y) + YrYgYb.z;
                highp float Y_out_1 = (Y_in_1 * (1.0 + (Y_in_1 / (high_peak * high_peak)))) / (1.0 + Y_in_1);
                YrYgYb *= (Y_out_1 / max(Y_in_1, 1.1920928955078125e-07));
            }
            else
            {
                if (config.TONEMAP_TYPE < 3.5)
                {
                    highp float exposure_bias = 2.0;
                    highp float Y_in_2 = (YrYgYb.x + YrYgYb.y) + YrYgYb.z;
                    highp float param_8 = Y_in_2;
                    highp float param_9 = exposure_bias;
                    highp float Y_out_2 = uncharted2_tonemap(param_8, param_9);
                    YrYgYb *= (Y_out_2 / max(Y_in_2, 1.1920928955078125e-07));
                }
                else
                {
                    highp float Y_in_3 = (YrYgYb.x + YrYgYb.y) + YrYgYb.z;
                    highp float Y_out_3 = (Y_in_3 * ((2.5099999904632568359375 * Y_in_3) + 0.02999999932944774627685546875)) / ((Y_in_3 * ((2.4300000667572021484375 * Y_in_3) + 0.589999973773956298828125)) + 0.14000000059604644775390625);
                    YrYgYb *= (Y_out_3 / max(Y_in_3, 1.1920928955078125e-07));
                }
            }
        }
    }
    YrYgYb = clamp(YrYgYb, vec3(0.0), vec3(1.0));
    highp vec3 XYZ = YrYgYb_to_XYZ(YrYgYb, Colorimetry(colorimetry_red_xy, colorimetry_green_xy, colorimetry_blue_xy, colorimetry_white_xy));
    highp vec3 XYZ_baseline = XYZ;
    bool _1419 = (config.CHROMATIC_ADAPTATION > 0.5) && true;
    bool _1439;
    if (_1419)
    {
        bool _1425 = config.COLORIMETRY_PRESET < 0.5;
        bool _1438;
        if (!_1425)
        {
            bool _1431 = config.COLORIMETRY_PRESET >= 1.5;
            bool _1437;
            if (_1431)
            {
                _1437 = config.COLORIMETRY_PRESET < 2.5;
            }
            else
            {
                _1437 = _1431;
            }
            _1438 = _1437;
        }
        else
        {
            _1438 = _1425;
        }
        _1439 = _1438;
    }
    else
    {
        _1439 = _1419;
    }
    if (_1439)
    {
        if (config.CHROMATIC_ADAPTATION < 2.5)
        {
            XYZ = cat_transform * XYZ;
        }
        else
        {
            highp vec3 param_10 = XYZ;
            XYZ = bradford_fast(param_10, BradfordParams(bradford_params_wref_RGB, bradford_params_rg_scale, bradford_params_b_out, bradford_params_p));
        }
    }
    highp mat3 toRGB = XYZ_TO_sRGB;
    if (false)
    {
        FragColor = vec4(toRGB * XYZ, 1.0);
        return;
    }
    bool _1476 = config.GAMUT_COMPRESSION < 1.5;
    bool _1483;
    if (!_1476)
    {
        _1483 = config.COLORIMETRY_PRESET >= 3.5;
    }
    else
    {
        _1483 = _1476;
    }
    if (_1483)
    {
    }
    else
    {
        if (config.GAMUT_COMPRESSION < 2.5)
        {
            highp vec3 param_11 = XYZ;
            highp vec3 Luv = XYZ_to_CIE_LUV(param_11);
            Luv.x *= luv_scale.x;
            highp vec3 _1505 = Luv;
            highp vec2 _1507 = _1505.yz * luv_scale.y;
            Luv.y = _1507.x;
            Luv.z = _1507.y;
            highp vec3 param_12 = Luv;
            XYZ = CIE_LUV_to_XYZ(param_12);
        }
        else
        {
            highp vec3 param_13 = XYZ;
            highp vec3 Ipt = XYZ_to_IPT(param_13);
            Ipt.x *= ipt_scale.x;
            highp vec3 _1529 = Ipt;
            highp vec2 _1531 = _1529.yz * ipt_scale.y;
            Ipt.y = _1531.x;
            Ipt.z = _1531.y;
            highp vec3 param_14 = Ipt;
            XYZ = IPT_to_XYZ(param_14);
        }
    }
    highp vec3 RGB = toRGB * XYZ;
    if (false)
    {
        highp vec3 RGB_baseline = toRGB * XYZ_baseline;
        highp vec3 delta = abs(RGB - RGB_baseline);
        FragColor = vec4(max(delta, vec3(0.0)), 1.0);
        return;
    }
    bool _1564 = config.GAMUT_COMPRESSION < 0.5;
    bool _1571;
    if (!_1564)
    {
        _1571 = config.COLORIMETRY_PRESET >= 3.5;
    }
    else
    {
        _1571 = _1564;
    }
    if (_1571)
    {
    }
    else
    {
        if (config.GAMUT_COMPRESSION < 1.5)
        {
            RGB = reduce_luminance(RGB);
        }
    }
    if (false)
    {
        highp vec3 param_15 = RGB;
        highp float param_16 = 0.0;
        highp float param_17 = 1.0;
        highp vec2 param_18 = vTexCoord;
        highp vec2 param_19 = config.OutputSize.xy;
        uint param_20 = config.FrameCount;
        highp float param_21 = 2.0;
        RGB = zebra(param_15, param_16, param_17, param_18, param_19, param_20, param_21);
    }
    highp vec3 color = RGB;
    color = max(color, vec3(0.0));
    FragColor = vec4(color, 1.0);
}

