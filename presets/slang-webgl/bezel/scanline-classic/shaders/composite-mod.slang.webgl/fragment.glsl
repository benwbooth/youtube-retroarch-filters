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
    highp float ENCODER_SETUP;
    highp float PAL;
};

uniform Push config;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp float carrier_h_freq_hz;
in highp float carrier_sc_freq_hz;
in highp float carrier_pixel_time_px;
in highp float carrier_field_phase;
in highp float carrier_field;
layout(location = 0) out highp vec4 FragColor;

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

void main()
{
    highp vec2 UV = vTexCoord * config.OutputSize.xy;
    highp float line = floor(UV.y);
    highp float baseCenter = floor(UV.x) + 0.5;
    highp vec2 Tex = vec2(baseCenter * config.OutputSize.z, (line + 0.5) * config.OutputSize.w);
    highp vec3 pixel0 = texture(Source, Tex).xyz;
    highp float t0 = (line / carrier_h_freq_hz) + (baseCenter * carrier_pixel_time_px);
    highp float param = t0;
    highp float param_1 = carrier_sc_freq_hz;
    highp float param_2 = carrier_field_phase;
    highp float phase0 = compute_carrier_phase(param, param_1, param_2);
    highp float pal_v_sign = 1.0 - ((2.0 * floor(mod(line, 2.0))) * config.PAL);
    highp float param_3 = phase0;
    highp vec2 carrier0 = sincos_phase_raw(param_3);
    highp float chroma0 = (pixel0.y * carrier0.x) + ((pal_v_sign * pixel0.z) * carrier0.y);
    highp float y_gain = 1.0;
    highp float y_offset = 0.0;
    if (config.ENCODER_SETUP > 0.5)
    {
        y_gain = 0.925000011920928955078125;
        y_offset = 0.07500000298023223876953125;
    }
    highp float composite0 = (y_gain * (pixel0.x + y_offset)) + chroma0;
    FragColor = vec4(composite0, 0.0, 0.0, 1.0);
}

