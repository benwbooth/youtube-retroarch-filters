#version 300 es
precision highp float;
precision highp int;

const float _1207[4] = float[](0.0, 0.3857868015766143798828125, 0.67005074024200439453125, 1.0);
const float _1233[4] = float[](0.13959391415119171142578125, 0.335025370121002197265625, 0.65228426456451416015625, 0.860406100749969482421875);
const float _1250[12] = float[](0.2890625, 0.36724197864532470703125, 0.4453125, 0.53125, 0.609375, 0.69140625, 0.76953125, 0.890625, 0.96875, 0.0546875, 0.1328125, 0.20703125);
const float _1354[4] = float[](-0.10659898817539215087890625, 0.0, 0.2664974629878997802734375, 0.72081220149993896484375);
const float _1356[4] = float[](0.3857868015766143798828125, 0.67005074024200439453125, 1.0, 1.0);
const float _1573[192] = float[](0.4783209860324859619140625, 0.4785850048065185546875, 0.478334009647369384765625, 0.3664700090885162353515625, 0.403286993503570556640625, 0.5009520053863525390625, 0.40086901187896728515625, 0.3902769982814788818359375, 0.50945699214935302734375, 0.429737985134124755859375, 0.3838579952716827392578125, 0.4960030019283294677734375, 0.4619840085506439208984375, 0.3835529983043670654296875, 0.4624780118465423583984375, 0.464060008525848388671875, 0.38173401355743408203125, 0.3999960124492645263671875, 0.456407010555267333984375, 0.392188012599945068359375, 0.3355430066585540771484375, 0.4294680058956146240234375, 0.4035449922084808349609375, 0.2990860044956207275390625, 0.40455400943756103515625, 0.41631901264190673828125, 0.288623988628387451171875, 0.360529005527496337890625, 0.4232740104198455810546875, 0.3017059862613677978515625, 0.33566200733184814453125, 0.426387012004852294921875, 0.3528439998626708984375, 0.330749988555908203125, 0.4235300123691558837890625, 0.4014360010623931884765625, 0.3410139977931976318359375, 0.4189060032367706298828125, 0.4541999995708465576171875, 0.36441600322723388671875, 0.36480998992919921875, 0.3644450008869171142578125, 0.3686110079288482666015625, 0.3691760003566741943359375, 0.3684670031070709228515625, 0.3686110079288482666015625, 0.3691760003566741943359375, 0.3684670031070709228515625, 0.558870971202850341796875, 0.5593550205230712890625, 0.5588619709014892578125, 0.3979980051517486572265625, 0.4599319994449615478515625, 0.570550024509429931640625, 0.445641994476318359375, 0.439999997615814208984375, 0.59407198429107666015625, 0.4868989884853363037109375, 0.4287280142307281494140625, 0.5850570201873779296875, 0.527970016002655029296875, 0.429614007472991943359375, 0.5509250164031982421875, 0.53732597827911376953125, 0.4253180027008056640625, 0.467786014080047607421875, 0.530366003513336181640625, 0.43665599822998046875, 0.3778260052204132080078125, 0.502618014812469482421875, 0.4517300128936767578125, 0.328882992267608642578125, 0.4707620143890380859375, 0.46812498569488525390625, 0.3084940016269683837890625, 0.41047799587249755859375, 0.479321002960205078125, 0.3185339868068695068359375, 0.37291300296783447265625, 0.4852199852466583251953125, 0.3743869960308074951171875, 0.36192798614501953125, 0.4822449982166290283203125, 0.4377180039882659912109375, 0.3669399917125701904296875, 0.480163991451263427734375, 0.5078690052032470703125, 0.3686110079288482666015625, 0.3691760003566741943359375, 0.3684670031070709228515625, 0.3686110079288482666015625, 0.3691760003566741943359375, 0.3684670031070709228515625, 0.3686110079288482666015625, 0.3691760003566741943359375, 0.3684670031070709228515625, 0.648117005825042724609375, 0.648837983608245849609375, 0.648073017597198486328125, 0.4791820049285888671875, 0.551626980304718017578125, 0.647105991840362548828125, 0.520994007587432861328125, 0.532234013080596923828125, 0.681345999240875244140625, 0.5625770092010498046875, 0.519447982311248779296875, 0.68061602115631103515625, 0.6029059886932373046875, 0.518809020519256591796875, 0.65382802486419677734375, 0.624149024486541748046875, 0.51042401790618896484375, 0.573185980319976806640625, 0.62187898159027099609375, 0.523407995700836181640625, 0.4864250123500823974609375, 0.59835898876190185546875, 0.535614013671875, 0.4289619922637939453125, 0.570985972881317138671875, 0.553839981555938720703125, 0.4004249870777130126953125, 0.512108027935028076171875, 0.564480006694793701171875, 0.4013830125331878662109375, 0.4713099896907806396484375, 0.572906017303466796875, 0.4446260035037994384765625, 0.4502319991588592529296875, 0.571801006793975830078125, 0.5090529918670654296875, 0.455226004123687744140625, 0.571960985660552978515625, 0.579761981964111328125, 0.4547770023345947265625, 0.455136001110076904296875, 0.454750001430511474609375, 0.3686110079288482666015625, 0.3691760003566741943359375, 0.3684670031070709228515625, 0.3686110079288482666015625, 0.3691760003566741943359375, 0.3684670031070709228515625, 0.648117005825042724609375, 0.648837983608245849609375, 0.648073017597198486328125, 0.58114898204803466796875, 0.61256897449493408203125, 0.6428840160369873046875, 0.592490017414093017578125, 0.605032026767730712890625, 0.66590702533721923828125, 0.610979020595550537109375, 0.60010302066802978515625, 0.666567027568817138671875, 0.630065977573394775390625, 0.598694026470184326171875, 0.649833977222442626953125, 0.63646900653839111328125, 0.5960190296173095703125, 0.623470008373260498046875, 0.6410930156707763671875, 0.600434005260467529296875, 0.590488970279693603515625, 0.627744972705841064453125, 0.604366004467010498046875, 0.56450498104095458984375, 0.619064986705780029296875, 0.6138780117034912109375, 0.551680982112884521484375, 0.59263002872467041015625, 0.61727201938629150390625, 0.5480229854583740234375, 0.580770015716552734375, 0.619988977909088134765625, 0.564796984195709228515625, 0.571080982685089111328125, 0.620166003704071044921875, 0.590528011322021484375, 0.568068981170654296875, 0.622819006443023681640625, 0.618941009044647216796875, 0.568471014499664306640625, 0.56915199756622314453125, 0.56822299957275390625, 0.3686110079288482666015625, 0.3691760003566741943359375, 0.3684670031070709228515625, 0.3686110079288482666015625, 0.3691760003566741943359375, 0.3684670031070709228515625);

