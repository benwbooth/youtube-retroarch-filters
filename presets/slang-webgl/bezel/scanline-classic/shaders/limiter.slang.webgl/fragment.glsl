#version 300 es
precision highp float;
precision highp int;

struct TimebaseConfig
{
    highp float field;
    highp float field_phase;
    highp float h_freq_hz;
    highp float sc_freq_hz;
    highp float pixel_time;
    highp float pixel_time_px;
    highp float h_pixels;
    highp float v_lines_per_field;
    highp float v_lines_per_frame;
    highp float is_interlaced;
};

struct UBO
{
    highp mat4 MVP;
    highp float R_X;
    highp float R_Y;
    highp float G_X;
    highp float G_Y;
    highp float B_X;
    highp float B_Y;
    highp float W_X;
    highp float COLORIMETRY_PRESET;
    highp float H_BLANK_FUZZ;
    highp float H_FREQ;
};

uniform UBO global;

struct Push
{
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    highp vec4 FrameHSize;
    uint FrameCount;
    highp float OriginalFPS;
    highp float V_FREQ_MODE;
    highp float V_FREQ;
    highp float SHORTEN_ODD_FIELD_TIME;
    highp float SC_FREQ_MODE;
    highp float SC_FREQ;
    highp float PIXEL_CLOCK_MODE;
    highp float PIXEL_CLOCK;
    highp float H_FREQ_MODE;
    highp float USER_GAMMA;
    highp float USER_SHARPNESS;
    highp float W_Y;
    highp float NTSC_CONVERSION;
    highp float NTSC_CONVERSION_WEIGHT;
    highp float LIMITER_COMPRESSION_POINT;
    highp float LIMITER_MAX_OUTPUT;
    highp float LIMITER_TYPE;
};

uniform Push config;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec4 sharpness_filters;
in highp float tb_field;
in highp float tb_field_phase;
in highp float tb_h_freq_hz;
in highp float tb_sc_freq_hz;
in highp float tb_pixel_time;
in highp float tb_pixel_time_px;
in highp float tb_h_pixels;
in highp float tb_v_lines_per_field;
in highp float tb_v_lines_per_frame;
in highp float tb_is_interlaced;
in highp mat3 CorrectionMatrix;
layout(location = 0) out highp vec4 FragColor;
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

highp float sq(highp float x)
{
    return x * x;
}

