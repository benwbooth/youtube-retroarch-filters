#version 300 es

struct FrameGeometry
{
    float h_pixels;
    float v_lines_per_field;
    float v_lines_per_frame;
    float is_interlaced;
    float field;
};

struct UBO
{
    mat4 MVP;
    float H_FREQ;
    float H_BLANK_FUZZ;
    float S_CORRECTION_H;
    float S_CORRECTION_V;
    float ASPECT;
    uint FrameCount;
    float H_FREQ_MODE;
    float OriginalFPS;
    float PIXEL_CLOCK;
    float PIXEL_CLOCK_MODE;
    float SC_FREQ;
    float SC_FREQ_MODE;
    float V_FREQ;
    float V_FREQ_MODE;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    vec4 FrameHSize;
    vec4 FrameVSize;
    float OriginalAspect;
    float BEAM_FOCUS;
    float CORNER_CORRECTION;
    float DEFLECTION_ANGLE;
    float MAGNETIC_CORRECTION;
    float TRAPEZOIDAL_CORRECTION;
    float UNDERSCAN;
    float USER_H_POS;
    float USER_H_SIZE;
    float USER_UNDERSCAN_TOGGLE;
    float USER_V_POS;
    float USER_V_SIZE;
};

uniform Push config;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float maskAR;
out float geom_h_pixels;
out float geom_v_lines_per_field;
out float geom_v_lines_per_frame;
out float geom_is_interlaced;
out float geom_field;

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

FrameGeometry compute_frame_geometry(uint frame_count, vec2 original_size, float core_refresh_hz, float sc_freq_mode, float sc_freq_custom_mhz, float pixel_clock_mhz, float pixel_clock_mode, float h_freq_mode, float h_freq_custom_khz, float v_freq_mode, float custom_v_freq, float h_blank_fuzz)
{
    FrameGeometry geom;
    geom.field = float(frame_count % 12u);
    float param = sc_freq_mode;
    float param_1 = sc_freq_custom_mhz;
    float param_2 = core_refresh_hz;
    float param_3;
    int param_4;
    compute_subcarrier_freq(param, param_1, param_2, param_3, param_4);
    float sc_freq_hz = param_3;
    int standard = param_4;
    float param_5 = pixel_clock_mode;
    float param_6 = pixel_clock_mhz;
    float param_7 = sc_freq_hz;
    float pixel_clock_hz = compute_pixel_clock(param_5, param_6, param_7);
    float param_8 = h_freq_mode;
    int param_9 = standard;
    float param_10 = h_freq_custom_khz;
    float param_11 = pixel_clock_hz;
    float param_12 = core_refresh_hz;
    float param_13;
    compute_h_freq(param_8, param_9, param_10, param_11, param_12, param_13);
    float h_freq_hz = param_13;
    float param_14 = v_freq_mode;
    float param_15 = h_freq_hz;
    float param_16 = core_refresh_hz;
    float param_17 = custom_v_freq;
    geom.v_lines_per_field = compute_v_lines_per_field(param_14, param_15, param_16, param_17);
    float param_18 = original_size.y;
    float param_19 = geom.v_lines_per_field;
    float param_20 = core_refresh_hz;
    bool param_21;
    bool param_22;
    bool param_23;
    detect_scan_mode(param_18, param_19, param_20, param_21, param_22, param_23);
    bool is_interlaced = param_21;
    bool is_ntsc = param_22;
    bool is_pal = param_23;
    geom.is_interlaced = float(is_interlaced);
    geom.v_lines_per_frame = (geom.v_lines_per_field * 2.0) + 2.0;
    if (is_interlaced)
    {
        geom.v_lines_per_field += 0.5;
    }
    float total_cycles = pixel_clock_hz / h_freq_hz;
    float fuzz_frac = h_blank_fuzz / 100.0;
    float clock_factor = max(1.0, round((total_cycles * fuzz_frac) / original_size.x));
    geom.h_pixels = total_cycles / clock_factor;
    return geom;
}

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    float _341;
    if (global.ASPECT < 0.5)
    {
        _341 = 1.33333337306976318359375;
    }
    else
    {
        float _349;
        if (global.ASPECT < 1.5)
        {
            _349 = 1.77777779102325439453125;
        }
        else
        {
            _349 = (global.ASPECT < 2.5) ? 1.25 : 1.60000002384185791015625;
        }
        _341 = _349;
    }
    maskAR = _341;
    uint param = global.FrameCount;
    vec2 param_1 = config.OriginalSize.xy;
    float param_2 = global.OriginalFPS;
    float param_3 = global.SC_FREQ_MODE;
    float param_4 = global.SC_FREQ;
    float param_5 = global.PIXEL_CLOCK;
    float param_6 = global.PIXEL_CLOCK_MODE;
    float param_7 = global.H_FREQ_MODE;
    float param_8 = global.H_FREQ;
    float param_9 = global.V_FREQ_MODE;
    float param_10 = global.V_FREQ;
    float param_11 = global.H_BLANK_FUZZ;
    FrameGeometry _415 = compute_frame_geometry(param, param_1, param_2, param_3, param_4, param_5, param_6, param_7, param_8, param_9, param_10, param_11);
    geom_h_pixels = _415.h_pixels;
    geom_v_lines_per_field = _415.v_lines_per_field;
    geom_v_lines_per_frame = _415.v_lines_per_frame;
    geom_is_interlaced = _415.is_interlaced;
    geom_field = _415.field;
}