struct UBO
{
    highp mat4 MVP;
    highp float pn_test_pattern;
    highp float pn_test_pattern_split;
    highp float pn_signal_res;
    highp float pn_width_uncropped;
    highp float pn_height_uncropped;
    highp float pn_width_integer_mul;
    highp float pn_height_integer_mul;
    highp float pn_dual_width_mode;
    highp float pn_width_secondary_uncropped;
    highp float pn_scanline_dur;
    highp float pn_color_amplitude;
    highp float pn_color_freq;
    highp float pn_color_init_offset;
    highp float pn_color_line_offset;
    highp float pn_color_screen_offset;
    highp float pn_color_screen_offset_modulo;
    highp float pn_nes_enable;
    highp float pn_nes_phase_mod;
    highp float pn_nes_real_capture;
    highp float pn_nes_hue_skew;
    highp float pn_genesis_palette;
    highp float pn_genesis_jailbar_enable;
    highp float pn_genesis_jailbar_offset;
    highp float pn_genesis_jailbar_amplitude;
    highp float pn_rgb_blur_enable;
    highp float pn_rgb_blur_amount;
    highp float pn_modulator_std;
    highp float pn_modulator_luma_filter_type;
    highp float pn_modulator_luma_filter_width;
    highp float pn_modulator_luma_filter_level;
    highp float pn_modulator_luma_radius;
    highp float pn_modulator_luma_sigma;
    highp float pn_modulator_luma_res;
    highp float pn_modulator_luma_eq_f_lo;
    highp float pn_modulator_luma_eq_f_hi;
    highp float pn_modulator_luma_eq_g_lo;
    highp float pn_modulator_luma_eq_g_mid;
    highp float pn_modulator_luma_eq_g_hi;
    highp float pn_modulator_luma_eq_off;
    highp float pn_modulator_luma_eq_dist;
    highp float pn_modulator_chroma_filter_type;
    highp float pn_modulator_chroma_filter_width;
    highp float pn_modulator_chroma_filter_level;
    highp float pn_modulator_chroma_filter_level_diff;
    highp float pn_modulator_chroma_eq_f_lo;
    highp float pn_modulator_chroma_eq_f_hi;
    highp float pn_modulator_chroma_eq_g_lo;
    highp float pn_modulator_chroma_eq_g_mid;
    highp float pn_modulator_chroma_eq_g_hi;
    highp float pn_modulator_chroma_eq_off;
    highp float pn_modulator_chroma_eq_dist;
    highp float pn_demodulator_std;
    highp float pn_demodulator_std_defaults;
    highp float pn_demodulator_r_off;
    highp float pn_demodulator_r_amp;
    highp float pn_demodulator_g_off;
    highp float pn_demodulator_g_amp;
    highp float pn_demodulator_luma_filter_type;
    highp float pn_demodulator_luma_filter_width;
    highp float pn_demodulator_luma_filter_level;
    highp float pn_demodulator_luma_radius;
    highp float pn_demodulator_luma_sigma;
    highp float pn_demodulator_luma_res;
    highp float pn_demodulator_luma_eq_f_lo;
    highp float pn_demodulator_luma_eq_f_hi;
    highp float pn_demodulator_luma_eq_g_lo;
    highp float pn_demodulator_luma_eq_g_mid;
    highp float pn_demodulator_luma_eq_g_hi;
    highp float pn_demodulator_luma_eq_off;
    highp float pn_demodulator_luma_eq_dist;
    highp float pn_demodulator_chroma_filter_type;
    highp float pn_demodulator_chroma_filter_width;
    highp float pn_demodulator_chroma_filter_level;
    highp float pn_demodulator_chroma_filter_level_diff;
    highp float pn_demodulator_chroma_eq_f_lo;
    highp float pn_demodulator_chroma_eq_f_hi;
    highp float pn_demodulator_chroma_eq_g_lo;
    highp float pn_demodulator_chroma_eq_g_mid;
    highp float pn_demodulator_chroma_eq_g_hi;
    highp float pn_demodulator_chroma_eq_off;
    highp float pn_demodulator_chroma_eq_dist;
    highp float pn_demodulator_uv_filter_type;
    highp float pn_demodulator_uv_filter_width;
    highp float pn_connection_type;
    highp float pn_noise_rand_offset;
    highp float pn_noise_min_rate;
    highp float pn_noise_max_rate;
    highp float pn_noise_counter;
    highp float pn_noise_severity;
    highp float pn_bad_rgb_gamma;
    highp float pn_knob_contrast;
    highp float pn_knob_brightness;
    highp float pn_knob_saturation;
    highp float pn_knob_tint;
    highp float pn_rgb_smear_enable;
    highp float pn_rgb_smear_clamp;
    highp float pn_rgb_smear_rate;
    highp float pn_rgb_smear_limit;
    highp float pn_rgb_smear_res;
    highp float pn_gamma_type;
    highp float pn_g_CRT_l;
    highp float pn_power_gamma;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp vec4 FinalViewportSize;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 getSizes()
{
    highp vec2 sizeUncropped = vec2(global.pn_width_uncropped, global.pn_height_uncropped);
    highp vec2 sizeCropped = params.OutputSize.xy / vec2(global.pn_signal_res, 1.0);
    if (global.pn_width_integer_mul > 0.5)
    {
        sizeUncropped.x *= floor(0.500999987125396728515625 + (sizeCropped.x / sizeUncropped.x));
    }
    if (global.pn_height_integer_mul > 0.5)
    {
        sizeUncropped.y *= floor(0.500999987125396728515625 + (sizeCropped.y / sizeUncropped.y));
    }
    if (global.pn_dual_width_mode > 0.5)
    {
        highp float smallWidthUncropped = global.pn_width_secondary_uncropped;
        if (global.pn_width_integer_mul > 0.5)
        {
            smallWidthUncropped *= floor(0.500999987125396728515625 + (sizeCropped.x / smallWidthUncropped));
        }
        highp float smallDiff = abs(sizeCropped.x - smallWidthUncropped);
        highp float largeDiff = abs(sizeCropped.x - sizeUncropped.x);
        if (smallDiff < largeDiff)
        {
            sizeUncropped.x = smallWidthUncropped;
        }
    }
    return vec4(sizeUncropped, sizeCropped);
}

highp vec4 lowpassFullPhase(highp float width)
{
    highp float _190;
    if (global.pn_nes_enable < 0.5)
    {
        _190 = ((getSizes().x * global.pn_signal_res) / global.pn_scanline_dur) / global.pn_color_freq;
    }
    else
    {
        _190 = 12.0;
    }
    highp float wavelength = _190;
    wavelength *= width;
    int start = int(ceil((-wavelength) / 2.0) + 0.5);
    highp float end = float(start) + floor(wavelength + 0.5);
    highp vec4 sum = vec4(0.0);
    for (int i = start; float(i) < end; i++)
    {
        highp vec4 samp = texture(Source, vTexCoord + vec2(float(i) * params.OutputSize.z, 0.0));
        sum += samp;
    }
    return sum / vec4(end - float(start));
}

highp vec2 uvFilterPickable(highp float type)
{
    if (type < (-0.5))
    {
        return texture(Source, vTexCoord).yz;
    }
    else
    {
        highp float param = global.pn_demodulator_uv_filter_width;
        return lowpassFullPhase(param).yz;
    }
}

highp mat3x2 yuvAxisPoints()
{
    highp float r_off;
    highp float r_max;
    highp float g_off;
    highp float g_max;
    highp float b_off;
    highp float b_max;
    if (global.pn_demodulator_std < 0.5)
    {
        r_off = 0.575958669185638427734375;
        r_max = 1.13982999324798583984375;
        g_off = -1.97899997234344482421875;
        g_max = 0.702030003070831298828125;
        b_off = 2.1467549800872802734375;
        b_max = 2.0321099758148193359375;
    }
    else
    {
        if (global.pn_demodulator_std < 1.5)
        {
            r_off = 0.575958669185638427734375;
            r_max = 1.2803299427032470703125;
            g_off = -2.08500003814697265625;
            g_max = 0.4370299875736236572265625;
            b_off = 2.1467549800872802734375;
            b_max = 2.1279799938201904296875;
        }
        else
        {
            if (global.pn_demodulator_std < 2.5)
            {
                r_off = 0.4886921942234039306640625;
                r_max = 0.7799999713897705078125;
                g_off = -2.0420353412628173828125;
                g_max = 0.300000011920928955078125;
                b_off = 2.1467549800872802734375;
                b_max = 1.0;
            }
            else
            {
                if (global.pn_demodulator_std < 3.5)
                {
                    r_off = 0.4363323152065277099609375;
                    r_max = 0.7799999713897705078125;
                    g_off = -2.094395160675048828125;
                    g_max = 0.310000002384185791015625;
                    b_off = 2.1467549800872802734375;
                    b_max = 1.0;
                }
                else
                {
                    if (global.pn_demodulator_std < 4.5)
                    {
                        r_off = 0.3316125571727752685546875;
                        r_max = 0.959999978542327880859375;
                        g_off = -1.95476877689361572265625;
                        g_max = 0.36000001430511474609375;
                        b_off = 2.1467549800872802734375;
                        b_max = 1.0;
                    }
                    else
                    {
                        if (global.pn_demodulator_std < 5.5)
                        {
                            r_off = 0.3316125571727752685546875;
                            r_max = 0.910000026226043701171875;
                            g_off = -2.0420353412628173828125;
                            g_max = 0.310000002384185791015625;
                            b_off = 2.1467549800872802734375;
                            b_max = 1.0;
                        }
                        else
                        {
                            if (global.pn_demodulator_std < 6.5)
                            {
                                r_off = 0.19198621809482574462890625;
                                r_max = 0.839999973773956298828125;
                                g_off = -1.98967540264129638671875;
                                g_max = 0.3300000131130218505859375;
                                b_off = 2.1467549800872802734375;
                                b_max = 1.0;
                            }
                            else
                            {
                                if (global.pn_demodulator_std < 7.5)
                                {
                                    r_off = 0.19198621809482574462890625;
                                    r_max = 0.829999983310699462890625;
                                    g_off = -2.2514746189117431640625;
                                    g_max = 0.300000011920928955078125;
                                    b_off = 2.1467549800872802734375;
                                    b_max = 1.0;
                                }
                                else
                                {
                                    if (global.pn_demodulator_std < 8.5)
                                    {
                                        r_off = 0.157079637050628662109375;
                                        r_max = 0.7799999713897705078125;
                                        g_off = -2.3038346767425537109375;
                                        g_max = 0.310000002384185791015625;
                                        b_off = 2.1467549800872802734375;
                                        b_max = 1.0;
                                    }
                                    else
                                    {
                                        if (global.pn_demodulator_std < 9.5)
                                        {
                                            r_off = ((123.0 - global.pn_demodulator_r_off) / 180.0) * 3.1415927410125732421875;
                                            g_off = ((123.0 - global.pn_demodulator_g_off) / 180.0) * 3.1415927410125732421875;
                                            b_off = 2.1467549800872802734375;
                                            r_max = global.pn_demodulator_r_amp * 2.0320618152618408203125;
                                            g_max = global.pn_demodulator_g_amp * 2.0320618152618408203125;
                                            b_max = 2.0320618152618408203125;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    r_max *= (2.0320618152618408203125 / b_max);
    g_max *= (2.0320618152618408203125 / b_max);
    b_max *= (2.0320618152618408203125 / b_max);
    r_off += (-2.1467549800872802734375);
    g_off += (-2.1467549800872802734375);
    b_off += (-2.1467549800872802734375);
    r_off *= (-1.0);
    g_off *= (-1.0);
    b_off *= (-1.0);
    return mat3x2(vec2(r_off, r_max), vec2(g_off, g_max), vec2(b_off, b_max));
}

highp mat3x2 yuvSyncAvg(inout highp mat3x2 yuvAxisPts)
{
    highp float xr = yuvAxisPts[0].y * cos(yuvAxisPts[0].x);
    highp float yr = yuvAxisPts[0].y * sin(yuvAxisPts[0].x);
    highp float xg = yuvAxisPts[1].y * cos(yuvAxisPts[1].x);
    highp float yg = yuvAxisPts[1].y * sin(yuvAxisPts[1].x);
    highp float xb = yuvAxisPts[2].y * cos(yuvAxisPts[2].x);
    highp float yb = yuvAxisPts[2].y * sin(yuvAxisPts[2].x);
    highp mat3 toRgb = mat3(vec3(1.0), vec3(xr, xg, xb), vec3(yr, yg, yb));
    highp mat3 fromRgb = inverse(toRgb);
    highp mat3 fromRgbStd = mat3(vec3(0.2989999949932098388671875, -0.14712999761104583740234375, 0.6150000095367431640625), vec3(0.58700001239776611328125, -0.2888599932193756103515625, -0.51498997211456298828125), vec3(0.114000000059604644775390625, 0.43599998950958251953125, -0.100010000169277191162109375));
    highp float residSum = 0.0;
    for (int i = 1; i <= 6; i++)
    {
        highp vec3 colorBar = vec3(float(i & 1), float((i >> 1) & 1), float(i >> 2));
        highp vec3 yuvJungle = fromRgb * colorBar;
        highp vec3 yuvStd = fromRgbStd * colorBar;
        highp float resid = atan(yuvJungle.z, yuvJungle.y) - atan(yuvStd.z, yuvStd.y);
        while (resid > 3.1415927410125732421875)
        {
            resid -= 6.283185482025146484375;
        }
        while (resid < (-3.1415927410125732421875))
        {
            resid += 6.283185482025146484375;
        }
        residSum += resid;
    }
    highp float hueOff = (-residSum) / 6.0;
    for (int i_1 = 0; i_1 < 3; i_1++)
    {
        yuvAxisPts[i_1].x += hueOff;
    }
    xr = yuvAxisPts[0].y * cos(yuvAxisPts[0].x);
    yr = yuvAxisPts[0].y * sin(yuvAxisPts[0].x);
    xg = yuvAxisPts[1].y * cos(yuvAxisPts[1].x);
    yg = yuvAxisPts[1].y * sin(yuvAxisPts[1].x);
    xb = yuvAxisPts[2].y * cos(yuvAxisPts[2].x);
    yb = yuvAxisPts[2].y * sin(yuvAxisPts[2].x);
    toRgb = mat3(vec3(1.0), vec3(xr, xg, xb), vec3(yr, yg, yb));
    fromRgb = inverse(toRgb);
    highp float prop = 1.0;
    for (int i_2 = 1; i_2 <= 6; i_2++)
    {
        highp vec3 colorBar_1 = vec3(float(i_2 & 1), float((i_2 >> 1) & 1), float(i_2 >> 2));
        highp vec3 yuvJungle_1 = fromRgb * colorBar_1;
        highp vec3 yuvStd_1 = fromRgbStd * colorBar_1;
        highp float satJungle = sqrt(pow(yuvJungle_1.y, 2.0) + pow(yuvJungle_1.z, 2.0));
        highp float satStd = sqrt(pow(yuvStd_1.y, 2.0) + pow(yuvStd_1.z, 2.0));
        prop *= (satJungle / satStd);
    }
    prop = pow(prop, 0.16666667163372039794921875);
    for (int i_3 = 0; i_3 < 3; i_3++)
    {
        yuvAxisPts[i_3].y *= prop;
    }
    return yuvAxisPts;
}

highp mat3x2 yuvSyncRed(inout highp mat3x2 yuvAxisPts)
{
    highp float xr = yuvAxisPts[0].y * cos(yuvAxisPts[0].x);
    highp float yr = yuvAxisPts[0].y * sin(yuvAxisPts[0].x);
    highp float xg = yuvAxisPts[1].y * cos(yuvAxisPts[1].x);
    highp float yg = yuvAxisPts[1].y * sin(yuvAxisPts[1].x);
    highp float xb = yuvAxisPts[2].y * cos(yuvAxisPts[2].x);
    highp float yb = yuvAxisPts[2].y * sin(yuvAxisPts[2].x);
    highp mat3 toRgb = mat3(vec3(1.0), vec3(xr, xg, xb), vec3(yr, yg, yb));
    highp mat3 fromRgb = inverse(toRgb);
    highp mat3 fromRgbStd = mat3(vec3(0.2989999949932098388671875, -0.14712999761104583740234375, 0.6150000095367431640625), vec3(0.58700001239776611328125, -0.2888599932193756103515625, -0.51498997211456298828125), vec3(0.114000000059604644775390625, 0.43599998950958251953125, -0.100010000169277191162109375));
    highp vec3 colorBar = vec3(1.0, 0.0, 0.0);
    highp vec3 yuvJungle = fromRgb * colorBar;
    highp vec3 yuvStd = fromRgbStd * colorBar;
    highp float resid = atan(yuvJungle.z, yuvJungle.y) - atan(yuvStd.z, yuvStd.y);
    for (int i = 0; i < 3; i++)
    {
        yuvAxisPts[i].x -= resid;
    }
    xr = yuvAxisPts[0].y * cos(yuvAxisPts[0].x);
    yr = yuvAxisPts[0].y * sin(yuvAxisPts[0].x);
    xg = yuvAxisPts[1].y * cos(yuvAxisPts[1].x);
    yg = yuvAxisPts[1].y * sin(yuvAxisPts[1].x);
    xb = yuvAxisPts[2].y * cos(yuvAxisPts[2].x);
    yb = yuvAxisPts[2].y * sin(yuvAxisPts[2].x);
    toRgb = mat3(vec3(1.0), vec3(xr, xg, xb), vec3(yr, yg, yb));
    fromRgb = inverse(toRgb);
    yuvJungle = fromRgb * colorBar;
    yuvStd = fromRgbStd * colorBar;
    highp float satJungle = sqrt(pow(yuvJungle.y, 2.0) + pow(yuvJungle.z, 2.0));
    highp float satStd = sqrt(pow(yuvStd.y, 2.0) + pow(yuvStd.z, 2.0));
    highp float prop = satJungle / satStd;
    for (int i_1 = 0; i_1 < 3; i_1++)
    {
        yuvAxisPts[i_1].y *= prop;
    }
    return yuvAxisPts;
}

highp mat3x2 yuvSyncEyeballed(inout highp mat3x2 yuvAxisPts)
{
    highp float hue;
    highp float sat;
    if (global.pn_demodulator_std < 1.5)
    {
        hue = 0.0;
        sat = 1.0;
    }
    else
    {
        if (global.pn_demodulator_std < 2.5)
        {
            hue = 0.0;
            sat = 0.800000011920928955078125;
        }
        else
        {
            if (global.pn_demodulator_std < 3.5)
            {
                hue = 0.0;
                sat = 0.800000011920928955078125;
            }
            else
            {
                if (global.pn_demodulator_std < 4.5)
                {
                    highp mat3x2 param = yuvAxisPts;
                    highp mat3x2 _945 = yuvSyncAvg(param);
                    yuvAxisPts = _945;
                    hue = -3.0;
                    sat = 0.89999997615814208984375;
                }
                else
                {
                    if (global.pn_demodulator_std < 5.5)
                    {
                        highp mat3x2 param_1 = yuvAxisPts;
                        highp mat3x2 _956 = yuvSyncAvg(param_1);
                        yuvAxisPts = _956;
                        hue = -5.0;
                        sat = 0.89999997615814208984375;
                    }
                    else
                    {
                        if (global.pn_demodulator_std < 6.5)
                        {
                            highp mat3x2 param_2 = yuvAxisPts;
                            highp mat3x2 _966 = yuvSyncAvg(param_2);
                            yuvAxisPts = _966;
                            hue = -5.0;
                            sat = 0.89999997615814208984375;
                        }
                        else
                        {
                            if (global.pn_demodulator_std < 7.5)
                            {
                                hue = -12.0;
                                sat = 0.800000011920928955078125;
                            }
                            else
                            {
                                if (global.pn_demodulator_std < 8.5)
                                {
                                    hue = -12.0;
                                    sat = 0.800000011920928955078125;
                                }
                                else
                                {
                                    if (global.pn_demodulator_std < 9.5)
                                    {
                                        hue = 0.0;
                                        sat = 1.0;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    for (int i = 0; i < 3; i++)
    {
        yuvAxisPts[i].x += ((hue / 180.0) * 3.1415927410125732421875);
        yuvAxisPts[i].y *= sat;
    }
    return yuvAxisPts;
}

highp mat3x2 yuvAxisPointsSynced()
{
    highp mat3x2 yuvAxisPts = yuvAxisPoints();
    bool _1017 = global.pn_demodulator_std < 1.5;
    bool _1026;
    if (!_1017)
    {
        _1026 = global.pn_demodulator_std_defaults < (-0.5);
    }
    else
    {
        _1026 = _1017;
    }
    if (_1026)
    {
        return yuvAxisPts;
    }
    else
    {
        if (global.pn_demodulator_std_defaults < 0.5)
        {
            highp mat3x2 param = yuvAxisPts;
            highp mat3x2 _1039 = yuvSyncAvg(param);
            return _1039;
        }
        else
        {
            if (global.pn_demodulator_std_defaults < 1.5)
            {
                highp mat3x2 param_1 = yuvAxisPts;
                highp mat3x2 _1049 = yuvSyncRed(param_1);
                return _1049;
            }
            else
            {
                highp mat3x2 param_2 = yuvAxisPts;
                highp mat3x2 _1054 = yuvSyncEyeballed(param_2);
                return _1054;
            }
        }
    }
}

highp vec3 nesRealCaptureLookup(highp vec3 yBmyRmy, highp float saturation)
{
    highp mat3x2 yuvAxisPts = yuvAxisPointsSynced();
    highp float xr = yuvAxisPts[0].y * cos(yuvAxisPts[0].x);
    highp float yr = yuvAxisPts[0].y * sin(yuvAxisPts[0].x);
    highp float xg = yuvAxisPts[1].y * cos(yuvAxisPts[1].x);
    highp float yg = yuvAxisPts[1].y * sin(yuvAxisPts[1].x);
    highp float xb = yuvAxisPts[2].y * cos(yuvAxisPts[2].x);
    highp float yb = yuvAxisPts[2].y * sin(yuvAxisPts[2].x);
    highp mat3 toYBmyRmy = mat3(vec3(1.0, 0.0, 0.0), vec3(0.0, xb, xr), vec3(0.0, yb, yr));
    highp mat3 toRgb = mat3(vec3(1.0), vec3(xr, xg, xb), vec3(yr, yg, yb));
    highp vec3 YIQ = (mat3(vec3(1.0, 0.0, 0.0), vec3(0.0, -0.5, 0.866025388240814208984375), vec3(0.0, 0.866025388240814208984375, 0.5)) * inverse(toYBmyRmy)) * yBmyRmy;
    highp float whiteRed[4] = float[](0.0, 0.26171875, 0.41796875, 0.62109375);
    highp float whiteGreen[4] = float[](0.0, 0.19921875, 0.3984375, 0.5);
    highp float whiteBlue[4] = float[](0.0, 0.3203125, 0.5390625, 0.7421875);
    highp float levelSats[4] = float[](0.31311213970184326171875, 0.4338609278202056884765625, 0.4428074359893798828125, 0.18786728382110595703125);
    highp float level0Red[12] = float[](0.06640625, 0.11328125, 0.16015625, 0.30078125, 0.3203125, 0.33203125, 0.26171875, 0.12890625, 0.0, 0.0, 0.0, 0.05078125);
    highp float level0Green[12] = float[](0.0546875, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.046875, 0.08203125, 0.109375, 0.08984375, 0.04296875);
    highp float level0Blue[12] = float[](0.45703125, 0.5, 0.44140625, 0.328125, 0.0703125, 0.0, 0.0, 0.0, 0.0, 0.0, 0.12109375, 0.328125);
    highp float level1Red[12] = float[](0.1640625, 0.16796875, 0.3359375, 0.4453125, 0.5078125, 0.5, 0.4609375, 0.37109375, 0.125, 0.0, 0.0, 0.08203125);
    highp float level1Green[12] = float[](0.09375, 0.08203125, 0.0, 0.0, 0.08203125, 0.08984375, 0.14453125, 0.2265625, 0.265625, 0.2890625, 0.2734375, 0.27734375);
    highp float level1Blue[12] = float[](0.69921875, 0.76953125, 0.7265625, 0.5859375, 0.328125, 0.0, 0.0, 0.0, 0.0, 0.0, 0.22265625, 0.51171875);
    highp float level2Red[12] = float[](0.1328125, 0.265625, 0.3984375, 0.5234375, 0.56640625, 0.625, 0.55859375, 0.52734375, 0.359375, 0.21875, 0.0, 0.125);
    highp float level2Green[12] = float[](0.41015625, 0.26953125, 0.1953125, 0.203125, 0.19921875, 0.28125, 0.328125, 0.3828125, 0.37890625, 0.44140625, 0.4296875, 0.47265625);
    highp float level2Blue[12] = float[](0.80859375, 0.73046875, 0.6953125, 0.70703125, 0.58203125, 0.3359375, 0.07421875, 0.0, 0.0, 0.1484375, 0.3984375, 0.63671875);
    highp float level3Red[12] = float[](0.46875, 0.50390625, 0.5390625, 0.59765625, 0.6328125, 0.57421875, 0.609375, 0.58203125, 0.51953125, 0.4375, 0.41796875, 0.390625);
    highp float level3Green[12] = float[](0.51953125, 0.48046875, 0.48046875, 0.4765625, 0.4765625, 0.4375, 0.49609375, 0.48828125, 0.48828125, 0.4765625, 0.4765625, 0.4765625);
    highp float level3Blue[12] = float[](0.796875, 0.78125, 0.76953125, 0.8046875, 0.7265625, 0.56640625, 0.5390625, 0.4765625, 0.48046875, 0.52734375, 0.56640625, 0.6015625);
    for (int i = 0; i < 4; i++)
    {
        highp float amplitude = (_1356[i] - _1354[i]) / 2.0;
        levelSats[i] = 0.0;
        for (int j = 0; j < 12; j++)
        {
            levelSats[i] += (((2.0 * amplitude) * pow(sin(((float(j) / 12.0) * 3.1415927410125732421875) / 2.0), 2.0)) / 12.0);
        }
    }
    for (int i_1 = 1; i_1 <= 12; i_1++)
    {
        level0Red[(i_1 - 1) % 12] = (_1573[(i_1 + 0) * 3] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
        level0Green[(i_1 - 1) % 12] = (_1573[((i_1 + 0) * 3) + 1] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
        level0Blue[(i_1 - 1) % 12] = (_1573[((i_1 + 0) * 3) + 2] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
    }
    for (int i_2 = 1; i_2 <= 12; i_2++)
    {
        level1Red[(i_2 - 1) % 12] = (_1573[(i_2 + 16) * 3] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
        level1Green[(i_2 - 1) % 12] = (_1573[((i_2 + 16) * 3) + 1] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
        level1Blue[(i_2 - 1) % 12] = (_1573[((i_2 + 16) * 3) + 2] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
    }
    for (int i_3 = 1; i_3 <= 12; i_3++)
    {
        level2Red[(i_3 - 1) % 12] = (_1573[(i_3 + 32) * 3] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
        level2Green[(i_3 - 1) % 12] = (_1573[((i_3 + 32) * 3) + 1] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
        level2Blue[(i_3 - 1) % 12] = (_1573[((i_3 + 32) * 3) + 2] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
    }
    for (int i_4 = 1; i_4 <= 12; i_4++)
    {
        level3Red[(i_4 - 1) % 12] = (_1573[(i_4 + 48) * 3] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
        level3Green[(i_4 - 1) % 12] = (_1573[((i_4 + 48) * 3) + 1] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
        level3Blue[(i_4 - 1) % 12] = (_1573[((i_4 + 48) * 3) + 2] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
    }
    whiteRed[0] = (_1573[90] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
    whiteGreen[0] = (_1573[91] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
    whiteBlue[0] = (_1573[92] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
    whiteRed[1] = (_1573[0] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
    whiteGreen[1] = (_1573[1] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
    whiteBlue[1] = (_1573[2] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
    whiteRed[2] = (_1573[48] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
    whiteGreen[2] = (_1573[49] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
    whiteBlue[2] = (_1573[50] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
    whiteRed[3] = (_1573[144] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
    whiteGreen[3] = (_1573[145] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
    whiteBlue[3] = (_1573[146] - 0.3684670031070709228515625) / 0.2796500027179718017578125;
    int unsatLevelI = -1;
    highp float unsatLevelF;
    do
    {
        if (unsatLevelI == (-1))
        {
            unsatLevelI = 0;
        }
        else
        {
            unsatLevelI++;
        }
        highp float unsatYRemaining = YIQ.x - _1207[unsatLevelI];
        unsatLevelF = unsatYRemaining / (_1207[unsatLevelI + 1] - _1207[unsatLevelI]);
    } while ((unsatLevelI < 3) && (unsatLevelF > 1.0));
    highp vec3 unsaturatedColor = (vec3(whiteRed[unsatLevelI], whiteGreen[unsatLevelI], whiteBlue[unsatLevelI]) * (1.0 - unsatLevelF)) + (vec3(whiteRed[unsatLevelI + 1], whiteGreen[unsatLevelI + 1], whiteBlue[unsatLevelI + 1]) * unsatLevelF);
    int satLevelI = -1;
    highp float satLevelF;
    do
    {
        if (satLevelI < 0)
        {
            satLevelI = 0;
        }
        else
        {
            satLevelI++;
        }
        highp float satYRemaining = YIQ.x - _1233[satLevelI];
        satLevelF = satYRemaining / (_1233[satLevelI + 1] - _1233[satLevelI]);
    } while ((satLevelI < 2) && (satLevelF > 1.0));
    highp float hue = ((atan(YIQ.y, YIQ.z) / 2.0) / 3.1415927410125732421875) + 0.5;
    int floorI = -1;
    int ceilI = 0;
    highp float hueFitted = (((hue - 0.041874699294567108154296875) / 0.08264529705047607421875) + 12.0) - 3.0;
    floorI = int(floor(hueFitted) + 0.5);
    ceilI = floorI + 1;
    highp float partI = hueFitted - float(floorI);
    while (floorI >= 12)
    {
        floorI -= 12;
    }
    while (ceilI >= 12)
    {
        ceilI -= 12;
    }
    highp vec3 floorLow;
    highp vec3 ceilLow;
    highp vec3 floorHigh;
    highp vec3 ceilHigh;
    switch (satLevelI)
    {
        case 0:
        {
            floorLow = vec3(level0Red[floorI], level0Green[floorI], level0Blue[floorI]);
            ceilLow = vec3(level0Red[ceilI], level0Green[ceilI], level0Blue[ceilI]);
            floorHigh = vec3(level1Red[floorI], level1Green[floorI], level1Blue[floorI]);
            ceilHigh = vec3(level1Red[ceilI], level1Green[ceilI], level1Blue[ceilI]);
            break;
        }
        case 1:
        {
            floorLow = vec3(level1Red[floorI], level1Green[floorI], level1Blue[floorI]);
            ceilLow = vec3(level1Red[ceilI], level1Green[ceilI], level1Blue[ceilI]);
            floorHigh = vec3(level2Red[floorI], level2Green[floorI], level2Blue[floorI]);
            ceilHigh = vec3(level2Red[ceilI], level2Green[ceilI], level2Blue[ceilI]);
            break;
        }
        case 2:
        {
            floorLow = vec3(level2Red[floorI], level2Green[floorI], level2Blue[floorI]);
            ceilLow = vec3(level2Red[ceilI], level2Green[ceilI], level2Blue[ceilI]);
            floorHigh = vec3(level3Red[floorI], level3Green[floorI], level3Blue[floorI]);
            ceilHigh = vec3(level3Red[ceilI], level3Green[ceilI], level3Blue[ceilI]);
            break;
        }
    }
    highp vec3 saturatedLow = floorLow + ((ceilLow - floorLow) * partI);
    highp vec3 saturatedHigh = floorHigh + ((ceilHigh - floorHigh) * partI);
    highp float expectedSaturationRaw;
    highp vec3 saturatedColor;
    if ((satLevelI == 0) && (satLevelF < 0.0))
    {
        expectedSaturationRaw = levelSats[0];
        saturatedColor = saturatedLow + (vec3(whiteRed[1] - whiteRed[0], whiteGreen[1] - whiteGreen[0], whiteBlue[1] - whiteBlue[0]) * ((YIQ.x - _1233[0]) / (_1207[1] - _1207[0])));
    }
    else
    {
        if ((satLevelI == 2) && (satLevelF > 1.0))
        {
            expectedSaturationRaw = levelSats[3];
            saturatedColor = saturatedHigh + (vec3(whiteRed[3] - whiteRed[2], whiteGreen[3] - whiteGreen[2], whiteBlue[3] - whiteBlue[2]) * ((YIQ.x - _1233[3]) / (_1207[3] - _1207[2])));
        }
        else
        {
            saturatedColor = saturatedLow + ((saturatedHigh - saturatedLow) * satLevelF);
            expectedSaturationRaw = levelSats[satLevelI] + (satLevelF * (levelSats[satLevelI + 1] - levelSats[satLevelI]));
        }
    }
    highp float saturationRaw = sqrt((YIQ.y * YIQ.y) + (YIQ.z * YIQ.z));
    highp float saturationNorm = saturationRaw / expectedSaturationRaw;
    highp vec3 RGB = unsaturatedColor + ((saturatedColor - unsaturatedColor) * saturationNorm);
    return ((toRgb * mat3(vec3(1.0, 0.0, 0.0), vec3(0.0, saturation, 0.0), vec3(0.0, 0.0, saturation))) * mat3(vec3(0.2125999927520751953125, -0.099909998476505279541015625, 0.6150000095367431640625), vec3(0.715200006961822509765625, -0.3360899984836578369140625, -0.558610022068023681640625), vec3(0.072200000286102294921875, 0.43599998950958251953125, -0.0563899986445903778076171875))) * RGB;
}

highp mat3 YBmyRmyToRGBMatrix()
{
    highp mat3x2 yuvAxisPts = yuvAxisPointsSynced();
    highp float xr = yuvAxisPts[0].y * cos(yuvAxisPts[0].x);
    highp float yr = yuvAxisPts[0].y * sin(yuvAxisPts[0].x);
    highp float xg = yuvAxisPts[1].y * cos(yuvAxisPts[1].x);
    highp float yg = yuvAxisPts[1].y * sin(yuvAxisPts[1].x);
    highp float xb = yuvAxisPts[2].y * cos(yuvAxisPts[2].x);
    highp float yb = yuvAxisPts[2].y * sin(yuvAxisPts[2].x);
    highp mat3 toRgb = mat3(vec3(1.0), vec3(xr, xg, xb), vec3(yr, yg, yb));
    highp mat3 toYBmyRmy = mat3(vec3(1.0, 0.0, 0.0), vec3(0.0, xb, xr), vec3(0.0, yb, yr));
    return toRgb * inverse(toYBmyRmy);
}

highp float EOTF_1886a_inverse_max(highp float bl, highp float brightness, highp float contrast)
{
    highp float b = pow(bl, 0.4166666567325592041015625);
    highp float a = 6.81292057037353515625 - b;
    b = ((brightness * 100.0) / 250.0) + (b / a);
    a = contrast;
    highp float Lw = 1.0 * a;
    highp float Lb = min(b * a, 0.3499999940395355224609375);
    highp float k = Lw / pow(1.0 + Lb, 2.599999904632568359375);
    highp float sl = k * pow(0.3499999940395355224609375 + Lb, -0.4000000059604644775390625);
    highp float bc = 0.00446395017206668853759765625 * pow(bl, 1.234859943389892578125);
    highp float color = 1.0;
    color = pow(color, 1.0 / (1.0 - (0.00843282975256443023681640625 * pow(bl, 1.22743999958038330078125))));
    color = (color / (1.0 / (1.0 - bc))) + bc;
    color = pow(color / k, 0.3846153914928436279296875) - Lb;
    return color;
}

highp float EOTF_1886a_default_inverse_max(highp float brightness, highp float contrast)
{
    highp float Vc = 0.3499999940395355224609375;
    highp float a1 = 2.599999904632568359375;
    highp float a2 = 3.0;
    highp float Lw = contrast;
    highp float V = 1.0;
    highp float b = brightness;
    highp float k = Lw / pow(1.0 + b, a1);
    return pow(1.0 / k, 1.0 / a1) - b;
}

highp float gammaInverseMaxPickable()
{
    if (global.pn_gamma_type < 0.5)
    {
        highp float param = (-(100000.0 * log((72981.0 - (500000.0 / (3.0 * max(2.2999999523162841796875, global.pn_g_CRT_l)))) / 9058.0))) / 945461.0;
        highp float param_1 = global.pn_knob_brightness;
        highp float param_2 = global.pn_knob_contrast;
        return 1.0 / EOTF_1886a_inverse_max(param, param_1, param_2);
    }
    else
    {
        if (global.pn_gamma_type < 1.5)
        {
            highp float param_3 = global.pn_knob_brightness;
            highp float param_4 = global.pn_knob_contrast;
            return 1.0 / EOTF_1886a_default_inverse_max(param_3, param_4);
        }
        else
        {
            if (global.pn_gamma_type < 2.5)
            {
                return pow(global.pn_knob_contrast, 1.0 / global.pn_power_gamma);
            }
            else
            {
                highp float contr = (1.05499994754791259765625 * pow(global.pn_knob_contrast, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                return 1.0 / (((1.0 + global.pn_knob_brightness) / contr) - global.pn_knob_brightness);
            }
        }
    }
}

void main()
{
    highp float y = texture(Source, vTexCoord).x;
    highp vec2 rmybmy;
    if (global.pn_connection_type < 1.5)
    {
        highp float param = global.pn_demodulator_uv_filter_type;
        rmybmy = uvFilterPickable(param);
    }
    else
    {
        rmybmy = texture(Source, vTexCoord).yz;
    }
    bool _2500 = global.pn_nes_enable > 0.5;
    bool _2507;
    if (_2500)
    {
        _2507 = global.pn_nes_real_capture > 0.5;
    }
    else
    {
        _2507 = _2500;
    }
    highp vec3 rgb;
    if (_2507)
    {
        highp vec3 param_1 = vec3(y, rmybmy);
        highp float param_2 = global.pn_knob_saturation;
        rgb = nesRealCaptureLookup(param_1, param_2);
    }
    else
    {
        rgb = YBmyRmyToRGBMatrix() * vec3(y, rmybmy * global.pn_knob_saturation);
    }
    rgb = (rgb + vec3(global.pn_knob_brightness)) / vec3(1.0 + global.pn_knob_brightness);
    rgb *= gammaInverseMaxPickable();
    if (global.pn_rgb_smear_enable > 0.5)
    {
        rgb = min(vec3(global.pn_rgb_smear_clamp), rgb);
    }
    FragColor = vec4(rgb, 1.0);
}