highp float gaussian(highp float x, highp float sigma)
{
    if (sigma <= 0.0)
    {
        return float((x >= (-0.5)) && (x < 0.5));
    }
    highp float s = max(sigma, 1.1920928955078125e-07);
    return exp((-sq(x)) / (2.0 * sq(s)));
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
    highp vec3 color = texture(Source, vTexCoord).xyz;
    highp float sharpness = config.USER_SHARPNESS / 100.0;
    if (sharpness > 0.0)
    {
        highp float emphasis_center_hz = sharpness_filters.x;
        highp float emphasis_sigma = sharpness_filters.y;
        highp float emphasis2_center_hz = sharpness_filters.z;
        highp float emphasis2_sigma = sharpness_filters.w;
        highp vec2 UV = vTexCoord * config.OutputSize.xy;
        highp float line = floor(UV.y);
        highp float baseIndex = floor(UV.x);
        highp float baseCenter = baseIndex + 0.5;
        highp float Ax = UV.x - baseCenter;
        highp vec2 TexCenter = vec2(baseCenter * config.OutputSize.z, (floor(UV.y) + 0.5) * config.OutputSize.w);
        highp vec2 dx = vec2(config.OutputSize.z, 0.0);
        highp float t0 = (line / tb_h_freq_hz) + (baseCenter * tb_pixel_time_px);
        highp float emphasis_phase0 = (6.283185482025146484375 * emphasis_center_hz) * t0;
        highp float emphasis2_phase0 = (6.283185482025146484375 * emphasis2_center_hz) * t0;
        highp float param = Ax;
        highp float param_1 = emphasis_sigma;
        highp float w_emphasis0 = gaussian(param, param_1);
        highp float param_2 = Ax;
        highp float param_3 = emphasis2_sigma;
        highp float w_emphasis2_0 = gaussian(param_2, param_3);
        highp vec3 c0 = texture(Source, TexCenter).xyz;
        highp vec3 band_color = (c0 * w_emphasis0) * cos(emphasis_phase0);
        highp vec3 band2_color = (c0 * w_emphasis2_0) * cos(emphasis2_phase0);
        highp float wsum = w_emphasis0;
        highp float wsum2 = w_emphasis2_0;
        for (int n = 1; n <= 10; n++)
        {
            highp float nf = float(n);
            highp float param_4 = nf - Ax;
            highp float param_5 = emphasis_sigma;
            highp float w_emphasis_r = gaussian(param_4, param_5);
            highp float param_6 = nf + Ax;
            highp float param_7 = emphasis_sigma;
            highp float w_emphasis_l = gaussian(param_6, param_7);
            highp float param_8 = nf - Ax;
            highp float param_9 = emphasis2_sigma;
            highp float w_emphasis2_r = gaussian(param_8, param_9);
            highp float param_10 = nf + Ax;
            highp float param_11 = emphasis2_sigma;
            highp float w_emphasis2_l = gaussian(param_10, param_11);
            if ((((w_emphasis_r < 0.0039215688593685626983642578125) && (w_emphasis_l < 0.0039215688593685626983642578125)) && (w_emphasis2_r < 0.0039215688593685626983642578125)) && (w_emphasis2_l < 0.0039215688593685626983642578125))
            {
                break;
            }
            highp float offsetR = baseCenter + nf;
            highp float tR = (line / tb_h_freq_hz) + (offsetR * tb_pixel_time_px);
            highp vec3 cR = texture(Source, TexCenter + (dx * nf)).xyz;
            highp float emphasis_phaseR = (6.283185482025146484375 * emphasis_center_hz) * tR;
            highp float emphasis2_phaseR = (6.283185482025146484375 * emphasis2_center_hz) * tR;
            highp float offsetL = baseCenter - nf;
            highp float tL = (line / tb_h_freq_hz) + (offsetL * tb_pixel_time_px);
            highp vec3 cL = texture(Source, TexCenter - (dx * nf)).xyz;
            highp float emphasis_phaseL = (6.283185482025146484375 * emphasis_center_hz) * tL;
            highp float emphasis2_phaseL = (6.283185482025146484375 * emphasis2_center_hz) * tL;
            band_color += (((cR * w_emphasis_r) * cos(emphasis_phaseR)) + ((cL * w_emphasis_l) * cos(emphasis_phaseL)));
            band2_color += (((cR * w_emphasis2_r) * cos(emphasis2_phaseR)) + ((cL * w_emphasis2_l) * cos(emphasis2_phaseL)));
            wsum += (w_emphasis_r + w_emphasis_l);
            wsum2 += (w_emphasis2_r + w_emphasis2_l);
        }
        band_color /= vec3(max(wsum, 0.0039215688593685626983642578125));
        band2_color /= vec3(max(wsum2, 0.0039215688593685626983642578125));
        highp float demod_mod = 2.0 * cos(emphasis_phase0);
        highp vec3 emphasis_component = band_color * demod_mod;
        highp float demod_mod2 = 2.0 * cos(emphasis2_phase0);
        highp vec3 emphasis2_component = band2_color * demod_mod2;
        highp float primary_gain = sharpness * (1.0 + ((0.60000002384185791015625 * sharpness) * sharpness));
        highp float harm2_gain = mix(0.300000011920928955078125, 0.550000011920928955078125, sharpness * sharpness);
        highp float energy = dot(emphasis_component, emphasis_component);
        highp float energy_limit = 1.0 / (1.0 + ((energy * 12.0) * primary_gain));
        color += (emphasis_component * (primary_gain * energy_limit));
        color += (emphasis2_component * ((primary_gain * harm2_gain) * energy_limit));
    }
    color = max(color, vec3(0.0));
    if (config.NTSC_CONVERSION > 0.5)
    {
        color = CorrectionMatrix * color;
    }
    highp float compression = config.LIMITER_COMPRESSION_POINT * 0.00999999977648258209228515625;
    if (config.LIMITER_TYPE > 0.5)
    {
        color = clamp(color, vec3(0.0), vec3(compression));
        FragColor = vec4(color, 1.0);
        return;
    }
    highp float peak = config.LIMITER_MAX_OUTPUT * 0.00999999977648258209228515625;
    highp float distortion = peak - compression;
    if (any(greaterThan(color, vec3(compression))))
    {
        highp vec3 softColor = (tanh((color - vec3(compression)) / vec3(distortion)) * distortion) + vec3(compression);
        color = min(color, softColor);
    }
    highp float gamma = (2.400000095367431640625 - (config.USER_GAMMA / 10.0)) / 2.400000095367431640625;
    if (color.x < 1.0)
    {
        color.x = pow(color.x, gamma);
    }
    if (color.y < 1.0)
    {
        color.y = pow(color.y, gamma);
    }
    if (color.z < 1.0)
    {
        color.z = pow(color.z, gamma);
    }
    FragColor = vec4(color, 1.0);
}

