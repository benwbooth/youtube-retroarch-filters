#version 300 es

struct BradfordParams
{
    vec3 wref_RGB;
    vec2 rg_scale;
    float b_out;
    float p;
};

struct Colorimetry
{
    vec2 red_xy;
    vec2 green_xy;
    vec2 blue_xy;
    vec2 white_xy;
};

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OutputSize;
    uint FrameCount;
    float R_X;
    float R_Y;
    float G_X;
    float G_Y;
    float B_X;
    float B_Y;
    float W_X;
    float W_Y;
    float CHROMATIC_ADAPTATION;
    float ADAPTATION_LEVEL;
    float GAMUT_COMPRESSION;
    float COLORIMETRY_PRESET;
    float TONEMAP_TYPE;
    float USER_PICTURE;
    float USER_BRIGHTNESS;
};

uniform Push config;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float white_level;
out vec2 colorimetry_red_xy;
out vec2 colorimetry_green_xy;
out vec2 colorimetry_blue_xy;
out vec2 colorimetry_white_xy;
out float max_luma_weight;
out mat3 cat_transform;
out vec3 bradford_params_wref_RGB;
out vec2 bradford_params_rg_scale;
out float bradford_params_b_out;
out float bradford_params_p;
out vec2 luv_scale;
out vec2 ipt_scale;
out vec3 ref_XYZ;
mat3 XYZ_TO_sRGB;
mat3 XYZ_TO_BT2020;
mat3 XYZ_TO_AdobeRGB;
mat3 XYZ_TO_DCIP3;
mat3 XYZ_TO_NTSC;
mat3 XYZ_TO_NTSC_J;
mat3 XYZ_TO_EBU;
mat3 XYZ_TO_SMPTE_C;
mat3 sRGB_TO_XYZ;
mat3 DCIP3_TO_XYZ;
mat3 NTSC_TO_XYZ;
mat3 NTSC_J_TO_XYZ;
mat3 EBU_TO_XYZ;
mat3 SMPTE_C_TO_XYZ;
mat3 BT2020_TO_XYZ;
mat3 XYZ_TO_LMS;
mat3 LMS_TO_XYZ;
mat3 RGB_TO_YIQ;
mat3 YIQ_TO_RGB;
mat3 RGB_TO_YPbPr;
mat3 YPbPr_TO_RGB;
mat3 RGB_TO_YCbCr;
mat3 YCbCr_TO_RGB;
mat3 ParkerCCorrection;
mat3 Parker9300Correction;

vec3 xyY_to_XYZ(vec3 xyY)
{
    float x = xyY.x;
    float y = xyY.y;
    float Y = xyY.z;
    float z = (1.0 - x) - y;
    return vec3((Y * x) / y, Y, (Y * z) / y);
}

mat3 get_RGB_to_XYZ(vec3 red_XYZ, vec3 green_XYZ, vec3 blue_XYZ, vec3 white_XYZ)
{
    mat3 primary_XYZ = mat3(vec3(red_XYZ), vec3(green_XYZ), vec3(blue_XYZ));
    vec3 S = inverse(primary_XYZ) * white_XYZ;
    mat3 RGB_to_XYZ = mat3(vec3(red_XYZ * S.x), vec3(green_XYZ * S.y), vec3(blue_XYZ * S.z));
    return RGB_to_XYZ;
}

mat3 bradford_linear(vec3 wref_XYZ, vec3 wout_XYZ)
{
    vec3 wref_RGB = XYZ_TO_LMS * wref_XYZ;
    vec3 wout_RGB = XYZ_TO_LMS * wout_XYZ;
    mat3 M_adt = mat3(vec3(wout_RGB.x / wref_RGB.x, 0.0, 0.0), vec3(0.0, wout_RGB.y / wref_RGB.y, 0.0), vec3(0.0, 0.0, wout_RGB.z / wref_RGB.z));
    return (LMS_TO_XYZ * M_adt) * XYZ_TO_LMS;
}

