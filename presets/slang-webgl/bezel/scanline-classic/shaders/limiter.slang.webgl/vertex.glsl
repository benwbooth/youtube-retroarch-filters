#version 300 es

struct TimebaseConfig
{
    float field;
    float field_phase;
    float h_freq_hz;
    float sc_freq_hz;
    float pixel_time;
    float pixel_time_px;
    float h_pixels;
    float v_lines_per_field;
    float v_lines_per_frame;
    float is_interlaced;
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
    float R_X;
    float R_Y;
    float G_X;
    float G_Y;
    float B_X;
    float B_Y;
    float W_X;
    float COLORIMETRY_PRESET;
    float H_BLANK_FUZZ;
    float H_FREQ;
};

uniform UBO global;

struct Push
{
    vec4 OriginalSize;
    vec4 OutputSize;
    vec4 FrameHSize;
    uint FrameCount;
    float OriginalFPS;
    float V_FREQ_MODE;
    float V_FREQ;
    float SHORTEN_ODD_FIELD_TIME;
    float SC_FREQ_MODE;
    float SC_FREQ;
    float PIXEL_CLOCK_MODE;
    float PIXEL_CLOCK;
    float H_FREQ_MODE;
    float USER_GAMMA;
    float USER_SHARPNESS;
    float W_Y;
    float NTSC_CONVERSION;
    float NTSC_CONVERSION_WEIGHT;
    float LIMITER_COMPRESSION_POINT;
    float LIMITER_MAX_OUTPUT;
    float LIMITER_TYPE;
};

uniform Push config;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out mat3 CorrectionMatrix;
out float tb_field;
out float tb_field_phase;
out float tb_h_freq_hz;
out float tb_sc_freq_hz;
out float tb_pixel_time;
out float tb_pixel_time_px;
out float tb_h_pixels;
out float tb_v_lines_per_field;
out float tb_v_lines_per_frame;
out float tb_is_interlaced;
out vec4 sharpness_filters;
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

void compute_subcarrier_freq(float sc_freq_mode, float sc_freq_custom_mhz, float core_refresh_hz, out float sc_freq_hz, out int standard)
{
    if (sc_freq_mode < 0.5)
    {
        if (core_refresh_hz > 55.0)
        {
            sc_freq_hz = 3579545.0;
            standard = 0;
        }
        else
        {
            sc_freq_hz = 4433619.0;
            standard = 1;
        }
    }
    else
    {
        if (sc_freq_mode < 1.5)
        {
            sc_freq_hz = 3579545.0;
            standard = 0;
        }
        else
        {
            if (sc_freq_mode < 2.5)
            {
                sc_freq_hz = 4433619.0;
                standard = 1;
            }
            else
            {
                if (sc_freq_mode < 3.5)
                {
                    sc_freq_hz = 3575611.0;
                    standard = 2;
                }
                else
                {
                    sc_freq_hz = sc_freq_custom_mhz * 1000000.0;
                    standard = 3;
                }
            }
        }
    }
}

float compute_pixel_clock(float pixel_clock_mode, float pixel_clock_mhz, float sc_freq_hz)
{
    if (pixel_clock_mode < 0.5)
    {
        return pixel_clock_mhz * 1000000.0;
    }
    else
    {
        return sc_freq_hz * pixel_clock_mhz;
    }
}

void compute_h_freq(float h_freq_mode, int standard, float h_freq_custom_khz, float pixel_clock_hz, float core_refresh_hz, out float h_freq_hz)
{
    if (h_freq_mode < 0.5)
    {
        if (standard == 0)
        {
            h_freq_hz = 15734.263671875;
        }
        else
        {
            if (standard == 1)
            {
                h_freq_hz = 15625.0;
            }
            else
            {
                if (standard == 2)
                {
                    h_freq_hz = 15734.26171875;
                }
                else
                {
                    if (core_refresh_hz > 55.0)
                    {
                        h_freq_hz = 15734.263671875;
                    }
                    else
                    {
                        h_freq_hz = 15625.0;
                    }
                }
            }
        }
    }
    else
    {
        if (h_freq_mode < 1.5)
        {
            h_freq_hz = pixel_clock_hz / h_freq_custom_khz;
        }
        else
        {
            h_freq_hz = h_freq_custom_khz * 1000.0;
        }
    }
}

