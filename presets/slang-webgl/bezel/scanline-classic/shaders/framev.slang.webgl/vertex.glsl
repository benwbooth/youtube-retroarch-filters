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
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OutputSize;
    uint FrameCount;
    float OriginalFPS;
    uint CurrentSubFrame;
    uint TotalSubFrames;
    float V_FREQ_MODE;
    float V_FREQ;
    float SC_FREQ_MODE;
    float SC_FREQ;
    float PIXEL_CLOCK_MODE;
    float PIXEL_CLOCK;
    float H_FREQ_MODE;
    float H_FREQ;
    float H_BLANK_FUZZ;
    float DOUBLE_REFRESH;
    float SCANLINE_BLANK_WEIGHT;
};

uniform Push config;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float full_height_int;
out float is_interlaced;
out float field;
out float v_scale;
out float effective_double_refresh;
out float subframe_field_offset;
out float num_blanks;
out float is_odd_blanks;
out float full_pad_top;
out float active_top_scaled;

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

void detect_scan_mode(float original_height, float v_lines_per_field, float core_refresh_hz, out bool is_interlaced_1, inout bool is_ntsc, out bool is_pal)
{
    float interlace_ratio = original_height / v_lines_per_field;
    is_interlaced_1 = interlace_ratio > 1.5;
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
    bool is_interlaced_1 = param_21;
    bool is_ntsc = param_22;
    bool is_pal = param_23;
    geom.is_interlaced = float(is_interlaced_1);
    geom.v_lines_per_frame = (geom.v_lines_per_field * 2.0) + 2.0;
    if (is_interlaced_1)
    {
        geom.v_lines_per_field += 0.5;
    }
    float total_cycles = pixel_clock_hz / h_freq_hz;
    float fuzz_frac = h_blank_fuzz / 100.0;
    float clock_factor = max(1.0, round((total_cycles * fuzz_frac) / original_size.x));
    geom.h_pixels = total_cycles / clock_factor;
    return geom;
}

bool get_effective_double_refresh(float v_scale_1, float is_interlaced_1)
{
    return config.DOUBLE_REFRESH > 0.5;
}

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    uint param = config.FrameCount;
    vec2 param_1 = config.SourceSize.xy;
    float param_2 = config.OriginalFPS;
    float param_3 = config.SC_FREQ_MODE;
    float param_4 = config.SC_FREQ;
    float param_5 = config.PIXEL_CLOCK;
    float param_6 = config.PIXEL_CLOCK_MODE;
    float param_7 = config.H_FREQ_MODE;
    float param_8 = config.H_FREQ;
    float param_9 = config.V_FREQ_MODE;
    float param_10 = config.V_FREQ;
    float param_11 = config.H_BLANK_FUZZ;
    FrameGeometry geom = compute_frame_geometry(param, param_1, param_2, param_3, param_4, param_5, param_6, param_7, param_8, param_9, param_10, param_11);
    float _403;
    if (geom.is_interlaced < 0.5)
    {
        _403 = geom.v_lines_per_field;
    }
    else
    {
        _403 = geom.v_lines_per_frame;
    }
    float full_height = _403;
    full_height_int = floor(full_height);
    is_interlaced = geom.is_interlaced;
    field = geom.field;
    v_scale = max(floor(config.OutputSize.y / full_height), 1.0);
    float param_12 = v_scale;
    float param_13 = is_interlaced;
    effective_double_refresh = float(get_effective_double_refresh(param_12, param_13));
    subframe_field_offset = 0.0;
    bool _438 = is_interlaced > 0.5;
    bool _445;
    if (_438)
    {
        _445 = config.TotalSubFrames > 1u;
    }
    else
    {
        _445 = _438;
    }
    bool _450;
    if (_445)
    {
        _450 = effective_double_refresh > 0.5;
    }
    else
    {
        _450 = _445;
    }
    if (_450)
    {
        subframe_field_offset = float(config.CurrentSubFrame);
    }
    float _459;
    if (is_interlaced > 0.5)
    {
        float _464;
        if (effective_double_refresh > 0.5)
        {
            _464 = v_scale;
        }
        else
        {
            _464 = v_scale * 2.0;
        }
        _459 = _464;
    }
    else
    {
        _459 = v_scale;
    }
    float effective_scale = _459;
    num_blanks = effective_scale - 1.0;
    is_odd_blanks = float(mod(num_blanks, 2.0) > 0.5);
    float scaled_full_height = full_height_int * v_scale;
    full_pad_top = floor((config.OutputSize.y - scaled_full_height) * 0.5);
    active_top_scaled = full_pad_top + floor((scaled_full_height - (config.SourceSize.y * v_scale)) * 0.5);
}