mat3 zhai2018_cat16(vec3 ref_XYZ_1, vec3 tgt_XYZ, float d)
{
    vec3 src_cone = mat3(vec3(0.4012880027294158935546875, -0.2502680122852325439453125, -0.00207899999804794788360595703125), vec3(0.650173008441925048828125, 1.20441401004791259765625, 0.04895199835300445556640625), vec3(-0.0514609999954700469970703125, 0.0458539985120296478271484375, 0.95312702655792236328125)) * ref_XYZ_1;
    vec3 tgt_cone = mat3(vec3(0.4012880027294158935546875, -0.2502680122852325439453125, -0.00207899999804794788360595703125), vec3(0.650173008441925048828125, 1.20441401004791259765625, 0.04895199835300445556640625), vec3(-0.0514609999954700469970703125, 0.0458539985120296478271484375, 0.95312702655792236328125)) * tgt_XYZ;
    mat3 D = mat3(vec3((((d * tgt_cone.x) / src_cone.x) + 1.0) - d, 0.0, 0.0), vec3(0.0, (((d * tgt_cone.y) / src_cone.y) + 1.0) - d, 0.0), vec3(0.0, 0.0, (((d * tgt_cone.z) / src_cone.z) + 1.0) - d));
    return (mat3(vec3(1.86206781864166259765625, 0.3875260055065155029296875, -0.015840999782085418701171875), vec3(-1.0112545490264892578125, 0.621447026729583740234375, -0.0341229997575283050537109375), vec3(0.14918680489063262939453125, -0.008973999880254268646240234375, 1.04996395111083984375)) * D) * mat3(vec3(0.4012880027294158935546875, -0.2502680122852325439453125, -0.00207899999804794788360595703125), vec3(0.650173008441925048828125, 1.20441401004791259765625, 0.04895199835300445556640625), vec3(-0.0514609999954700469970703125, 0.0458539985120296478271484375, 0.95312702655792236328125));
}

vec3 bradford_fast(vec3 color_XYZ, BradfordParams params)
{
    vec3 color_RGB = mat3(vec3(0.89509999752044677734375, -0.750199973583221435546875, 0.0388999991118907928466796875), vec3(0.2664000093936920166015625, 1.71350002288818359375, -0.06849999725818634033203125), vec3(-0.16140000522136688232421875, 0.0366999991238117218017578125, 1.02960002422332763671875)) * color_XYZ;
    vec2 adapted_RG = params.rg_scale * color_RGB.xy;
    float adapted_B = params.b_out * pow(color_RGB.z / params.wref_RGB.z, params.p);
    return mat3(vec3(0.986992895603179931640625, 0.4323053061962127685546875, -0.00852870009839534759521484375), vec3(-0.14705429971218109130859375, 0.518360316753387451171875, 0.0400427989661693572998046875), vec3(0.15996269881725311279296875, 0.049291200935840606689453125, 0.968486726284027099609375)) * vec3(adapted_RG, adapted_B);
}

vec3 XYZ_to_CIE_LUV(vec3 XYZ)
{
    float Y = XYZ.y / 1.0;
    float _443;
    if (Y > 0.00885600037872791290283203125)
    {
        _443 = (116.0 * pow(Y, 0.3333333432674407958984375)) - 16.0;
    }
    else
    {
        _443 = 903.29998779296875 * Y;
    }
    float L = _443;
    float denom = (XYZ.x + (15.0 * XYZ.y)) + (3.0 * XYZ.z);
    float _474;
    if (denom > 0.0)
    {
        _474 = (4.0 * XYZ.x) / denom;
    }
    else
    {
        _474 = 0.0;
    }
    float u = _474;
    float _488;
    if (denom > 0.0)
    {
        _488 = (9.0 * XYZ.y) / denom;
    }
    else
    {
        _488 = 0.0;
    }
    float v = _488;
    float U = (13.0 * L) * (u - 0.1978398263454437255859375);
    float V = (13.0 * L) * (v - 0.4683363139629364013671875);
    return vec3(L, U, V);
}

