#version 300 es

struct UBO
{
    mat4 MVP;
    float pn_test_pattern;
    float pn_test_pattern_split;
    float pn_signal_res;
    float pn_width_uncropped;
    float pn_height_uncropped;
    float pn_width_integer_mul;
    float pn_height_integer_mul;
    float pn_dual_width_mode;
    float pn_width_secondary_uncropped;
    float pn_scanline_dur;
    float pn_color_amplitude;
    float pn_color_freq;
    float pn_color_init_offset;
    float pn_color_line_offset;
    float pn_color_screen_offset;
    float pn_color_screen_offset_modulo;
    float pn_nes_enable;
    float pn_nes_phase_mod;
    float pn_nes_real_capture;
    float pn_nes_hue_skew;
    float pn_genesis_palette;
    float pn_genesis_jailbar_enable;
    float pn_genesis_jailbar_offset;
    float pn_genesis_jailbar_amplitude;
    float pn_rgb_blur_enable;
    float pn_rgb_blur_amount;
    float pn_modulator_std;
    float pn_modulator_luma_filter_type;
    float pn_modulator_luma_filter_width;
    float pn_modulator_luma_filter_level;
    float pn_modulator_luma_radius;
    float pn_modulator_luma_sigma;
    float pn_modulator_luma_res;
    float pn_modulator_luma_eq_f_lo;
    float pn_modulator_luma_eq_f_hi;
    float pn_modulator_luma_eq_g_lo;
    float pn_modulator_luma_eq_g_mid;
    float pn_modulator_luma_eq_g_hi;
    float pn_modulator_luma_eq_off;
    float pn_modulator_luma_eq_dist;
    float pn_modulator_chroma_filter_type;
    float pn_modulator_chroma_filter_width;
    float pn_modulator_chroma_filter_level;
    float pn_modulator_chroma_filter_level_diff;
    float pn_modulator_chroma_eq_f_lo;
    float pn_modulator_chroma_eq_f_hi;
    float pn_modulator_chroma_eq_g_lo;
    float pn_modulator_chroma_eq_g_mid;
    float pn_modulator_chroma_eq_g_hi;
    float pn_modulator_chroma_eq_off;
    float pn_modulator_chroma_eq_dist;
    float pn_demodulator_std;
    float pn_demodulator_std_defaults;
    float pn_demodulator_r_off;
    float pn_demodulator_r_amp;
    float pn_demodulator_g_off;
    float pn_demodulator_g_amp;
    float pn_demodulator_luma_filter_type;
    float pn_demodulator_luma_filter_width;
    float pn_demodulator_luma_filter_level;
    float pn_demodulator_luma_radius;
    float pn_demodulator_luma_sigma;
    float pn_demodulator_luma_res;
    float pn_demodulator_luma_eq_f_lo;
    float pn_demodulator_luma_eq_f_hi;
    float pn_demodulator_luma_eq_g_lo;
    float pn_demodulator_luma_eq_g_mid;
    float pn_demodulator_luma_eq_g_hi;
    float pn_demodulator_luma_eq_off;
    float pn_demodulator_luma_eq_dist;
    float pn_demodulator_chroma_filter_type;
    float pn_demodulator_chroma_filter_width;
    float pn_demodulator_chroma_filter_level;
    float pn_demodulator_chroma_filter_level_diff;
    float pn_demodulator_chroma_eq_f_lo;
    float pn_demodulator_chroma_eq_f_hi;
    float pn_demodulator_chroma_eq_g_lo;
    float pn_demodulator_chroma_eq_g_mid;
    float pn_demodulator_chroma_eq_g_hi;
    float pn_demodulator_chroma_eq_off;
    float pn_demodulator_chroma_eq_dist;
    float pn_demodulator_uv_filter_type;
    float pn_demodulator_uv_filter_width;
    float pn_connection_type;
    float pn_noise_rand_offset;
    float pn_noise_min_rate;
    float pn_noise_max_rate;
    float pn_noise_counter;
    float pn_noise_severity;
    float pn_bad_rgb_gamma;
    float pn_knob_contrast;
    float pn_knob_brightness;
    float pn_knob_saturation;
    float pn_knob_tint;
    float pn_rgb_smear_enable;
    float pn_rgb_smear_clamp;
    float pn_rgb_smear_rate;
    float pn_rgb_smear_limit;
    float pn_rgb_smear_res;
    float pn_gamma_type;
    float pn_g_CRT_l;
    float pn_power_gamma;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    vec4 FinalViewportSize;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

