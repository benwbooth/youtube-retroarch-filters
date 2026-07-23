#version 300 es
precision highp float;
precision highp int;

const float _2434[4] = float[](0.13959391415119171142578125, 0.335025370121002197265625, 0.65228426456451416015625, 0.860406100749969482421875);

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
                    highp mat3x2 _2075 = yuvSyncAvg(param);
                    yuvAxisPts = _2075;
                    hue = -3.0;
                    sat = 0.89999997615814208984375;
                }
                else
                {
                    if (global.pn_demodulator_std < 5.5)
                    {
                        highp mat3x2 param_1 = yuvAxisPts;
                        highp mat3x2 _2086 = yuvSyncAvg(param_1);
                        yuvAxisPts = _2086;
                        hue = -5.0;
                        sat = 0.89999997615814208984375;
                    }
                    else
                    {
                        if (global.pn_demodulator_std < 6.5)
                        {
                            highp mat3x2 param_2 = yuvAxisPts;
                            highp mat3x2 _2096 = yuvSyncAvg(param_2);
                            yuvAxisPts = _2096;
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
    bool _2147 = global.pn_demodulator_std < 1.5;
    bool _2155;
    if (!_2147)
    {
        _2155 = global.pn_demodulator_std_defaults < (-0.5);
    }
    else
    {
        _2155 = _2147;
    }
    if (_2155)
    {
        return yuvAxisPts;
    }
    else
    {
        if (global.pn_demodulator_std_defaults < 0.5)
        {
            highp mat3x2 param = yuvAxisPts;
            highp mat3x2 _2168 = yuvSyncAvg(param);
            return _2168;
        }
        else
        {
            if (global.pn_demodulator_std_defaults < 1.5)
            {
                highp mat3x2 param_1 = yuvAxisPts;
                highp mat3x2 _2178 = yuvSyncRed(param_1);
                return _2178;
            }
            else
            {
                highp mat3x2 param_2 = yuvAxisPts;
                highp mat3x2 _2183 = yuvSyncEyeballed(param_2);
                return _2183;
            }
        }
    }
}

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

highp vec2 realPixelCoord()
{
    highp vec4 sizes = getSizes();
    highp vec2 sizeUncropped = sizes.xy;
    highp vec2 sizeCropped = sizes.zw;
    highp vec2 pixelCoord = (vTexCoord * sizeCropped) + ((sizeUncropped - sizeCropped) / vec2(2.0));
    pixelCoord.y = floor(pixelCoord.y + 0.00999999977648258209228515625);
    return pixelCoord;
}

int getPhaseIntNES(int yOff)
{
    highp vec2 pixelCoord = realPixelCoord();
    return int(((0.100000001490116119384765625 + (8.0 * pixelCoord.x)) + (4.0 * (pixelCoord.y + float(yOff)))) + float(4 * (int(float(params.FrameCount) + 0.100000001490116119384765625) % int(2.099999904632568359375 + global.pn_nes_phase_mod))));
}

highp float getPhase(int yOff)
{
    if (global.pn_nes_enable > 0.5)
    {
        int param = yOff;
        int p = getPhaseIntNES(param);
        return (6.283185482025146484375 * float(p + 3)) / 12.0;
    }
    else
    {
        highp vec2 pixelCoord = realPixelCoord();
        highp float realOffX = pixelCoord.x / getSizes().x;
        uint _368;
        if (global.pn_color_screen_offset_modulo < 1.5)
        {
            _368 = params.FrameCount;
        }
        else
        {
            _368 = params.FrameCount % uint(int(global.pn_color_screen_offset_modulo + 0.5));
        }
        return 6.283185482025146484375 * (((((realOffX * global.pn_scanline_dur) * global.pn_color_freq) + global.pn_color_init_offset) + (global.pn_color_line_offset * (pixelCoord.y + float(yOff)))) + (float(_368) * global.pn_color_screen_offset));
    }
}

highp float getPhase()
{
    int param = 0;
    return getPhase(param);
}

highp float getFreqFactor()
{
    if (global.pn_nes_enable > 0.5)
    {
        return 0.14608405530452728271484375;
    }
    else
    {
        return (((global.pn_scanline_dur / getSizes().x) / global.pn_signal_res) * 2.0) * 3.1415927410125732421875;
    }
}

highp float sinc(highp float x)
{
    if (x == 0.0)
    {
        return 1.0;
    }
    else
    {
        return sin(x) / x;
    }
}

highp float blackman(int samplePos, int width)
{
    return (0.4199999868869781494140625 - (0.5 * cos((6.283185482025146484375 * float(samplePos)) / float(width)))) + (0.07999999821186065673828125 * cos((12.56637096405029296875 * float(samplePos)) / float(width)));
}

highp vec4 lowpass(highp float halfWidth, highp float level)
{
    highp float freqFactor = getFreqFactor();
    highp float levelFixed = level * freqFactor;
    int halfWidthInt = int(floor((halfWidth * (global.pn_signal_res * (((((getSizes().x / 320.0) * 47.700000762939453125) / global.pn_scanline_dur) * 3.579545497894287109375) / global.pn_color_freq))) + 0.5));
    highp float totalMax = 0.0;
    highp vec4 lowPassed = vec4(0.0);
    int _510 = -halfWidthInt;
    for (int i = _510; i <= halfWidthInt; i++)
    {
        highp vec4 samp = texture(Source, vTexCoord + vec2(float(i) * params.OutputSize.z, 0.0));
        highp float param = levelFixed * float(i);
        int param_1 = i + halfWidthInt;
        int param_2 = halfWidthInt * 2;
        highp float factor = (levelFixed * sinc(param)) * blackman(param_1, param_2);
        totalMax += factor;
        lowPassed += (samp * factor);
    }
    return lowPassed / vec4(totalMax);
}

highp vec4 lowpassGaussian(highp float sigma, highp float radius)
{
    highp float SIGMA_H = sigma * (global.pn_signal_res * (((((getSizes().x / 320.0) * 47.700000762939453125) / global.pn_scanline_dur) * 3.579545497894287109375) / global.pn_color_freq));
    highp float _604 = radius * (global.pn_signal_res * (((((getSizes().x / 320.0) * 47.700000762939453125) / global.pn_scanline_dur) * 3.579545497894287109375) / global.pn_color_freq));
    highp float invsqrsigma = 1.0 / ((2.0 * SIGMA_H) * SIGMA_H);
    highp float f = fract(params.OutputSize.x * vTexCoord.x);
    f = 0.5 - f;
    highp vec2 tex = (floor(params.OutputSize.xy * vTexCoord) * params.OutputSize.zw) + (params.OutputSize.zw * 0.5);
    highp vec4 color = vec4(0.0);
    highp vec2 dx = vec2(params.OutputSize.z, 0.0);
    highp vec4 baseTex = texture(Source, tex);
    highp float wsum = 0.0;
    highp float _649 = -_604;
    highp float SIZEH = _604;
    highp float n = _649;
    do
    {
        highp vec4 pixel = texture(Source, tex + (dx * n));
        highp float w = exp((-pow(n + f, 2.0)) * invsqrsigma);
        color += (pixel * w);
        wsum += w;
        n += 1.0;
    } while (n <= SIZEH);
    color /= vec4(wsum);
    return color;
}

highp float d(highp float x, highp float b)
{
    return (3.1415927410125732421875 * b) * min(abs(x) + 0.5, 1.0 / b);
}

highp float e(highp float x, highp float b)
{
    return (3.1415927410125732421875 * b) * min(max(abs(x) - 0.5, (-1.0) / b), 1.0 / b);
}

highp vec4 lowpassGTU(highp float signalRes)
{
    highp float offset = fract((vTexCoord.x * params.OutputSize.x) - 0.5);
    highp float _729;
    if (global.pn_nes_enable < 0.5)
    {
        _729 = params.OutputSize.x * (((((getSizes().x / 320.0) * 47.700000762939453125) / global.pn_scanline_dur) * 3.579545497894287109375) / global.pn_color_freq);
    }
    else
    {
        _729 = getSizes().x * global.pn_signal_res;
    }
    highp float range = ceil(0.5 + (_729 / signalRes));
    highp float _762;
    if (global.pn_nes_enable < 0.5)
    {
        _762 = params.OutputSize.z / (((((getSizes().x / 320.0) * 47.700000762939453125) / global.pn_scanline_dur) * 3.579545497894287109375) / global.pn_color_freq);
    }
    else
    {
        _762 = (1.0 / getSizes().x) / global.pn_signal_res;
    }
    highp float Y = signalRes * _762;
    highp vec4 combined = vec4(0.0);
    highp float _791 = 1.0 - range;
    for (highp float i = _791; i < (range + 1.0); i += 1.0)
    {
        highp float X = offset - i;
        highp vec4 c = texture(Source, vec2(vTexCoord.x - (X * params.OutputSize.z), vTexCoord.y));
        highp float param = X;
        highp float param_1 = Y;
        highp float param_2 = X;
        highp float param_3 = Y;
        highp float param_4 = X;
        highp float param_5 = Y;
        highp float param_6 = X;
        highp float param_7 = Y;
        c *= ((((d(param, param_1) + sin(d(param_2, param_3))) - e(param_4, param_5)) - sin(e(param_6, param_7))) / 6.283185482025146484375);
        combined += c;
    }
    return combined;
}

highp vec4 lowpassFullPhase(highp float width)
{
    highp float _904;
    if (global.pn_nes_enable < 0.5)
    {
        _904 = ((getSizes().x * global.pn_signal_res) / global.pn_scanline_dur) / global.pn_color_freq;
    }
    else
    {
        _904 = 12.0;
    }
    highp float wavelength = _904;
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

highp vec4 twoPointCombLuma()
{
    highp float halfPhase;
    if (global.pn_nes_enable > 0.5)
    {
        halfPhase = 6.0 * params.OutputSize.z;
    }
    else
    {
        halfPhase = ceil((((getSizes().x * global.pn_signal_res) / global.pn_scanline_dur) / global.pn_color_freq) / 2.0) * params.OutputSize.z;
    }
    return (texture(Source, vTexCoord + vec2(halfPhase / 2.0, 0.0)) + texture(Source, vTexCoord - vec2(halfPhase / 2.0, 0.0))) / vec4(2.0);
}

highp vec4 twoLineComb(bool chroma)
{
    highp float _978;
    if (global.pn_nes_enable < 0.5)
    {
        _978 = ((getSizes().x * global.pn_signal_res) / global.pn_scanline_dur) / global.pn_color_freq;
    }
    else
    {
        _978 = 12.0;
    }
    highp float wavelength = _978;
    highp float thisOffset = mod((getPhase() / 2.0) / 3.1415927410125732421875, 1.0);
    int param = -1;
    highp float prevOffset = mod(((getPhase(param) / 2.0) / 3.1415927410125732421875) + 0.5, 1.0);
    highp float diff = mod((thisOffset - prevOffset) + 0.5, 1.0) - 0.5;
    highp vec4 thisLuma = texture(Source, vTexCoord);
    highp vec4 prevLuma = texture(Source, vTexCoord + (params.OutputSize.zw * vec2(diff * wavelength, -0.999000012874603271484375)));
    return (thisLuma + (prevLuma * float(chroma ? (-1) : 1))) / vec4(2.0);
}

highp vec4 threeLineComb(bool chroma)
{
    highp float _1047;
    if (global.pn_nes_enable < 0.5)
    {
        _1047 = ((getSizes().x * global.pn_signal_res) / global.pn_scanline_dur) / global.pn_color_freq;
    }
    else
    {
        _1047 = 12.0;
    }
    highp float wavelength = _1047;
    highp float thisOffset = mod((getPhase() / 2.0) / 3.1415927410125732421875, 1.0);
    int param = -1;
    highp float prevOffset = mod(((getPhase(param) / 2.0) / 3.1415927410125732421875) + 0.5, 1.0);
    int param_1 = 1;
    highp float nextOffset = mod(((getPhase(param_1) / 2.0) / 3.1415927410125732421875) + 0.5, 1.0);
    highp float diffPrev = mod((thisOffset - prevOffset) + 0.5, 1.0) - 0.5;
    highp float diffNext = mod((thisOffset - nextOffset) + 0.5, 1.0) - 0.5;
    highp vec4 thisLuma = texture(Source, vTexCoord);
    highp vec4 prevLuma = texture(Source, vTexCoord + (params.OutputSize.zw * vec2(diffPrev * wavelength, -0.999000012874603271484375)));
    highp vec4 nextLuma = texture(Source, vTexCoord + (params.OutputSize.zw * vec2(diffNext * wavelength, 0.999000012874603271484375)));
    return (thisLuma + (((prevLuma + nextLuma) / vec4(2.0)) * float(chroma ? (-1) : 1))) / vec4(2.0);
}

highp vec4 lowpassPickable(highp float type, highp float halfWidth, highp float level, highp float gaussSigma, highp float gaussRadius, highp float signalRes)
{
    if (type < (-0.5))
    {
        return texture(Source, vTexCoord);
    }
    else
    {
        if (type < 0.5)
        {
            highp float param = halfWidth;
            highp float param_1 = level;
            return lowpass(param, param_1);
        }
        else
        {
            if (type < 1.5)
            {
                highp float param_2 = gaussSigma;
                highp float param_3 = gaussRadius;
                return lowpassGaussian(param_2, param_3);
            }
            else
            {
                if (type < 2.5)
                {
                    highp float param_4 = signalRes;
                    return lowpassGTU(param_4);
                }
                else
                {
                    if (type < 3.5)
                    {
                        highp float param_5 = 1.0;
                        return lowpassFullPhase(param_5);
                    }
                    else
                    {
                        if (type < 4.5)
                        {
                            return twoPointCombLuma();
                        }
                        else
                        {
                            if (type < 5.5)
                            {
                                bool param_6 = false;
                                return twoLineComb(param_6);
                            }
                            else
                            {
                                bool param_7 = false;
                                return threeLineComb(param_7);
                            }
                        }
                    }
                }
            }
        }
    }
}

highp float getBurstRate()
{
    if (global.pn_nes_enable > 0.5)
    {
        return 0.52359879016876220703125;
    }
    else
    {
        return (((6.283185482025146484375 / global.pn_signal_res) / getSizes().x) * global.pn_scanline_dur) * global.pn_color_freq;
    }
}

highp vec4 bandpass(highp float halfWidth, highp float levelLo, highp float levelHi)
{
    highp float freqFactor = getFreqFactor();
    highp float levelFixedLo = levelLo * freqFactor;
    highp float levelFixedHi = levelHi * freqFactor;
    int halfWidthInt = int(floor((halfWidth * (global.pn_signal_res * (((((getSizes().x / 320.0) * 47.700000762939453125) / global.pn_scanline_dur) * 3.579545497894287109375) / global.pn_color_freq))) + 0.5));
    highp float burstRate = getBurstRate();
    highp vec4 bandPassed = vec4(0.0);
    highp float maxSum = 0.0;
    int _1251 = -halfWidthInt;
    for (int i = _1251; i <= halfWidthInt; i++)
    {
        highp vec4 samp = texture(Source, vTexCoord + vec2(float(i) * params.OutputSize.z, 0.0));
        int param = i + halfWidthInt;
        int param_1 = halfWidthInt * 2;
        highp float window = blackman(param, param_1);
        highp float param_2 = levelFixedLo * float(i);
        highp float factorLo = levelFixedLo * sinc(param_2);
        highp float param_3 = levelFixedHi * float(i);
        highp float factorHi = levelFixedHi * sinc(param_3);
        highp float factor = factorHi - factorLo;
        bandPassed += (samp * (window * factor));
        maxSum += ((window * factor) * cos(burstRate * float(i)));
    }
    return bandPassed / vec4(maxSum);
}

highp vec4 twoPointCombChroma()
{
    highp float halfPhase;
    if (global.pn_nes_enable < 0.5)
    {
        halfPhase = ((params.OutputSize.z * global.pn_signal_res) / 2.0) / ((global.pn_scanline_dur * global.pn_color_freq) / getSizes().x);
    }
    else
    {
        halfPhase = params.OutputSize.z * 6.0;
    }
    return (texture(Source, vTexCoord + vec2(halfPhase / 2.0, 0.0)) - texture(Source, vTexCoord - vec2(halfPhase / 2.0, 0.0))) / vec4(2.0);
}

highp vec4 bandpassPickable(highp float type, highp float halfWidth, highp float level, highp float levelDiff)
{
    if (type < (-0.5))
    {
        return texture(Source, vTexCoord);
    }
    else
    {
        if (type < 0.5)
        {
            highp float param = halfWidth;
            highp float param_1 = level;
            highp float param_2 = levelDiff;
            return bandpass(param, param_1, param_2);
        }
        else
        {
            if (type < 1.5)
            {
                return twoPointCombChroma();
            }
            else
            {
                if (type < 2.5)
                {
                    bool param_3 = true;
                    return twoLineComb(param_3);
                }
                else
                {
                    bool param_4 = true;
                    return threeLineComb(param_4);
                }
            }
        }
    }
}

highp vec2 uvDemodPickable(highp float type, highp float chroma, highp float phase, highp float tint)
{
    highp mat3x2 axes = yuvAxisPointsSynced();
    if ((type < 0.5) || (type > 1.5))
    {
        return vec2(axes[2].y * sin((phase + axes[2].x) + tint), axes[0].y * sin((phase + axes[0].x) + tint)) * (2.0 * chroma);
    }
    else
    {
        return vec2(axes[2].y * sin(((phase + 1.57079637050628662109375) + axes[2].x) + tint), axes[0].y * sin(((phase + 1.57079637050628662109375) + axes[0].x) + tint)) * (2.0 * chroma);
    }
}

void main()
{
    if (global.pn_connection_type > 1.5)
    {
        highp mat3x2 yuvAxisPts = yuvAxisPointsSynced();
        highp float xr = yuvAxisPts[0].y * cos(yuvAxisPts[0].x);
        highp float yr = yuvAxisPts[0].y * sin(yuvAxisPts[0].x);
        highp float xg = yuvAxisPts[1].y * cos(yuvAxisPts[1].x);
        highp float yg = yuvAxisPts[1].y * sin(yuvAxisPts[1].x);
        highp float xb = yuvAxisPts[2].y * cos(yuvAxisPts[2].x);
        highp float yb = yuvAxisPts[2].y * sin(yuvAxisPts[2].x);
        highp mat3 toYBmyRmy = mat3(vec3(1.0, 0.0, 0.0), vec3(0.0, xb, xr), vec3(0.0, yb, yr));
        FragColor = vec4(toYBmyRmy * texture(Source, vTexCoord).xyz, 1.0);
    }
    else
    {
        highp float luma = 0.0;
        highp float chroma = 0.0;
        highp float phase = getPhase();
        if (global.pn_connection_type < 0.5)
        {
            highp float param = global.pn_demodulator_luma_filter_type;
            highp float param_1 = global.pn_demodulator_luma_filter_width;
            highp float param_2 = global.pn_demodulator_luma_filter_level;
            highp float param_3 = global.pn_demodulator_luma_radius;
            highp float param_4 = global.pn_demodulator_luma_sigma;
            highp float param_5 = global.pn_demodulator_luma_res;
            luma += lowpassPickable(param, param_1, param_2, param_3, param_4, param_5).x;
            highp float param_6 = global.pn_demodulator_chroma_filter_type;
            highp float param_7 = global.pn_demodulator_chroma_filter_width;
            highp float param_8 = global.pn_demodulator_chroma_filter_level;
            highp float param_9 = global.pn_demodulator_chroma_filter_level_diff;
            chroma += bandpassPickable(param_6, param_7, param_8, param_9).x;
        }
        else
        {
            highp vec2 sig = texture(Source, vTexCoord).xy;
            luma = sig.y;
            chroma = sig.x;
        }
        if (global.pn_nes_enable < 0.5)
        {
            luma *= global.pn_color_amplitude;
        }
        highp float tint = (global.pn_knob_tint * 3.1415927410125732421875) / 180.0;
        bool _2407 = global.pn_nes_enable > 0.5;
        bool _2414;
        if (_2407)
        {
            _2414 = global.pn_nes_real_capture < 0.5;
        }
        else
        {
            _2414 = _2407;
        }
        if (_2414)
        {
            highp float nesAmp = 0.24090908467769622802734375;
            highp float stdAmp = 0.181818187236785888671875;
            chroma *= (stdAmp / nesAmp);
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
                highp float satYRemaining = luma - _2434[satLevelI];
                satLevelF = satYRemaining / (_2434[satLevelI + 1] - _2434[satLevelI]);
            } while ((satLevelI < 2) && (satLevelF > 1.0));
            highp float skew;
            if (global.pn_nes_hue_skew < 0.5)
            {
                skew = -0.08726646006107330322265625;
            }
            else
            {
                skew = -0.043633230030536651611328125;
            }
            tint += ((3.0 - (float(satLevelI) + satLevelF)) * skew);
        }
        highp float param_10 = global.pn_demodulator_chroma_filter_type;
        highp float param_11 = chroma;
        highp float param_12 = phase;
        highp float param_13 = tint;
        highp vec2 bmyRmy = uvDemodPickable(param_10, param_11, param_12, param_13);
        FragColor = vec4(luma, bmyRmy, 1.0);
    }
}