vec3 CIE_LUV_to_XYZ(vec3 LUV)
{
    float L = LUV.x;
    float U = LUV.y;
    float V = LUV.z;
    float u = 0.1978398263454437255859375 + (U / (13.0 * L));
    float v = 0.4683363139629364013671875 + (V / (13.0 * L));
    float _545;
    if (L > 8.0)
    {
        _545 = pow((L + 16.0) / 116.0, 3.0);
    }
    else
    {
        _545 = L / 903.29998779296875;
    }
    float Y = _545;
    float X = ((Y * 9.0) * u) / (4.0 * v);
    float Z = (Y * ((12.0 - (3.0 * u)) - (20.0 * v))) / (4.0 * v);
    return vec3(X, Y, Z);
}

float scale_luminance_cieluv(vec3 color, vec3 luv, mat3 toRGB)
{
    if (any(greaterThan(color, vec3(1.0))))
    {
        float minScale = 0.0;
        float maxScale = 1.0;
        float scale = 1.0;
        for (int i = 0; i < 9; i++)
        {
            float testL = luv.x * scale;
            vec3 param = vec3(testL, luv.y, luv.z);
            vec3 testRGB = toRGB * CIE_LUV_to_XYZ(param);
            if (all(lessThanEqual(testRGB, vec3(1.0))))
            {
                minScale = scale;
            }
            else
            {
                maxScale = scale;
            }
            scale = 0.5 * (minScale + maxScale);
            if ((maxScale - minScale) < 0.0039215688593685626983642578125)
            {
                break;
            }
        }
        return minScale;
    }
    return 1.0;
}

float scale_chroma_cieluv(vec3 color, vec3 luv, mat3 toRGB)
{
    if (any(lessThan(color, vec3(0.0))))
    {
        float minScale = 0.0;
        float maxScale = 1.0;
        float scale = 1.0;
        for (int i = 0; i < 9; i++)
        {
            vec3 testLuv = vec3(luv.x, luv.y * scale, luv.z * scale);
            vec3 param = testLuv;
            vec3 testRGB = toRGB * CIE_LUV_to_XYZ(param);
            if (all(greaterThanEqual(testRGB, vec3(0.0))))
            {
                minScale = scale;
            }
            else
            {
                maxScale = scale;
            }
            scale = 0.5 * (minScale + maxScale);
            if ((maxScale - minScale) < 0.0039215688593685626983642578125)
            {
                break;
            }
        }
        return minScale;
    }
    return 1.0;
}

vec3 ipt_signed_pow(vec3 v, float p)
{
    return sign(v) * pow(abs(v), vec3(p));
}

vec3 XYZ_to_IPT(vec3 XYZ)
{
    vec3 lms = mat3(vec3(0.40020000934600830078125, -0.22800000011920928955078125, 0.0), vec3(0.707499980926513671875, 1.14999997615814208984375, 0.0), vec3(-0.080700002610683441162109375, 0.061200000345706939697265625, 0.918399989604949951171875)) * XYZ;
    vec3 param = lms;
    float param_1 = 0.430000007152557373046875;
    vec3 lms_p = ipt_signed_pow(param, param_1);
    return mat3(vec3(0.4000000059604644775390625, 4.4549999237060546875, 0.805599987506866455078125), vec3(0.4000000059604644775390625, -4.8509998321533203125, 0.3571999967098236083984375), vec3(0.20000000298023223876953125, 0.3959999978542327880859375, -1.16279995441436767578125)) * lms_p;
}