float compute_v_lines_per_field(float v_freq_mode, float h_freq_hz, float core_refresh_hz, float custom_v_freq)
{
    if ((v_freq_mode < 2.5) || (v_freq_mode > 3.5))
    {
        return round(h_freq_hz / core_refresh_hz);
    }
    else
    {
        return custom_v_freq;
    }
}

void detect_scan_mode(float original_height, float v_lines_per_field, float core_refresh_hz, out bool is_interlaced, inout bool is_ntsc, out bool is_pal)
{
    float interlace_ratio = original_height / v_lines_per_field;
    is_interlaced = interlace_ratio > 1.5;
    is_ntsc = (core_refresh_hz > 55.0) && (v_lines_per_field < 350.0);
    is_pal = (!is_ntsc) && (v_lines_per_field < 350.0);
}

float compute_v_freq(float v_freq_mode, float h_freq_hz, float v_lines_per_field, float custom_v_freq)
{
    if (v_freq_mode < 0.5)
    {
        return h_freq_hz / v_lines_per_field;
    }
    else
    {
        if (v_freq_mode < 1.5)
        {
            return 59.939998626708984375;
        }
        else
        {
            if (v_freq_mode < 2.5)
            {
                return 50.0;
            }
            else
            {
                if (v_freq_mode < 3.5)
                {
                    return h_freq_hz / custom_v_freq;
                }
                else
                {
                    return custom_v_freq;
                }
            }
        }
    }
}

void compute_h_timing(float pixel_clock_hz, float h_freq_hz, float h_blank_fuzz, float original_width, out float total_pixels, out float pixel_time)
{
    float total_cycles = pixel_clock_hz / h_freq_hz;
    float fuzz_frac = h_blank_fuzz / 100.0;
    float clock_factor = max(1.0, round((total_cycles * fuzz_frac) / original_width));
    total_pixels = total_cycles / clock_factor;
    pixel_time = clock_factor / pixel_clock_hz;
}

float compute_odd_field_time_adjustment(float field, float shorten_odd_field_time, float pixel_time, float original_width, bool is_ntsc, bool is_interlaced)
{
    if (shorten_odd_field_time < 0.5)
    {
        return 0.0;
    }
    float odd_time_adjust = (original_width / 256.0) * pixel_time;
    float adjustment = 0.0;
    if (is_ntsc)
    {
        if (!is_interlaced)
        {
            adjustment = -odd_time_adjust;
        }
    }
    else
    {
        if (is_interlaced)
        {
            adjustment = odd_time_adjust;
        }
    }
    return ceil(field / 2.0) * adjustment;
}

float normalize_phase(float phase)
{
    return mod(phase + 3.1415927410125732421875, 6.283185482025146484375) - 3.1415927410125732421875;
}

float compute_field_phase(float field, float h_freq_hz, float v_lines_per_field, float v_freq, float sc_freq_hz, bool is_ntsc, bool is_interlaced, float pixel_time, float original_width, float shorten_odd_field_time)
{
    float cycles_per_line = sc_freq_hz / h_freq_hz;
    float cycles_per_field = v_lines_per_field * cycles_per_line;
    float param = field;
    float param_1 = shorten_odd_field_time;
    float param_2 = pixel_time;
    float param_3 = original_width;
    bool param_4 = is_ntsc;
    bool param_5 = is_interlaced;
    float odd_field_adjust = compute_odd_field_time_adjustment(param, param_1, param_2, param_3, param_4, param_5);
    float odd_cycles = odd_field_adjust * sc_freq_hz;
    float frac_cycles_per_field = fract(cycles_per_field);
    float frac_odd_cycles = fract(odd_cycles);
    float cycles_per_field_q = floor((frac_cycles_per_field * 12.0) + 0.5) / 12.0;
    float odd_cycles_q = floor((frac_odd_cycles * 12.0) + 0.5) / 12.0;
    float phase_cycles_q = fract((field * cycles_per_field_q) + odd_cycles_q);
    float param_6 = 6.283185482025146484375 * phase_cycles_q;
    return normalize_phase(param_6);
}

