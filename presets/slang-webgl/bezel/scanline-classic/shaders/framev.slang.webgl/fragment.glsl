#version 300 es
precision highp float;
precision highp int;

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
    highp float OriginalFPS;
    uint CurrentSubFrame;
    uint TotalSubFrames;
    highp float V_FREQ_MODE;
    highp float V_FREQ;
    highp float SC_FREQ_MODE;
    highp float SC_FREQ;
    highp float PIXEL_CLOCK_MODE;
    highp float PIXEL_CLOCK;
    highp float H_FREQ_MODE;
    highp float H_FREQ;
    highp float H_BLANK_FUZZ;
    highp float DOUBLE_REFRESH;
    highp float SCANLINE_BLANK_WEIGHT;
};

uniform Push config;

uniform highp sampler2D Source;

in highp float active_top_scaled;
in highp float v_scale;
in highp float is_interlaced;
in highp float field;
in highp float subframe_field_offset;
in highp float effective_double_refresh;
in highp float num_blanks;
in highp float is_odd_blanks;
in highp vec2 vTexCoord;
in highp float full_height_int;
in highp float full_pad_top;
layout(location = 0) out highp vec4 FragColor;

highp vec3 sample_active_content(highp float output_x, highp float output_y)
{
    highp float scaled_active_y = output_y - active_top_scaled;
    highp float original_x = floor(output_x);
    highp float original_y = floor(scaled_active_y / v_scale);
    highp float v_scanline_offset = mod(scaled_active_y, v_scale);
    if (v_scanline_offset > (v_scale / 2.0))
    {
        original_y += 1.0;
    }
    highp vec3 base = texture(Source, (vec2(original_x, original_y) + vec2(0.5)) / config.SourceSize.xy).xyz;
    bool scaled_blank_line = v_scanline_offset >= 1.0;
    if (is_interlaced > 0.5)
    {
        highp float effective_field = field + subframe_field_offset;
        int field_parity = int(mod(effective_field, 2.0));
        int line_parity = int(mod(original_y, 2.0));
        bool parity_mismatch = line_parity != field_parity;
        if (effective_double_refresh > 0.5)
        {
            if (!scaled_blank_line)
            {
                return base;
            }
        }
        else
        {
            if ((!parity_mismatch) && (!scaled_blank_line))
            {
                return base;
            }
        }
        highp float blank_index;
        if (effective_double_refresh > 0.5)
        {
            blank_index = floor(v_scanline_offset);
        }
        else
        {
            highp float _136;
            if (parity_mismatch && (!scaled_blank_line))
            {
                _136 = 1.0;
            }
            else
            {
                _136 = floor(v_scanline_offset);
            }
            blank_index = _136;
        }
        highp float blank_center = blank_index + 0.5;
        highp float blank_mix = config.SCANLINE_BLANK_WEIGHT / 100.0;
        if (num_blanks > 1.0)
        {
            highp float _161;
            if (effective_double_refresh > 0.5)
            {
                _161 = v_scale;
            }
            else
            {
                _161 = v_scale * 2.0;
            }
            highp float effective_scale = _161;
            highp float dist_current = blank_center - 0.5;
            highp float dist_next = (effective_scale + 0.5) - blank_center;
            highp float min_dist = min(dist_current, dist_next);
            highp float max_min_dist = effective_scale / 2.0;
            highp float weight_factor = min_dist / max_min_dist;
            highp float _192;
            if (is_odd_blanks > 0.5)
            {
                _192 = ((num_blanks + 1.0) * (num_blanks + 1.0)) / 4.0;
            }
            else
            {
                _192 = (num_blanks * (num_blanks + 2.0)) / 4.0;
            }
            highp float sum_of_dists = _192;
            highp float sum_weights = (2.0 * sum_of_dists) / effective_scale;
            blank_mix *= ((weight_factor / sum_weights) * num_blanks);
        }
        return mix(base, vec3(0.0), vec3(blank_mix));
    }
    if (!scaled_blank_line)
    {
        return base;
    }
    highp float blank_mix_1 = config.SCANLINE_BLANK_WEIGHT / 100.0;
    if (num_blanks > 1.0)
    {
        highp float blank_index_1 = floor(v_scanline_offset);
        highp float blank_center_1 = blank_index_1 + 0.5;
        highp float dist_current_1 = blank_center_1 - 0.5;
        highp float dist_next_1 = (v_scale + 0.5) - blank_center_1;
        highp float min_dist_1 = min(dist_current_1, dist_next_1);
        highp float max_min_dist_1 = v_scale / 2.0;
        highp float weight_factor_1 = min_dist_1 / max_min_dist_1;
        highp float _270;
        if (is_odd_blanks > 0.5)
        {
            _270 = ((num_blanks + 1.0) * (num_blanks + 1.0)) / 4.0;
        }
        else
        {
            _270 = (num_blanks * (num_blanks + 2.0)) / 4.0;
        }
        highp float sum_of_dists_1 = _270;
        highp float sum_weights_1 = (2.0 * sum_of_dists_1) / v_scale;
        blank_mix_1 *= ((weight_factor_1 / sum_weights_1) * num_blanks);
    }
    return mix(base, vec3(0.0), vec3(blank_mix_1));
}

highp float average_active_gain()
{
    highp float _307;
    if (is_interlaced > 0.5)
    {
        highp float _312;
        if (effective_double_refresh > 0.5)
        {
            _312 = v_scale;
        }
        else
        {
            _312 = v_scale * 2.0;
        }
        _307 = _312;
    }
    else
    {
        _307 = v_scale;
    }
    highp float effective_scale = _307;
    highp float num_blanks_local = max(effective_scale - 1.0, 0.0);
    highp float base = config.SCANLINE_BLANK_WEIGHT / 100.0;
    highp float _334;
    if (effective_scale > 0.0)
    {
        _334 = base * (num_blanks_local / effective_scale);
    }
    else
    {
        _334 = 0.0;
    }
    highp float avg_blank_mix = _334;
    return clamp(1.0 - avg_blank_mix, 0.0, 1.0);
}

void main()
{
    highp float output_x = floor(vTexCoord.x * config.OutputSize.x);
    highp float output_y = floor(vTexCoord.y * config.OutputSize.y);
    highp float scaled_full_height = full_height_int * v_scale;
    highp float frame_top = full_pad_top;
    highp float frame_bottom = full_pad_top + scaled_full_height;
    highp float active_bottom = active_top_scaled + (config.SourceSize.y * v_scale);
    bool _389 = output_x >= 0.0;
    bool _396;
    if (_389)
    {
        _396 = output_x < config.SourceSize.x;
    }
    else
    {
        _396 = _389;
    }
    bool in_source_x = _396;
    bool in_frame_y = (output_y >= frame_top) && (output_y < frame_bottom);
    bool in_active_y = (output_y >= active_top_scaled) && (output_y < active_bottom);
    bool in_frame = in_source_x && in_frame_y;
    bool in_active = in_source_x && in_active_y;
    highp vec4 color_gain;
    if (in_active)
    {
        highp float param = output_x;
        highp float param_1 = output_y;
        highp vec3 color = sample_active_content(param, param_1);
        color_gain = vec4(color, average_active_gain());
    }
    else
    {
        color_gain = vec4(0.0, 0.0, 0.0, average_active_gain());
    }
    FragColor = color_gain;
}

