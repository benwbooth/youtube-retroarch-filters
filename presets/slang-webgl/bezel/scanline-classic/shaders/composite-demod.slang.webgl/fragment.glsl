#version 300 es
precision highp float;
precision highp int;

struct CarrierPhaseConfig
{
    highp float h_freq_hz;
    highp float sc_freq_hz;
    highp float pixel_time_px;
    highp float field_phase;
    highp float field;
};

struct UBO
{
    highp mat4 MVP;
    highp float USER_COLOR;
    highp float USER_TINT;
    highp float DISPLAY_BANDWIDTH_C;
    highp float DISPLAY_BANDWIDTH_Y;
    highp float DISPLAY_CUTOFF_ATTEN_C;
    highp float DISPLAY_CUTOFF_ATTEN_Y;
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
    highp float H_FREQ;
    highp float H_BLANK_FUZZ;
    highp float COLOR_FILTER_MODE;
    highp float COMB_FILTER_2D;
    highp float BW_MODE;
    highp float DECODER_SETUP;
    highp float DECODER_TYPE;
    highp float PAL_DECODER_MODE;
    highp float USER_MONOCHROME;
};

uniform Push config;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
in highp float carrier_h_freq_hz;
in highp float carrier_sc_freq_hz;
in highp float carrier_pixel_time_px;
in highp float carrier_field_phase;
in highp float carrier_field;
in highp float c_phase;
in highp vec2 sigma;
in highp float c_gain;
in highp mat3 toRGB;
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

highp float normalize_phase(highp float phase)
{
    return mod(phase + 3.1415927410125732421875, 6.283185482025146484375) - 3.1415927410125732421875;
}

highp float compute_carrier_phase(highp float t, highp float sc_freq_hz, highp float field_phase)
{
    highp float cycles = sc_freq_hz * t;
    highp float fractional_cycles = fract(cycles);
    highp float phase = (6.283185482025146484375 * fractional_cycles) + field_phase;
    highp float param = phase;
    return normalize_phase(param);
}

highp vec2 sincos_phase_raw(highp float phase)
{
    return vec2(sin(phase), cos(phase));
}

highp float compute_point_correlation(highp float ref, highp float cmp)
{
    highp float diff = abs(ref - cmp);
    highp float sum = ref + cmp;
    return 1.0 - (diff / max(sum, 1.1920928955078125e-07));
}

highp float sq(highp float x)
{
    return x * x;
}