void compute_scale_factors(float frame_width, float output_width, float output_height, float total_pixels, float v_lines_per_field, out float h_scale)
{
    float h_scale1 = floor(frame_width / total_pixels);
    float h_scale2 = floor(output_width / (total_pixels * h_scale1));
    h_scale = max(h_scale1 * h_scale2, 1.0);
}

TimebaseConfig compute_timebase(uint frame_count, vec2 tex_coord, vec2 original_size, vec2 output_size, float frame_width, float core_refresh_hz, float sc_freq_mode, float sc_freq_custom_mhz, float pixel_clock_mhz, float pixel_clock_mode, float h_freq_mode, float h_freq_custom_khz, float v_freq_mode, float custom_v_freq, float h_blank_fuzz, float shorten_odd_field_time)
{
    TimebaseConfig config_1;
    config_1.field = float(frame_count % 12u);
    float param = sc_freq_mode;
    float param_1 = sc_freq_custom_mhz;
    float param_2 = core_refresh_hz;
    float param_3;
    int param_4;
    compute_subcarrier_freq(param, param_1, param_2, param_3, param_4);
    config_1.sc_freq_hz = param_3;
    int standard = param_4;
    float param_5 = pixel_clock_mode;
    float param_6 = pixel_clock_mhz;
    float param_7 = config_1.sc_freq_hz;
    float pixel_clock_hz = compute_pixel_clock(param_5, param_6, param_7);
    float param_8 = h_freq_mode;
    int param_9 = standard;
    float param_10 = h_freq_custom_khz;
    float param_11 = pixel_clock_hz;
    float param_12 = core_refresh_hz;
    float param_13;
    compute_h_freq(param_8, param_9, param_10, param_11, param_12, param_13);
    config_1.h_freq_hz = param_13;
    float param_14 = v_freq_mode;
    float param_15 = config_1.h_freq_hz;
    float param_16 = core_refresh_hz;
    float param_17 = custom_v_freq;
    config_1.v_lines_per_field = compute_v_lines_per_field(param_14, param_15, param_16, param_17);
    float param_18 = original_size.y;
    float param_19 = config_1.v_lines_per_field;
    float param_20 = core_refresh_hz;
    bool param_21;
    bool param_22;
    bool param_23;
    detect_scan_mode(param_18, param_19, param_20, param_21, param_22, param_23);
    bool is_interlaced = param_21;
    bool is_ntsc = param_22;
    bool is_pal = param_23;
    config_1.is_interlaced = float(is_interlaced);
    config_1.v_lines_per_frame = (config_1.v_lines_per_field * 2.0) + 2.0;
    if (is_interlaced)
    {
        config_1.v_lines_per_field += 0.5;
    }
    float param_24 = v_freq_mode;
    float param_25 = config_1.h_freq_hz;
    float param_26 = config_1.v_lines_per_field;
    float param_27 = custom_v_freq;
    float v_freq = compute_v_freq(param_24, param_25, param_26, param_27);
    float param_28 = pixel_clock_hz;
    float param_29 = config_1.h_freq_hz;
    float param_30 = h_blank_fuzz;
    float param_31 = original_size.x;
    float param_32;
    float param_33;
    compute_h_timing(param_28, param_29, param_30, param_31, param_32, param_33);
    float total_pixels = param_32;
    config_1.pixel_time = param_33;
    float param_34 = config_1.field;
    float param_35 = config_1.h_freq_hz;
    float param_36 = config_1.v_lines_per_field;
    float param_37 = v_freq;
    float param_38 = config_1.sc_freq_hz;
    bool param_39 = is_ntsc;
    bool param_40 = is_interlaced;
    float param_41 = config_1.pixel_time;
    float param_42 = original_size.x;
    float param_43 = shorten_odd_field_time;
    config_1.field_phase = compute_field_phase(param_34, param_35, param_36, param_37, param_38, param_39, param_40, param_41, param_42, param_43);
    float param_44 = frame_width;
    float param_45 = output_size.x;
    float param_46 = output_size.y;
    float param_47 = total_pixels;
    float param_48 = config_1.v_lines_per_field;
    float param_49;
    compute_scale_factors(param_44, param_45, param_46, param_47, param_48, param_49);
    float h_scale = param_49;
    config_1.pixel_time_px = config_1.pixel_time / h_scale;
    config_1.h_pixels = total_pixels;
    return config_1;
}