vec3 IPT_to_XYZ(vec3 IPT)
{
    vec3 lms_p = mat3(vec3(1.0), vec3(0.0975688993930816650390625, -0.113880001008510589599609375, 0.0326150991022586822509765625), vec3(0.205226004123687744140625, 0.1332170069217681884765625, -0.67689001560211181640625)) * IPT;
    vec3 param = lms_p;
    float param_1 = 2.3255813121795654296875;
    vec3 lms = ipt_signed_pow(param, param_1);
    return mat3(vec3(1.85020005702972412109375, 0.366800010204315185546875, 0.0), vec3(-1.1382999420166015625, 0.643899977207183837890625, 0.0), vec3(0.23839999735355377197265625, -0.01070000045001506805419921875, 1.08889997005462646484375)) * lms;
}

float scale_luminance_ipt(vec3 color, vec3 ipt, mat3 toRGB)
{
    if (any(greaterThan(color, vec3(1.0))))
    {
        float minScale = 0.0;
        float maxScale = 1.0;
        float scale = 1.0;
        for (int i = 0; i < 9; i++)
        {
            float testI = ipt.x * scale;
            vec3 param = vec3(testI, ipt.y, ipt.z);
            vec3 testRGB = toRGB * IPT_to_XYZ(param);
            if (all(lessThanEqual(testRGB, vec3(1.0))))
            {
                minScale = scale;
            }
            else
            {
                maxScale = scale;
            }
            scale = 0.5 * (minScale + maxScale);
            if ((maxScale - minScale) < 0.0039215688593685626983642578125)
            {
                break;
            }
        }
        return minScale;
    }
    return 1.0;
}