highp float gaussian(highp float x, highp float sigma_1)
{
    if (sigma_1 <= 0.0)
    {
        return float((x >= (-0.5)) && (x < 0.5));
    }
    highp float s = max(sigma_1, 1.1920928955078125e-07);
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
    if (false)
    {
        FragColor = vec4(texture(Source, vTexCoord).xyz, 1.0);
        return;
    }
    highp vec2 UV = vTexCoord * config.OutputSize.xy;
    highp float line = floor(UV.y);
    highp float baseCenter = floor(UV.x) + 0.5;
    highp float Ax = UV.x - baseCenter;
    highp vec2 Tex = vec2(baseCenter * config.OutputSize.z, (line + 0.5) * config.OutputSize.w);
    highp vec2 dx = vec2(config.OutputSize.z, 0.0);
    highp vec3 wsum = vec3(0.0);
    highp float t0 = (line / carrier_h_freq_hz) + (baseCenter * carrier_pixel_time_px);
    highp vec3 pixel0 = texture(Source, Tex).xyz;
    highp float phase_inc_px = (6.283185482025146484375 * carrier_sc_freq_hz) * carrier_pixel_time_px;
    highp float param = t0;
    highp float param_1 = carrier_sc_freq_hz;
    highp float param_2 = carrier_field_phase;
    highp float phase0_full = compute_carrier_phase(param, param_1, param_2) + c_phase;
    highp float param_3 = t0 - (1.0 / carrier_h_freq_hz);
    highp float param_4 = carrier_sc_freq_hz;
    highp float param_5 = carrier_field_phase;
    highp float phase_prev_center = compute_carrier_phase(param_3, param_4, param_5);
    highp float param_6 = phase0_full;
    phase0_full = normalize_phase(param_6);
    highp float param_7 = phase_prev_center;
    phase_prev_center = normalize_phase(param_7);
    highp float composite0 = pixel0.x;
    highp float chroma0 = pixel0.y;
    highp float bypass = pixel0.z;
    highp float param_8 = phase0_full;
    highp vec2 carrier0 = sincos_phase_raw(param_8);
    highp float pal_v_sign = 1.0 - ((2.0 * floor(mod(line, 2.0))) * step(0.5, config.DECODER_TYPE));
    bool use_delay_line = config.PAL_DECODER_MODE > 0.5;
    highp float dx_phase_offset_px = 0.0;
    highp float system_phase_shift = 0.0;
    if ((config.DECODER_TYPE > 0.5) && use_delay_line)
    {
        highp float cycles_per_line = carrier_sc_freq_hz / carrier_h_freq_hz;
        highp float frac_cycles = fract(cycles_per_line);
        system_phase_shift = 6.283185482025146484375 * frac_cycles;
        if (system_phase_shift > 3.1415927410125732421875)
        {
            system_phase_shift -= 6.283185482025146484375;
        }
        highp float target_phase = 0.0;
        highp float phase_correction_needed = target_phase - system_phase_shift;
        dx_phase_offset_px = phase_correction_needed / phase_inc_px;
        highp float period_px = 6.283185482025146484375 / phase_inc_px;
        dx_phase_offset_px -= (round(dx_phase_offset_px / period_px) * period_px);
        dx_phase_offset_px += 0.0;
    }
    highp float y_out = composite0;
    highp float c_out = chroma0;
    highp vec3 demod0;
    demod0.x = composite0;
    if (config.DECODER_TYPE > 0.5)
    {
        if (config.PAL_DECODER_MODE > 1.5)
        {
            highp float param_9 = phase0_full - phase_prev_center;
            highp float actual_phase_shift = normalize_phase(param_9);
            highp float param_10 = actual_phase_shift - system_phase_shift;
            highp float phase_error = normalize_phase(param_10);
            highp float phase_error_mag = abs(phase_error);
            highp float phase_blend = smoothstep(0.01745299994945526123046875, 0.0872659981250762939453125, phase_error_mag);
            highp vec2 dy = vec2((-dx_phase_offset_px) * config.OutputSize.z, -config.OutputSize.w);
            highp vec3 pal_delay = texture(Source, Tex + dy).xyz;
            highp float param_11 = chroma0;
            highp float param_12 = pal_delay.y;
            highp float correlation = compute_point_correlation(param_11, param_12);
            highp float correlation_weight = smoothstep(0.449999988079071044921875, 0.550000011920928955078125, correlation);
            highp vec2 simple_uv = vec2((2.0 * chroma0) * carrier0.x, ((pal_v_sign * 2.0) * chroma0) * carrier0.y);
            highp vec2 delay_uv = vec2((chroma0 + pal_delay.y) * carrier0.x, (pal_v_sign * (chroma0 - pal_delay.y)) * carrier0.y);
            highp float delay_weight = max(phase_blend, correlation_weight);
            highp vec2 _759 = mix(simple_uv, delay_uv, vec2(delay_weight));
            demod0.y = _759.x;
            demod0.z = _759.y;
        }
        else
        {
            if (use_delay_line)
            {
                highp vec2 dxy = vec2((-dx_phase_offset_px) * config.OutputSize.z, -config.OutputSize.w);
                highp vec3 pal_delay_1 = texture(Source, Tex + dxy).xyz;
                demod0.y = (chroma0 + pal_delay_1.y) * carrier0.x;
                demod0.z = (pal_v_sign * (chroma0 - pal_delay_1.y)) * carrier0.y;
            }
            else
            {
                demod0.y = (2.0 * chroma0) * carrier0.x;
                demod0.z = ((pal_v_sign * 2.0) * chroma0) * carrier0.y;
            }
        }
    }
    else
    {
        demod0.y = (2.0 * chroma0) * carrier0.x;
        demod0.z = (2.0 * chroma0) * carrier0.y;
    }
    highp float param_13 = Ax;
    highp float param_14 = sigma.x;
    highp float w_y0 = gaussian(param_13, param_14);
    highp float param_15 = Ax;
    highp float param_16 = sigma.y;
    highp float w_c0 = gaussian(param_15, param_16);
    highp vec3 color = vec3(0.0);
    color += vec3(w_y0 * demod0.x, w_c0 * demod0.y, w_c0 * demod0.z);
    wsum += vec3(w_y0, w_c0, w_c0);
    if (true)
    {
        highp vec3 demodR;
        highp vec3 demodL;
        for (int n = 1; n <= 32; n++)
        {
            highp float nf = float(n);
            highp float param_17 = nf - Ax;
            highp float param_18 = sigma.x;
            highp float w_y_r = gaussian(param_17, param_18);
            highp float param_19 = nf + Ax;
            highp float param_20 = sigma.x;
            highp float w_y_l = gaussian(param_19, param_20);
            highp float param_21 = nf - Ax;
            highp float param_22 = sigma.y;
            highp float w_c_r = gaussian(param_21, param_22);
            highp float param_23 = nf + Ax;
            highp float param_24 = sigma.y;
            highp float w_c_l = gaussian(param_23, param_24);
            if ((((w_y_r < 0.0039215688593685626983642578125) && (w_y_l < 0.0039215688593685626983642578125)) && (w_c_r < 0.0039215688593685626983642578125)) && (w_c_l < 0.0039215688593685626983642578125))
            {
                break;
            }
            highp vec3 pixelR = texture(Source, Tex + (dx * nf)).xyz;
            highp float phase_delta_px = phase_inc_px * nf;
            highp float param_25 = phase0_full + phase_delta_px;
            highp float phaseR_full = normalize_phase(param_25);
            highp float param_26 = phase_prev_center + phase_delta_px;
            highp float phase_prev_R = normalize_phase(param_26);
            highp float param_27 = phaseR_full;
            highp vec2 carrierR = sincos_phase_raw(param_27);
            highp float compositeR = pixelR.x;
            highp float chromaR = pixelR.y;
            if (config.DECODER_TYPE > 0.5)
            {
                if (config.PAL_DECODER_MODE > 1.5)
                {
                    highp float param_28 = phaseR_full - phase_prev_R;
                    highp float actual_phase_shift_1 = normalize_phase(param_28);
                    highp float param_29 = actual_phase_shift_1 - system_phase_shift;
                    highp float phase_error_1 = normalize_phase(param_29);
                    highp float phase_error_mag_1 = abs(phase_error_1);
                    highp float phase_blend_1 = smoothstep(0.01745299994945526123046875, 0.0872659981250762939453125, phase_error_mag_1);
                    highp vec2 dxy_1 = vec2((nf - dx_phase_offset_px) * dx.x, -config.OutputSize.w);
                    highp vec3 pal_delay_2 = texture(Source, Tex + dxy_1).xyz;
                    highp float param_30 = chromaR;
                    highp float param_31 = pal_delay_2.y;
                    highp float correlation_1 = compute_point_correlation(param_30, param_31);
                    highp float correlation_weight_1 = smoothstep(0.449999988079071044921875, 0.550000011920928955078125, correlation_1);
                    highp vec2 simple_uv_1 = vec2((2.0 * chromaR) * carrierR.x, ((pal_v_sign * 2.0) * chromaR) * carrierR.y);
                    highp vec2 delay_uv_1 = vec2((chromaR + pal_delay_2.y) * carrierR.x, (pal_v_sign * (chromaR - pal_delay_2.y)) * carrierR.y);
                    highp float delay_weight_1 = max(phase_blend_1, correlation_weight_1);
                    highp vec2 mixed_uv = mix(simple_uv_1, delay_uv_1, vec2(delay_weight_1));
                    demodR = vec3(compositeR, mixed_uv.x, mixed_uv.y);
                }
                else
                {
                    if (use_delay_line)
                    {
                        highp vec2 dxy_2 = vec2((nf - dx_phase_offset_px) * dx.x, -config.OutputSize.w);
                        highp vec3 pal_delay_3 = texture(Source, Tex + dxy_2).xyz;
                        demodR = vec3(compositeR, (chromaR + pal_delay_3.y) * carrierR.x, (pal_v_sign * (chromaR - pal_delay_3.y)) * carrierR.y);
                    }
                    else
                    {
                        demodR = vec3(compositeR, (2.0 * chromaR) * carrierR.x, ((pal_v_sign * 2.0) * chromaR) * carrierR.y);
                    }
                }
            }
            else
            {
                demodR = vec3(compositeR, (2.0 * chromaR) * carrierR.x, (2.0 * chromaR) * carrierR.y);
            }
            highp vec3 pixelL = texture(Source, Tex - (dx * nf)).xyz;
            highp float param_32 = phase0_full - phase_delta_px;
            highp float phaseL_full = normalize_phase(param_32);
            highp float param_33 = phase_prev_center - phase_delta_px;
            highp float phase_prev_L = normalize_phase(param_33);
            highp float param_34 = phaseL_full;
            highp vec2 carrierL = sincos_phase_raw(param_34);
            highp float compositeL = pixelL.x;
            highp float chromaL = pixelL.y;
            if (config.DECODER_TYPE > 0.5)
            {
                if (config.PAL_DECODER_MODE > 1.5)
                {
                    highp float param_35 = phaseL_full - phase_prev_L;
                    highp float actual_phase_shift_2 = normalize_phase(param_35);
                    highp float param_36 = actual_phase_shift_2 - system_phase_shift;
                    highp float phase_error_2 = normalize_phase(param_36);
                    highp float phase_error_mag_2 = abs(phase_error_2);
                    highp float phase_blend_2 = smoothstep(0.01745299994945526123046875, 0.0872659981250762939453125, phase_error_mag_2);
                    highp vec2 dxy_3 = vec2(((-nf) - dx_phase_offset_px) * dx.x, -config.OutputSize.w);
                    highp vec3 pal_delay_4 = texture(Source, Tex + dxy_3).xyz;
                    highp float param_37 = chromaL;
                    highp float param_38 = pal_delay_4.y;
                    highp float correlation_2 = compute_point_correlation(param_37, param_38);
                    highp float correlation_weight_2 = smoothstep(0.449999988079071044921875, 0.550000011920928955078125, correlation_2);
                    highp vec2 simple_uv_2 = vec2((2.0 * chromaL) * carrierL.x, ((pal_v_sign * 2.0) * chromaL) * carrierL.y);
                    highp vec2 delay_uv_2 = vec2((chromaL + pal_delay_4.y) * carrierL.x, (pal_v_sign * (chromaL - pal_delay_4.y)) * carrierL.y);
                    highp float delay_weight_2 = max(phase_blend_2, correlation_weight_2);
                    highp vec2 mixed_uv_1 = mix(simple_uv_2, delay_uv_2, vec2(delay_weight_2));
                    demodL = vec3(compositeL, mixed_uv_1.x, mixed_uv_1.y);
                }
                else
                {
                    if (use_delay_line)
                    {
                        highp vec2 dxy_4 = vec2(((-nf) - dx_phase_offset_px) * dx.x, -config.OutputSize.w);
                        highp vec3 pal_delay_5 = texture(Source, Tex + dxy_4).xyz;
                        demodL = vec3(compositeL, (chromaL + pal_delay_5.y) * carrierL.x, (pal_v_sign * (chromaL - pal_delay_5.y)) * carrierL.y);
                    }
                    else
                    {
                        demodL = vec3(compositeL, (2.0 * chromaL) * carrierL.x, ((pal_v_sign * 2.0) * chromaL) * carrierL.y);
                    }
                }
            }
            else
            {
                demodL = vec3(compositeL, (2.0 * chromaL) * carrierL.x, (2.0 * chromaL) * carrierL.y);
            }
            color.x += ((w_y_r * demodR.x) + (w_y_l * demodL.x));
            color.y += ((w_c_r * demodR.y) + (w_c_l * demodL.y));
            color.z += ((w_c_r * demodR.z) + (w_c_l * demodL.z));
            wsum.x += (w_y_r + w_y_l);
            wsum.y += (w_c_r + w_c_l);
            wsum.z += (w_c_r + w_c_l);
        }
        color /= max(wsum, vec3(1.1920928955078125e-07));
    }
    highp float chroma = (color.y * carrier0.x) + (color.z * carrier0.y);
    if (config.COMB_FILTER_2D > 0.5)
    {
        if (config.COLOR_FILTER_MODE < 0.5)
        {
        }
        else
        {
            if (config.COLOR_FILTER_MODE < 1.5)
            {
                color.x = bypass - chroma;
                chroma = bypass - color.x;
                highp vec2 _1456 = carrier0 * (2.0 * chroma);
                color.y = _1456.x;
                color.z = _1456.y;
            }
            else
            {
                if (config.COLOR_FILTER_MODE < 2.5)
                {
                    highp float y_notch = color.x;
                    highp vec2 c_notch = color.yz;
                    highp float y_comb = bypass - chroma;
                    chroma = bypass - color.x;
                    highp vec2 c_comb = carrier0 * (2.0 * chroma);
                    color = (vec3(y_notch, c_notch) + vec3(y_comb, c_comb)) * 0.5;
                }
            }
        }
    }
    if (config.USER_MONOCHROME > 0.5)
    {
        if (config.USER_MONOCHROME < 1.5)
        {
            color.y = 0.0;
            color.z = 0.0;
        }
        else
        {
            highp vec3 yiq = color;
            yiq = (RGB_TO_YIQ * YPbPr_TO_RGB) * color;
            yiq.y = 0.100000001490116119384765625;
            yiq.z = 0.0;
            color = (RGB_TO_YPbPr * YIQ_TO_RGB) * yiq;
        }
    }
    if (config.DECODER_SETUP > 0.5)
    {
        color.x = (color.x - 0.07500000298023223876953125) / 0.925000011920928955078125;
    }
    highp vec3 _1544 = color;
    highp vec2 _1546 = _1544.yz * vec2(c_gain);
    color.y = _1546.x;
    color.z = _1546.y;
    if (config.BW_MODE < 0.5)
    {
        color = toRGB * color;
    }
    else
    {
        if (config.BW_MODE < 1.5)
        {
            color = vec3(bypass);
        }
        else
        {
            if (config.BW_MODE < 2.5)
            {
                color = vec3(y_out);
            }
            else
            {
                if (config.BW_MODE < 3.5)
                {
                    color = vec3(c_out);
                }
                else
                {
                    color = vec3(y_out, c_out, c_out);
                }
            }
        }
    }
    FragColor = vec4(color, 1.0);
}