float sigma_tb(TimebaseConfig tb, float cutoff_freq_mhz, float cutoff_atten_db)
{
    float f_c = (cutoff_freq_mhz * 1000000.0) * tb.pixel_time_px;
    if ((f_c <= 0.0) || (cutoff_atten_db <= 0.0))
    {
        return 0.0;
    }
    float factor = (cutoff_atten_db * 2.302585124969482421875) * 0.100000001490116119384765625;
    float sigma = sqrt(factor) / (6.283185482025146484375 * f_c);
    return sigma;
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
    CorrectionMatrix = mat3(vec3(1.0, 0.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 0.0, 1.0));
    if (config.NTSC_CONVERSION > 0.5)
    {
        vec3 wref_XYZ = NTSC_TO_XYZ * vec3(1.0);
        mat3 ref_to_XYZ = NTSC_TO_XYZ;
        Colorimetry colorimetry;
        if (global.COLORIMETRY_PRESET < 0.5)
        {
            colorimetry = Colorimetry(vec2(global.R_X, global.R_Y), vec2(global.G_X, global.G_Y), vec2(global.B_X, global.B_Y), vec2(global.W_X, config.W_Y));
        }
        else
        {
            if (global.COLORIMETRY_PRESET < 1.5)
            {
                colorimetry = Colorimetry(vec2(0.62999999523162841796875, 0.3400000035762786865234375), vec2(0.310000002384185791015625, 0.5950000286102294921875), vec2(0.1550000011920928955078125, 0.070000000298023223876953125), vec2(0.3127000033855438232421875, 0.328999996185302734375));
            }
            else
            {
                if (global.COLORIMETRY_PRESET < 2.5)
                {
                    colorimetry = Colorimetry(vec2(0.617999970912933349609375, 0.3499999940395355224609375), vec2(0.2800000011920928955078125, 0.605000019073486328125), vec2(0.15199999511241912841796875, 0.063000001013278961181640625), vec2(0.2831999957561492919921875, 0.297100007534027099609375));
                }
                else
                {
                    if (global.COLORIMETRY_PRESET < 3.5)
                    {
                        colorimetry = Colorimetry(vec2(0.63999998569488525390625, 0.3300000131130218505859375), vec2(0.2899999916553497314453125, 0.60000002384185791015625), vec2(0.1500000059604644775390625, 0.0599999986588954925537109375), vec2(0.3127000033855438232421875, 0.328999996185302734375));
                    }
                    else
                    {
                        colorimetry = Colorimetry(vec2(0.63999998569488525390625, 0.3300000131130218505859375), vec2(0.300000011920928955078125, 0.60000002384185791015625), vec2(0.1500000059604644775390625, 0.0599999986588954925537109375), vec2(0.3127000033855438232421875, 0.328999996185302734375));
                    }
                }
            }
        }
        colorimetry.red_xy = vec2(0.670000016689300537109375, 0.3300000131130218505859375) + ((colorimetry.red_xy - vec2(0.670000016689300537109375, 0.3300000131130218505859375)) * config.NTSC_CONVERSION_WEIGHT);
        colorimetry.green_xy = vec2(0.20999999344348907470703125, 0.709999978542327880859375) + ((colorimetry.green_xy - vec2(0.20999999344348907470703125, 0.709999978542327880859375)) * config.NTSC_CONVERSION_WEIGHT);
        colorimetry.blue_xy = vec2(0.14000000059604644775390625, 0.07999999821186065673828125) + ((colorimetry.blue_xy - vec2(0.14000000059604644775390625, 0.07999999821186065673828125)) * config.NTSC_CONVERSION_WEIGHT);
        vec3 wout_XYZ = xyY_to_XYZ(vec3(colorimetry.white_xy.x, colorimetry.white_xy.y, 1.0));
        vec3 red_XYZ = xyY_to_XYZ(vec3(colorimetry.red_xy.x, colorimetry.red_xy.y, 1.0));
        vec3 green_XYZ = xyY_to_XYZ(vec3(colorimetry.green_xy.x, colorimetry.green_xy.y, 1.0));
        vec3 blue_XYZ = xyY_to_XYZ(vec3(colorimetry.blue_xy.x, colorimetry.blue_xy.y, 1.0));
        mat3 RGB_to_XYZ = get_RGB_to_XYZ(red_XYZ, green_XYZ, blue_XYZ, wout_XYZ);
        wout_XYZ = RGB_to_XYZ * vec3(1.0);
        vec3 param = wref_XYZ;
        vec3 param_1 = wout_XYZ;
        ref_to_XYZ = bradford_linear(param, param_1) * ref_to_XYZ;
        CorrectionMatrix = inverse(RGB_to_XYZ) * ref_to_XYZ;
    }
    uint param_2 = config.FrameCount;
    vec2 param_3 = vTexCoord;
    vec2 param_4 = config.OriginalSize.xy;
    vec2 param_5 = config.OutputSize.xy;
    float param_6 = config.FrameHSize.x;
    float param_7 = config.OriginalFPS;
    float param_8 = config.SC_FREQ_MODE;
    float param_9 = config.SC_FREQ;
    float param_10 = config.PIXEL_CLOCK;
    float param_11 = config.PIXEL_CLOCK_MODE;
    float param_12 = config.H_FREQ_MODE;
    float param_13 = global.H_FREQ;
    float param_14 = config.V_FREQ_MODE;
    float param_15 = config.V_FREQ;
    float param_16 = global.H_BLANK_FUZZ;
    float param_17 = config.SHORTEN_ODD_FIELD_TIME;
    TimebaseConfig _1353 = compute_timebase(param_2, param_3, param_4, param_5, param_6, param_7, param_8, param_9, param_10, param_11, param_12, param_13, param_14, param_15, param_16, param_17);
    tb_field = _1353.field;
    tb_field_phase = _1353.field_phase;
    tb_h_freq_hz = _1353.h_freq_hz;
    tb_sc_freq_hz = _1353.sc_freq_hz;
    tb_pixel_time = _1353.pixel_time;
    tb_pixel_time_px = _1353.pixel_time_px;
    tb_h_pixels = _1353.h_pixels;
    tb_v_lines_per_field = _1353.v_lines_per_field;
    tb_v_lines_per_frame = _1353.v_lines_per_frame;
    tb_is_interlaced = _1353.is_interlaced;
    float emphasis_center_hz = 3100000.0;
    float emphasis2_center_hz = 4300000.0;
    TimebaseConfig param_18 = TimebaseConfig(tb_field, tb_field_phase, tb_h_freq_hz, tb_sc_freq_hz, tb_pixel_time, tb_pixel_time_px, tb_h_pixels, tb_v_lines_per_field, tb_v_lines_per_frame, tb_is_interlaced);
    float param_19 = 0.60000002384185791015625;
    float param_20 = 3.0;
    float emphasis_sigma = sigma_tb(param_18, param_19, param_20);
    TimebaseConfig param_21 = TimebaseConfig(tb_field, tb_field_phase, tb_h_freq_hz, tb_sc_freq_hz, tb_pixel_time, tb_pixel_time_px, tb_h_pixels, tb_v_lines_per_field, tb_v_lines_per_frame, tb_is_interlaced);
    float param_22 = 0.4000000059604644775390625;
    float param_23 = 3.0;
    float emphasis2_sigma = sigma_tb(param_21, param_22, param_23);
    sharpness_filters = vec4(emphasis_center_hz, emphasis_sigma, emphasis2_center_hz, emphasis2_sigma);
}