float scale_chroma_ipt(vec3 color, vec3 ipt, mat3 toRGB)
{
    if (any(lessThan(color, vec3(0.0))))
    {
        float minScale = 0.0;
        float maxScale = 1.0;
        float scale = 1.0;
        for (int i = 0; i < 9; i++)
        {
            vec3 testIpt = vec3(ipt.x, ipt.yz * scale);
            vec3 param = testIpt;
            vec3 testRGB = toRGB * IPT_to_XYZ(param);
            if (all(greaterThanEqual(testRGB, vec3(0.0))))
            {
                minScale = scale;
            }
            else
            {
                maxScale = scale;
            }
            scale = 0.5 * (minScale + maxScale);
            if ((maxScale - minScale) < 0.0039215688593685626983642578125)
            {
                break;
            }
        }
        return minScale;
    }
    return 1.0;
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
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    float black_level = ((2.0 * config.USER_BRIGHTNESS) / 100.0) - 1.0;
    white_level = ((2.0 * config.USER_PICTURE) / 100.0) + black_level;
    vec3 ref_XYZ_1;
    mat3 RGB_to_XYZ_local;
    if (config.COLORIMETRY_PRESET < 0.5)
    {
        Colorimetry _1158 = Colorimetry(vec2(config.R_X, config.R_Y), vec2(config.G_X, config.G_Y), vec2(config.B_X, config.B_Y), vec2(config.W_X, config.W_Y));
        colorimetry_red_xy = _1158.red_xy;
        colorimetry_green_xy = _1158.green_xy;
        colorimetry_blue_xy = _1158.blue_xy;
        colorimetry_white_xy = _1158.white_xy;
        ref_XYZ_1 = xyY_to_XYZ(vec3(config.W_X, config.W_Y, 1.0));
        vec3 red_XYZ = xyY_to_XYZ(vec3(config.R_X, config.R_Y, 1.0));
        vec3 green_XYZ = xyY_to_XYZ(vec3(config.G_X, config.G_Y, 1.0));
        vec3 blue_XYZ = xyY_to_XYZ(vec3(config.B_X, config.B_Y, 1.0));
        RGB_to_XYZ_local = get_RGB_to_XYZ(red_XYZ, green_XYZ, blue_XYZ, ref_XYZ_1);
    }
    else
    {
        if (config.COLORIMETRY_PRESET < 1.5)
        {
            colorimetry_red_xy = Colorimetry(vec2(0.62999999523162841796875, 0.3400000035762786865234375), vec2(0.310000002384185791015625, 0.5950000286102294921875), vec2(0.1550000011920928955078125, 0.070000000298023223876953125), vec2(0.3127000033855438232421875, 0.328999996185302734375)).red_xy;
            colorimetry_green_xy = Colorimetry(vec2(0.62999999523162841796875, 0.3400000035762786865234375), vec2(0.310000002384185791015625, 0.5950000286102294921875), vec2(0.1550000011920928955078125, 0.070000000298023223876953125), vec2(0.3127000033855438232421875, 0.328999996185302734375)).green_xy;
            colorimetry_blue_xy = Colorimetry(vec2(0.62999999523162841796875, 0.3400000035762786865234375), vec2(0.310000002384185791015625, 0.5950000286102294921875), vec2(0.1550000011920928955078125, 0.070000000298023223876953125), vec2(0.3127000033855438232421875, 0.328999996185302734375)).blue_xy;
            colorimetry_white_xy = Colorimetry(vec2(0.62999999523162841796875, 0.3400000035762786865234375), vec2(0.310000002384185791015625, 0.5950000286102294921875), vec2(0.1550000011920928955078125, 0.070000000298023223876953125), vec2(0.3127000033855438232421875, 0.328999996185302734375)).white_xy;
            RGB_to_XYZ_local = SMPTE_C_TO_XYZ;
        }
        else
        {
            if (config.COLORIMETRY_PRESET < 2.5)
            {
                colorimetry_red_xy = Colorimetry(vec2(0.617999970912933349609375, 0.3499999940395355224609375), vec2(0.2800000011920928955078125, 0.605000019073486328125), vec2(0.15199999511241912841796875, 0.063000001013278961181640625), vec2(0.2831999957561492919921875, 0.297100007534027099609375)).red_xy;
                colorimetry_green_xy = Colorimetry(vec2(0.617999970912933349609375, 0.3499999940395355224609375), vec2(0.2800000011920928955078125, 0.605000019073486328125), vec2(0.15199999511241912841796875, 0.063000001013278961181640625), vec2(0.2831999957561492919921875, 0.297100007534027099609375)).green_xy;
                colorimetry_blue_xy = Colorimetry(vec2(0.617999970912933349609375, 0.3499999940395355224609375), vec2(0.2800000011920928955078125, 0.605000019073486328125), vec2(0.15199999511241912841796875, 0.063000001013278961181640625), vec2(0.2831999957561492919921875, 0.297100007534027099609375)).blue_xy;
                colorimetry_white_xy = Colorimetry(vec2(0.617999970912933349609375, 0.3499999940395355224609375), vec2(0.2800000011920928955078125, 0.605000019073486328125), vec2(0.15199999511241912841796875, 0.063000001013278961181640625), vec2(0.2831999957561492919921875, 0.297100007534027099609375)).white_xy;
                RGB_to_XYZ_local = NTSC_J_TO_XYZ;
            }
            else
            {
                if (config.COLORIMETRY_PRESET < 3.5)
                {
                    colorimetry_red_xy = Colorimetry(vec2(0.63999998569488525390625, 0.3300000131130218505859375), vec2(0.2899999916553497314453125, 0.60000002384185791015625), vec2(0.1500000059604644775390625, 0.0599999986588954925537109375), vec2(0.3127000033855438232421875, 0.328999996185302734375)).red_xy;
                    colorimetry_green_xy = Colorimetry(vec2(0.63999998569488525390625, 0.3300000131130218505859375), vec2(0.2899999916553497314453125, 0.60000002384185791015625), vec2(0.1500000059604644775390625, 0.0599999986588954925537109375), vec2(0.3127000033855438232421875, 0.328999996185302734375)).green_xy;
                    colorimetry_blue_xy = Colorimetry(vec2(0.63999998569488525390625, 0.3300000131130218505859375), vec2(0.2899999916553497314453125, 0.60000002384185791015625), vec2(0.1500000059604644775390625, 0.0599999986588954925537109375), vec2(0.3127000033855438232421875, 0.328999996185302734375)).blue_xy;
                    colorimetry_white_xy = Colorimetry(vec2(0.63999998569488525390625, 0.3300000131130218505859375), vec2(0.2899999916553497314453125, 0.60000002384185791015625), vec2(0.1500000059604644775390625, 0.0599999986588954925537109375), vec2(0.3127000033855438232421875, 0.328999996185302734375)).white_xy;
                    RGB_to_XYZ_local = EBU_TO_XYZ;
                }
                else
                {
                    colorimetry_red_xy = Colorimetry(vec2(0.63999998569488525390625, 0.3300000131130218505859375), vec2(0.300000011920928955078125, 0.60000002384185791015625), vec2(0.1500000059604644775390625, 0.0599999986588954925537109375), vec2(0.3127000033855438232421875, 0.328999996185302734375)).red_xy;
                    colorimetry_green_xy = Colorimetry(vec2(0.63999998569488525390625, 0.3300000131130218505859375), vec2(0.300000011920928955078125, 0.60000002384185791015625), vec2(0.1500000059604644775390625, 0.0599999986588954925537109375), vec2(0.3127000033855438232421875, 0.328999996185302734375)).green_xy;
                    colorimetry_blue_xy = Colorimetry(vec2(0.63999998569488525390625, 0.3300000131130218505859375), vec2(0.300000011920928955078125, 0.60000002384185791015625), vec2(0.1500000059604644775390625, 0.0599999986588954925537109375), vec2(0.3127000033855438232421875, 0.328999996185302734375)).blue_xy;
                    colorimetry_white_xy = Colorimetry(vec2(0.63999998569488525390625, 0.3300000131130218505859375), vec2(0.300000011920928955078125, 0.60000002384185791015625), vec2(0.1500000059604644775390625, 0.0599999986588954925537109375), vec2(0.3127000033855438232421875, 0.328999996185302734375)).white_xy;
                    RGB_to_XYZ_local = sRGB_TO_XYZ;
                }
            }
        }
    }
    ref_XYZ_1 = RGB_to_XYZ_local * vec3(1.0);
    vec3 luma_weights = vec3(RGB_to_XYZ_local[0].y, RGB_to_XYZ_local[1].y, RGB_to_XYZ_local[2].y);
    max_luma_weight = max(max(luma_weights.x, luma_weights.y), luma_weights.z);
    bool _1280 = config.CHROMATIC_ADAPTATION < 0.5;
    bool _1293;
    if (!_1280)
    {
        bool _1286 = config.COLORIMETRY_PRESET >= 0.5;
        bool _1292;
        if (_1286)
        {
            _1292 = config.COLORIMETRY_PRESET < 1.5;
        }
        else
        {
            _1292 = _1286;
        }
        _1293 = _1292;
    }
    else
    {
        _1293 = _1280;
    }
    bool _1300;
    if (!_1293)
    {
        _1300 = config.COLORIMETRY_PRESET >= 2.5;
    }
    else
    {
        _1300 = _1293;
    }
    if (_1300)
    {
        cat_transform = mat3(vec3(1.0, 0.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 0.0, 1.0));
    }
    else
    {
        if (config.CHROMATIC_ADAPTATION < 1.5)
        {
            vec3 param = ref_XYZ_1;
            vec3 param_1 = vec3(0.950469970703125, 1.0, 1.08882999420166015625);
            cat_transform = bradford_linear(param, param_1);
        }
        else
        {
            if (config.CHROMATIC_ADAPTATION < 2.5)
            {
                vec3 param_2 = ref_XYZ_1;
                vec3 param_3 = vec3(0.950469970703125, 1.0, 1.08882999420166015625);
                float param_4 = config.ADAPTATION_LEVEL;
                cat_transform = zhai2018_cat16(param_2, param_3, param_4);
            }
            else
            {
                cat_transform = mat3(vec3(1.0, 0.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 0.0, 1.0));
            }
        }
    }
    bool _1339 = config.CHROMATIC_ADAPTATION >= 2.5;
    bool _1358;
    if (_1339)
    {
        bool _1344 = config.COLORIMETRY_PRESET < 0.5;
        bool _1357;
        if (!_1344)
        {
            bool _1350 = config.COLORIMETRY_PRESET >= 1.5;
            bool _1356;
            if (_1350)
            {
                _1356 = config.COLORIMETRY_PRESET < 2.5;
            }
            else
            {
                _1356 = _1350;
            }
            _1357 = _1356;
        }
        else
        {
            _1357 = _1344;
        }
        _1358 = _1357;
    }
    else
    {
        _1358 = _1339;
    }
    if (_1358)
    {
        vec3 wref_RGB = mat3(vec3(0.89509999752044677734375, -0.750199973583221435546875, 0.0388999991118907928466796875), vec3(0.2664000093936920166015625, 1.71350002288818359375, -0.06849999725818634033203125), vec3(-0.16140000522136688232421875, 0.0366999991238117218017578125, 1.02960002422332763671875)) * ref_XYZ_1;
        vec3 wout_RGB = vec3(0.94142854213714599609375, 1.0404174327850341796875, 1.0895326137542724609375);
        bradford_params_wref_RGB = wref_RGB;
        bradford_params_rg_scale = wout_RGB.xy / wref_RGB.xy;
        bradford_params_b_out = wout_RGB.z;
        bradford_params_p = pow(wref_RGB.z / wout_RGB.z, 0.083400003612041473388671875);
    }
    luv_scale = vec2(0.0);
    ipt_scale = vec2(0.0);
    bool _1397 = config.GAMUT_COMPRESSION > 1.5;
    bool _1403;
    if (_1397)
    {
        _1403 = config.COLORIMETRY_PRESET < 3.5;
    }
    else
    {
        _1403 = _1397;
    }
    if (_1403)
    {
        vec3 white_XYZ = RGB_to_XYZ_local * vec3(1.0);
        vec3 red_XYZ_1 = RGB_to_XYZ_local * vec3(1.0, 0.0, 0.0);
        vec3 green_XYZ_1 = RGB_to_XYZ_local * vec3(0.0, 1.0, 0.0);
        vec3 blue_XYZ_1 = RGB_to_XYZ_local * vec3(0.0, 0.0, 1.0);
        bool _1420 = config.CHROMATIC_ADAPTATION < 2.5;
        bool _1426;
        if (_1420)
        {
            _1426 = config.CHROMATIC_ADAPTATION >= 0.5;
        }
        else
        {
            _1426 = _1420;
        }
        if (_1426)
        {
            white_XYZ = cat_transform * white_XYZ;
            red_XYZ_1 = cat_transform * red_XYZ_1;
            green_XYZ_1 = cat_transform * green_XYZ_1;
            blue_XYZ_1 = cat_transform * blue_XYZ_1;
        }
        else
        {
            if (config.CHROMATIC_ADAPTATION >= 2.5)
            {
                vec3 param_5 = white_XYZ;
                white_XYZ = bradford_fast(param_5, BradfordParams(bradford_params_wref_RGB, bradford_params_rg_scale, bradford_params_b_out, bradford_params_p));
                vec3 param_6 = red_XYZ_1;
                red_XYZ_1 = bradford_fast(param_6, BradfordParams(bradford_params_wref_RGB, bradford_params_rg_scale, bradford_params_b_out, bradford_params_p));
                vec3 param_7 = green_XYZ_1;
                green_XYZ_1 = bradford_fast(param_7, BradfordParams(bradford_params_wref_RGB, bradford_params_rg_scale, bradford_params_b_out, bradford_params_p));
                vec3 param_8 = blue_XYZ_1;
                blue_XYZ_1 = bradford_fast(param_8, BradfordParams(bradford_params_wref_RGB, bradford_params_rg_scale, bradford_params_b_out, bradford_params_p));
            }
        }
        vec3 white_out = XYZ_TO_sRGB * white_XYZ;
        vec3 red_out = XYZ_TO_sRGB * red_XYZ_1;
        vec3 green_out = XYZ_TO_sRGB * green_XYZ_1;
        vec3 blue_out = XYZ_TO_sRGB * blue_XYZ_1;
        if (config.GAMUT_COMPRESSION < 2.5)
        {
            vec3 param_9 = white_XYZ;
            vec3 white_luv = XYZ_to_CIE_LUV(param_9);
            vec3 param_10 = red_XYZ_1;
            vec3 red_luv = XYZ_to_CIE_LUV(param_10);
            vec3 param_11 = green_XYZ_1;
            vec3 green_luv = XYZ_to_CIE_LUV(param_11);
            vec3 param_12 = blue_XYZ_1;
            vec3 blue_luv = XYZ_to_CIE_LUV(param_12);
            vec3 param_13 = white_out;
            vec3 param_14 = white_luv;
            mat3 param_15 = XYZ_TO_sRGB;
            float y_scale = scale_luminance_cieluv(param_13, param_14, param_15);
            red_luv.x *= y_scale;
            green_luv.x *= y_scale;
            blue_luv.x *= y_scale;
            vec3 param_16 = red_out;
            vec3 param_17 = red_luv;
            mat3 param_18 = XYZ_TO_sRGB;
            float red_c_scale = scale_chroma_cieluv(param_16, param_17, param_18);
            vec3 param_19 = green_out;
            vec3 param_20 = green_luv;
            mat3 param_21 = XYZ_TO_sRGB;
            float green_c_scale = scale_chroma_cieluv(param_19, param_20, param_21);
            vec3 param_22 = blue_out;
            vec3 param_23 = blue_luv;
            mat3 param_24 = XYZ_TO_sRGB;
            float blue_c_scale = scale_chroma_cieluv(param_22, param_23, param_24);
            float c_scale = min(min(red_c_scale, green_c_scale), blue_c_scale);
            luv_scale = vec2(y_scale, c_scale);
        }
        else
        {
            vec3 param_25 = white_XYZ;
            vec3 white_ipt = XYZ_to_IPT(param_25);
            vec3 param_26 = red_XYZ_1;
            vec3 red_ipt = XYZ_to_IPT(param_26);
            vec3 param_27 = green_XYZ_1;
            vec3 green_ipt = XYZ_to_IPT(param_27);
            vec3 param_28 = blue_XYZ_1;
            vec3 blue_ipt = XYZ_to_IPT(param_28);
            vec3 param_29 = white_out;
            vec3 param_30 = white_ipt;
            mat3 param_31 = XYZ_TO_sRGB;
            float y_scale_1 = scale_luminance_ipt(param_29, param_30, param_31);
            red_ipt.x *= y_scale_1;
            green_ipt.x *= y_scale_1;
            blue_ipt.x *= y_scale_1;
            vec3 param_32 = red_out;
            vec3 param_33 = red_ipt;
            mat3 param_34 = XYZ_TO_sRGB;
            float red_c_scale_1 = scale_chroma_ipt(param_32, param_33, param_34);
            vec3 param_35 = green_out;
            vec3 param_36 = green_ipt;
            mat3 param_37 = XYZ_TO_sRGB;
            float green_c_scale_1 = scale_chroma_ipt(param_35, param_36, param_37);
            vec3 param_38 = blue_out;
            vec3 param_39 = blue_ipt;
            mat3 param_40 = XYZ_TO_sRGB;
            float blue_c_scale_1 = scale_chroma_ipt(param_38, param_39, param_40);
            float c_scale_1 = min(min(red_c_scale_1, green_c_scale_1), blue_c_scale_1);
            ipt_scale = vec2(y_scale_1, c_scale_1);
        }
    }
}

