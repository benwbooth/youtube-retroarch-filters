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

struct UBO
{
    mat4 MVP;
    float DISPLAY_BIAS_R;
    float DISPLAY_BIAS_G;
    float DISPLAY_BIAS_B;
    float DISPLAY_GAIN_R;
    float DISPLAY_GAIN_G;
    float DISPLAY_GAIN_B;
    float SYS_CUTOFF_ATTEN_R;
    float SYS_CUTOFF_ATTEN_G;
    float SYS_CUTOFF_ATTEN_B;
    float DISPLAY_CUTOFF_ATTEN_R;
    float DISPLAY_CUTOFF_ATTEN_G;
    float DISPLAY_CUTOFF_ATTEN_B;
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
    float H_FREQ;
    float H_BLANK_FUZZ;
    float SYS_BANDWIDTH_R;
    float SYS_BANDWIDTH_G;
    float SYS_BANDWIDTH_B;
    float DISPLAY_BANDLIMIT_R;
    float DISPLAY_BANDLIMIT_G;
    float DISPLAY_BANDLIMIT_B;
    float USER_BLUE_ONLY;
};

uniform Push config;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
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
out vec3 sigma;
out vec3 gain;
out vec3 bias;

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
    float sigma_1 = sqrt(factor) / (6.283185482025146484375 * f_c);
    return sigma_1;
}

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    uint param = config.FrameCount;
    vec2 param_1 = vTexCoord;
    vec2 param_2 = config.OriginalSize.xy;
    vec2 param_3 = config.OutputSize.xy;
    float param_4 = config.FrameHSize.x;
    float param_5 = config.OriginalFPS;
    float param_6 = config.SC_FREQ_MODE;
    float param_7 = config.SC_FREQ;
    float param_8 = config.PIXEL_CLOCK;
    float param_9 = config.PIXEL_CLOCK_MODE;
    float param_10 = config.H_FREQ_MODE;
    float param_11 = config.H_FREQ;
    float param_12 = config.V_FREQ_MODE;
    float param_13 = config.V_FREQ;
    float param_14 = config.H_BLANK_FUZZ;
    float param_15 = config.SHORTEN_ODD_FIELD_TIME;
    TimebaseConfig _723 = compute_timebase(param, param_1, param_2, param_3, param_4, param_5, param_6, param_7, param_8, param_9, param_10, param_11, param_12, param_13, param_14, param_15);
    tb_field = _723.field;
    tb_field_phase = _723.field_phase;
    tb_h_freq_hz = _723.h_freq_hz;
    tb_sc_freq_hz = _723.sc_freq_hz;
    tb_pixel_time = _723.pixel_time;
    tb_pixel_time_px = _723.pixel_time_px;
    tb_h_pixels = _723.h_pixels;
    tb_v_lines_per_field = _723.v_lines_per_field;
    tb_v_lines_per_frame = _723.v_lines_per_frame;
    tb_is_interlaced = _723.is_interlaced;
    TimebaseConfig param_16 = TimebaseConfig(tb_field, tb_field_phase, tb_h_freq_hz, tb_sc_freq_hz, tb_pixel_time, tb_pixel_time_px, tb_h_pixels, tb_v_lines_per_field, tb_v_lines_per_frame, tb_is_interlaced);
    float param_17 = config.SYS_BANDWIDTH_R;
    float param_18 = global.SYS_CUTOFF_ATTEN_R;
    vec3 sigma_sys;
    sigma_sys.x = sigma_tb(param_16, param_17, param_18);
    TimebaseConfig param_19 = TimebaseConfig(tb_field, tb_field_phase, tb_h_freq_hz, tb_sc_freq_hz, tb_pixel_time, tb_pixel_time_px, tb_h_pixels, tb_v_lines_per_field, tb_v_lines_per_frame, tb_is_interlaced);
    float param_20 = config.SYS_BANDWIDTH_G;
    float param_21 = global.SYS_CUTOFF_ATTEN_G;
    sigma_sys.y = sigma_tb(param_19, param_20, param_21);
    TimebaseConfig param_22 = TimebaseConfig(tb_field, tb_field_phase, tb_h_freq_hz, tb_sc_freq_hz, tb_pixel_time, tb_pixel_time_px, tb_h_pixels, tb_v_lines_per_field, tb_v_lines_per_frame, tb_is_interlaced);
    float param_23 = config.SYS_BANDWIDTH_B;
    float param_24 = global.SYS_CUTOFF_ATTEN_B;
    sigma_sys.z = sigma_tb(param_22, param_23, param_24);
    TimebaseConfig param_25 = TimebaseConfig(tb_field, tb_field_phase, tb_h_freq_hz, tb_sc_freq_hz, tb_pixel_time, tb_pixel_time_px, tb_h_pixels, tb_v_lines_per_field, tb_v_lines_per_frame, tb_is_interlaced);
    float param_26 = config.DISPLAY_BANDLIMIT_R;
    float param_27 = global.DISPLAY_CUTOFF_ATTEN_R;
    vec3 sigma_disp;
    sigma_disp.x = sigma_tb(param_25, param_26, param_27);
    TimebaseConfig param_28 = TimebaseConfig(tb_field, tb_field_phase, tb_h_freq_hz, tb_sc_freq_hz, tb_pixel_time, tb_pixel_time_px, tb_h_pixels, tb_v_lines_per_field, tb_v_lines_per_frame, tb_is_interlaced);
    float param_29 = config.DISPLAY_BANDLIMIT_G;
    float param_30 = global.DISPLAY_CUTOFF_ATTEN_G;
    sigma_disp.y = sigma_tb(param_28, param_29, param_30);
    TimebaseConfig param_31 = TimebaseConfig(tb_field, tb_field_phase, tb_h_freq_hz, tb_sc_freq_hz, tb_pixel_time, tb_pixel_time_px, tb_h_pixels, tb_v_lines_per_field, tb_v_lines_per_frame, tb_is_interlaced);
    float param_32 = config.DISPLAY_BANDLIMIT_B;
    float param_33 = global.DISPLAY_CUTOFF_ATTEN_B;
    sigma_disp.z = sigma_tb(param_31, param_32, param_33);
    sigma = sqrt((sigma_sys * sigma_sys) + (sigma_disp * sigma_disp));
    gain = vec3(pow(10.0, global.DISPLAY_GAIN_R / 20.0), pow(10.0, global.DISPLAY_GAIN_G / 20.0), pow(10.0, global.DISPLAY_GAIN_B / 20.0));
    bias = vec3(global.DISPLAY_BIAS_R * 0.00999999977648258209228515625, global.DISPLAY_BIAS_G * 0.00999999977648258209228515625, global.DISPLAY_BIAS_B * 0.00999999977648258209228515625);
}

