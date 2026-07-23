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

in highp float active_left_scaled;
in highp float h_scale;
in highp vec2 vTexCoord;
in highp float full_width_int;
in highp float full_pad_left;
layout(location = 0) out highp vec4 FragColor;

highp vec3 crt_linear(highp vec3 x)
{
    return pow(x, vec3(2.400000095367431640625));
}

highp vec3 sample_active_content(highp float output_x, highp float output_y)
{
    highp float scaled_active_x = output_x - active_left_scaled;
    highp float original_x = floor(scaled_active_x / h_scale);
    highp float original_y = floor(output_y);
    highp vec2 texel = (vec2(original_x, original_y) + vec2(0.5)) / config.SourceSize.xy;
    return crt_linear(texture(Source, texel).xyz);
}

highp vec3 crt_gamma(highp vec3 x)
{
    return pow(x, vec3(0.4166666567325592041015625));
}

void main()
{
    highp float output_x = floor(vTexCoord.x * config.OutputSize.x);
    highp float output_y = floor(vTexCoord.y * config.OutputSize.y);
    highp float scaled_full_width = full_width_int * h_scale;
    highp float frame_left = full_pad_left;
    highp float frame_right = full_pad_left + scaled_full_width;
    highp float active_right = active_left_scaled + (config.SourceSize.x * h_scale);
    bool _122 = output_y >= 0.0;
    bool _129;
    if (_122)
    {
        _129 = output_y < config.SourceSize.y;
    }
    else
    {
        _129 = _122;
    }
    bool in_source_y = _129;
    bool in_frame_x = (output_x >= frame_left) && (output_x < frame_right);
    bool in_active_x = (output_x >= active_left_scaled) && (output_x < active_right);
    bool in_frame = in_frame_x && in_source_y;
    bool in_active = in_active_x && in_source_y;
    highp vec3 color;
    if (in_active)
    {
        highp float param = output_x;
        highp float param_1 = output_y;
        color = sample_active_content(param, param_1);
    }
    else
    {
        color = vec3(0.0);
    }
    FragColor = vec4(crt_gamma(color), 1.0);
}

