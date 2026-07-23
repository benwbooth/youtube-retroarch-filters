#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 FinalViewportSize;
    highp vec4 final_passFeedbackSize;
    highp vec4 in_glow_passSize;
    highp vec4 placeholder;
    highp vec4 avglum_passSize;
    highp vec4 upscale_passSize;
    highp vec4 colortools_and_ntsc_passSize;
    highp vec4 colortools_and_ntsc_passFeedbackSize;
    highp float COLOR_MONO_COLORIZE;
    highp float COLOR_MONO_HUE1;
    highp float COLOR_MONO_HUE2;
    highp float COLOR_MONO_HUE_BIAS;
    highp float DO_IN_GLOW;
    highp float DO_HALO;
    highp float DO_CCORRECTION;
    highp float IN_GLOW_BIAS;
    highp float IN_GLOW_SPREAD;
    highp float IN_GLOW_W;
    highp float IN_GLOW_H;
    highp float IN_GLOW_POWER;
    highp float IN_GLOW_GAMMA;
    highp float BLOOM_MIX;
    highp float BLOOM_EYE_ADPT_SRT;
    highp float BLOOM_SOFT_LIMITER;
    highp float BLOOM_SIZE;
    highp float BLOOM_GAMMA;
    highp float BLOOM_BYPASS;
    highp float BLOOM_POWER;
    highp float BLOOM_HALATION_MIX;
    highp float BLOOM_OVER_WHITE;
    highp float BLOOM_GAMMA_OUT;
    highp float DO_FXAA;
    highp float DO_CVBS_BLEED;
    highp float CVBS_BLEED_SAMPLES;
    highp float CVBS_BLEED_COARSE;
    highp float CVBS_BLEED_ADJUST;
    highp float CVBS_BLEED_PAL;
    highp float DO_PPERSISTENCE;
    highp float PPERSISTENCE_START;
    highp float PPERSISTENCE_END;
    highp float GAMMA_OUT;
    highp float SATURATION;
    highp float LUMINANCE;
    highp float VIBRANCE;
    highp float CONTRAST;
    highp float ADAPTIVE_BLACK;
    highp float BRIGHTNESS;
    highp float TEMPERATURE;
    highp float DO_CURVATURE;
    highp float GEOM_WARP_X;
    highp float GEOM_WARP_Y;
    highp float GEOM_CORNER_SIZE;
    highp float GEOM_CORNER_SMOOTH;
    highp float DO_BEZEL;
    highp float BEZEL_R;
    highp float BEZEL_G;
    highp float BEZEL_B;
    highp float BEZEL_CON;
    highp float BEZEL_FRAME_ZOOM;
    highp float BEZEL_USE_STRAIGHT;
    highp float BEZEL_RFL_BLR_SHD;
    highp float BEZEL_RFL_ZOOM;
    highp float BEZEL_REFL_STRENGTH;
    highp float BEZEL_DIFFUSION_STR;
    highp float BEZEL_SPCL_STRENGTH;
    highp float BEZEL_ROUGHNESS;
    highp float BEZEL_CORNER_DARK;
    highp float DO_SPOT;
    highp float S_POSITION_X;
    highp float S_POSITION_Y;
    highp float S_SIZE;
    highp float S_POWER;
    highp float DO_VIGNETTE;
    highp float V_SIZE;
    highp float V_POWER;
    highp float DO_DYNZOOM;
    highp float DO_AMBILIGHT;
    highp float AMBI_FALLOFF;
    highp float AMBI_POWER;
    highp float AMBI_GAMMA;
    highp float AMBI_OVER_BEZEL;
    highp float AMBI_OVER_BEZEL_SIZE;
    highp float AMBI_STEPS;
    highp float AMBI_BG_IMAGE_BLEND_MODE;
    highp float AMBI_BG_IMAGE_FORCE;
    highp float ASPECT_X;
    highp float ASPECT_Y;
    highp float DO_BG_IMAGE;
    highp float BG_IMAGE_OVER;
    highp float BG_IMAGE_OFFY;
    highp float BG_IMAGE_OFFX;
    highp float BG_IMAGE_ZOOM;
    highp float BG_IMAGE_ROTATION;
    highp float BG_IMAGE_NIGHTIFY;
    highp float BG_IMAGE_WRAP_MODE;
    highp float DO_SHIFT_RGB;
    highp float DO_GLOBAL_SHZO;
    highp float GLOBAL_ZOOM;
    highp float GLOBAL_OFFX;
    highp float GLOBAL_OFFY;
    highp float DO_RF_NOISE;
    highp float RF_NOISE_STRENGTH;
    highp float DO_GAME_GEOM_OVERRIDE;
    highp float GAME_GEOM_INT_SCALE;
    highp float GAME_GEOM_INT_SCALE_OVR;
    highp float GAME_GEOM_INT_SCALE_MAX;
    highp float GAME_GEOM_ASPECT;
    highp float GAME_GEOM_VSHIFT;
    highp float GAME_GEOM_HSHIFT;
    highp float GAME_GEOM_ZOOM;
    highp float DO_TILT;
    highp float TILT_X;
    highp float PIXELGRID_INTR_GAMMA_ADJ;
    highp float AUTOCROP_MAX;
    highp float AUTOCROP_MIN;
    highp float AUTOCROP_SAMPLES;
    highp float AUTOCROP_SAMPLE_SIZE;
    highp float AUTOCROP_TRANSITION_SPEED;
    highp float AUTOCROP_STEADINESS;
    highp float DO_BACKDROP;
    highp float BACKDROP_JUST_TUBE;
    highp float BACKDROP_OFFX;
    highp float BACKDROP_OFFY;
    highp float BACKDROP_ZOOM;
    highp float BACKDROP_BLEND_MODE;
    highp float RESSWITCH_SYNC_SPEED;
    highp float TATE;
    highp float DO_DOT_MATRIX;
    highp float DOT_M_G_SHARP;
    highp float DOT_M_G_TRESH;
    highp float DOT_M_G_STR;
    highp float DOT_M_G_BRT;
    highp float DOT_M_RGB_SHARP;
    highp float DOT_M_RGB_STR;
    highp float DOT_M_G_GAIN;
    highp float DOT_M_MBLUR_STR;
    highp float DOT_M_MBLUR_MODE;
    highp float DOT_M_MULTIPLY;
    highp float DOT_M_SHADOW_STR;
    highp float DOT_M_SHADOW_OFF;
    highp float MIN_LINES_INTERLACED;
    highp float DO_PIXELGRID;
    highp float PIXELGRID_OVERMASK;
    highp float DO_PIXELGRID_W;
    highp float DO_PIXELGRID_H;
    highp float PIXELGRID_COREY_FAKE_SCAN;
    highp float PIXELGRID_DOUBLESCAN;
    highp float PIXELGRID_MIN_H;
    highp float PIXELGRID_MIN_W;
    highp float PIXELGRID_MAX_H;
    highp float PIXELGRID_MAX_W;
    highp float PIXELGRID_SIZE_W;
    highp float BEZEL_LIGHT_NO_FADEOUT;
    highp float IN_GLOW_SPREAD_SHARPNESS;
    highp float PIXELGRID_MUL_X;
    highp float PIXELGRID_TVL_X;
    highp float PIXELGRID_OFFSET_CORE;
    highp float PIXELGRID_OFFSET_CORE_W;
    highp float PIXELGRID_NO_INTERBLEED_W;
    highp float PIXELGRID_NO_INTERBLEED_H;
    highp float PIXELGRID_H_DEDOT;
    highp float PIXELGRID_INTR_FLICK_MODE;
    highp float PIXELGRID_INTR_FLICK_POWR;
    highp float PIXELGRID_INTR_DISABLE_Y;
    highp float PIXELGRID_INTR_PAST_FIELD;
    highp float PIXELGRID_Y_MASK;
    highp float PIXELGRID_Y_MASK_ON_WHITE;
    highp float PIXELGRID_Y_MASK_HEIGHT;
    highp float PIXELGRID_Y_MASK_OFFSET;
    highp float PIXELGRID_Y_MASK_OFFSET_DEHIVE;
    highp float PIXELGRID_Y_MASK_STEEP;
    highp float PIXELGRID_Y_MASK_COORDS;
    highp float PIXELGRID_Y_MASK_SHIFT;
    highp float PIXELGRID_Y_SPARK;
    highp float PIXELGRID_R_SHIFT;
    highp float PIXELGRID_G_SHIFT;
    highp float PIXELGRID_B_SHIFT;
    highp float PIXELGRID_H_COUNT;
    highp float PIXELGRID_H_PRST;
    highp float PIXELGRID_GAMMA_H;
    highp float PIXELGRID_GAMMA_W;
    highp float PIXELGRID_DO_SHADOWMASK;
    highp float PIXELGRID_SHADOWMASK_H;
    highp float PIXELGRID_SHADOWMASK_SHIFT;
    highp float PIXELGRID_BASAL_GRID;
    highp float DO_DEDITHER;
    highp float DEDITHER_STRENGTH;
    highp float DEDITHER_STRENGTH2;
    highp float DEDITHER_TRESHMAX;
    highp float DO_NTSC_ARTIFACTS;
    highp float NTSC_FILTER_WIDTH;
    highp float NTSC_FILTER_SCF;
    highp float NTSC_FILTER_FC;
    highp float NTSC_MIX;
    highp float NTSC_PHASE_SHIFT;
    highp float NTSC_ARTF_TRSH;
    highp float NTSC_SHOW_ARTF_MASK;
    highp float NTSC_ARTF_ZAP;
    highp float SERVICE1;
    highp float IN_GLOW_WARPSHARP_X;
    highp float IN_GLOW_WARPSHARP_Y;
    highp float IN_GLOW_WARPSHARP_GAMMA;
    highp float DO_TEST;
    highp float DECON_RX;
    highp float DECON_RY;
    highp float DECON_GX;
    highp float DECON_GY;
    highp float DECON_BX;
    highp float DECON_BY;
    highp float EDGE_DEFOCUS;
    highp float EDGE_DEFOCUS_AREA_INV;
    highp float EDGE_DEFOCUS_DO_BLUR;
    highp float RF_NOISE_SPARK;
    highp float DOT_C;
    highp float DOT_C_SPEED;
    highp float OriginalAspectRotated;
    highp float BEZEL_RFL_CONTRAST;
    highp float CLIP_TO_WHITE;
    highp float OriginalFPS;
    uint FrameTimeDelta;
    highp float DO_WTFL;
    highp float WTFL_SHARPNESS_X;
    highp float WTFL_SHARPNESS_Y;
    highp float LCD_ANTIGHOSTING;
    highp float LCD_ANTIGHOSTING_CEIL;
    highp float LCD_ANTIGHOSTING_FLIP_MASK;
    uint TotalSubFrames;
    uint CurrentSubFrame;
    highp float ADPT_STROBE_STR;
    highp float ADPT_STROBE_GAIN_ADJ;
    highp float ADPT_STROBE_GAMMA_ADJ;
    highp float ADPT_LCD_RETENTION_FIX;
    highp float ADPT_STROBE_GAIN_ADJ_NODARK;
    highp float ADPT_STROBE_CEIL;
    highp float ADPT_STROBE_SELECTIVE;
    highp float UNIFORMITY;
    highp float V_SHAPE;
    highp float PPERSISTENCE_MUL_R;
    highp float PPERSISTENCE_MUL_G;
    highp float CVBS_UNSHARP_COMPENSATION;
    highp float LED1_SIZE;
    highp float LED1_SHAPE;
    highp float LED1_ASPECT;
    highp float LED1_EXPOSURE;
    highp float LED1_HUE;
    highp float LED1_X;
    highp float LED1_Y;
    highp float LED1_IS_DRIVE;
    highp float LedDriveState;
    highp float LED2_SIZE;
    highp float LED2_SHAPE;
    highp float LED2_ASPECT;
    highp float LED2_EXPOSURE;
    highp float LED2_HUE;
    highp float LED2_X;
    highp float LED2_Y;
    highp float LED3_SIZE;
    highp float LED3_SHAPE;
    highp float LED3_ASPECT;
    highp float LED3_EXPOSURE;
    highp float LED3_HUE;
    highp float LED3_X;
    highp float LED3_Y;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    highp vec4 avglum_passFeedbackSize;
    uint FrameCount;
    uint Rotation;
    highp float HALO_SHARPNESS;
    highp float HALO_NO_PREGAIN;
    highp float HALO_POWER;
    highp float HALO_GAMMA;
    highp float HALO_GAMMA_OUT;
    highp float HALO_VS_SCAN;
    highp float DO_BLOOM;
    highp float BLOOM_QUALITY;
    highp float AMBI_ADD_ON_BLACK;
    highp float AMBI_STRETCH;
    highp float AMBI_STRETCH_VERTICAL;
    highp float AMBI_INT_OFFSET;
    highp float AMBI_SMP_INT_OFFSET;
};

uniform Push params;

uniform highp sampler2D in_glow_pass;
uniform highp sampler2D in_glow_pass_x;
uniform highp sampler2D halo_pass;
uniform highp sampler2D bloom_pass_final;
uniform highp sampler2D monitor_body_curved;
uniform highp sampler2D monitor_body_straight;
uniform highp sampler2D reflected_blurred_pass;
uniform highp sampler2D avglum_pass;
uniform highp sampler2D final_passFeedback;
uniform highp sampler2D backdrop;
uniform highp sampler2D helper_pass;
uniform highp sampler2D ambi_temporal_pass;
uniform highp sampler2D bg_under;
uniform highp sampler2D bg_over;

flat in highp float vDo_Tate;
flat in highp vec2 vPG_OriginalSize_tated_mul_pi;
in highp float vFake_scanline_period;
in highp vec2 vPG_freq_base_screen;
flat in highp vec4 vPG_offsets_and_size;
flat in highp float vDo_pixelgrid_h;
flat in highp float vScanlinePeriod_multiplier;
flat in highp float vInterlace_offset;
flat in highp float vPG_mask_height;
flat in highp float vPG_y_shift;
flat in highp float vDotMat_Grid_Sharpness;
flat in highp vec3 vDotMat_Grid_Color;
in highp vec2 vBg_img_coords;
flat in highp float vIsRotated;
flat in highp float vIn_aspect;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vOutputCoord;
flat in highp float vDeltaRenderOk;
in highp vec2 vUnrotated_Output_coords;
in highp float vInteger_fragment_x;
highp vec2 vOutputCoord_adapted;

bool skip_subframe()
{
    return false;
}

bool fps_halver_is_skipped_frame()
{
    return false;
}

highp float mix_step(highp float a, highp float b, highp float m)
{
    return mix(a, b, m);
}

highp float scale_to_range(highp float x, highp float dmin, highp float dmax)
{
    return ((dmax - dmin) * x) + dmin;
}

highp vec2 tilt(inout highp vec2 co, highp float is_rotated, highp float tilt_1)
{
    highp float param = tilt_1;
    highp float param_1 = 0.0;
    highp float param_2 = is_rotated;
    highp float param_3 = 0.0;
    highp float param_4 = -tilt_1;
    highp float param_5 = is_rotated;
    highp vec2 r_tilt = vec2(mix_step(param, param_1, param_2), mix_step(param_3, param_4, param_5));
    highp vec2 tilt_min = vec2(1.0) - r_tilt;
    highp vec2 tilt_max = vec2(1.0) + r_tilt;
    highp float param_6 = co.y;
    highp float param_7 = tilt_min.x;
    highp float param_8 = tilt_max.x;
    highp float tilt_x_range = scale_to_range(param_6, param_7, param_8);
    highp float param_9 = co.x;
    highp float param_10 = tilt_min.y;
    highp float param_11 = tilt_max.y;
    highp float tilt_y_range = scale_to_range(param_9, param_10, param_11);
    co = vec2(0.5) + ((co - vec2(0.5)) / vec2(tilt_y_range * tilt_x_range));
    if (is_rotated > 0.5)
    {
        co -= (vec2(tilt_1, 0.0) * 0.5);
    }
    else
    {
        co += (vec2(0.0, tilt_1) * 0.5);
    }
    return co;
}

highp float curvature_needed()
{
    return global.DO_CURVATURE * (global.GEOM_WARP_X + global.GEOM_WARP_Y);
}

bool need_NO_integer_scale()
{
    return (global.DO_GAME_GEOM_OVERRIDE * global.GAME_GEOM_INT_SCALE) == 0.0;
}

highp vec2 zoomxy(highp vec2 co, highp vec2 zoom_factor)
{
    return vec2(0.5) + ((co - vec2(0.5)) / zoom_factor);
}

highp vec2 Warp_koko(highp vec2 co, highp vec2 w, highp float protrusion)
{
    highp vec2 coff = w * 0.625;
    highp float czoom = 1.0 - distance(co, vec2(0.5));
    czoom = mix(czoom, czoom * 0.5, czoom);
    highp vec2 czoom2d = mix(vec2(1.0), vec2(czoom), w);
    highp vec2 param = co;
    highp vec2 param_1 = coff + czoom2d;
    return zoomxy(param, param_1);
}

highp float fn_border(inout highp vec2 coord)
{
    coord = min(coord, vec2(1.0) - coord) * vec2(1.0, 0.75);
    highp vec2 delta = vec2(global.GEOM_CORNER_SIZE) - coord;
    highp float dist = length(max(delta, vec2(0.0)));
    highp float o = clamp(((global.GEOM_CORNER_SIZE - dist) * global.GEOM_CORNER_SMOOTH) + 0.75, 0.0, 1.0);
    return o;
}

bool is_first_inside_rect(highp vec2 point, highp vec4 rect)
{
    highp vec2 bounded = clamp(point, rect.xy, rect.zw);
    return all(equal(point, bounded));
}

highp vec2 zoom(highp vec2 co, highp float zoom_factor)
{
    return vec2(0.5) + ((co - vec2(0.5)) / vec2(zoom_factor));
}

highp vec2 content_geom_override_zoom(inout highp vec2 co, highp float aspect, highp float in_aspect, highp float vshift, highp float hshift, highp float out_zoom)
{
    highp float scale_y;
    if (aspect > 0.00999999977648258209228515625)
    {
        scale_y = aspect / in_aspect;
    }
    else
    {
        scale_y = 1.0;
    }
    highp float offset_y = (0.5 * scale_y) - 0.5;
    co.y = (co.y * scale_y) - offset_y;
    highp vec2 param = co;
    highp float param_1 = out_zoom;
    return zoom(param, param_1);
}

highp float delta_render_enabled()
{
    return 0.0;
}

highp float get_dyn_zoom(highp sampler2D tex)
{
    if (delta_render_enabled() == 0.0)
    {
        return (texture(tex, vec2(0.75)).w * global.DO_DYNZOOM) + 1.0;
    }
    else
    {
        return 1.0;
    }
}

highp float get_autocrop_zoom(highp sampler2D tex)
{
    if (delta_render_enabled() == 0.0)
    {
        return texture(tex, vec2(0.125)).w;
    }
    else
    {
        return 1.0;
    }
}

highp vec2 antiburn(highp vec2 coords)
{
    highp float amp = 1.0;
    return coords;
}

highp float apply_contrast_brightness(highp float c, highp float contrast, highp float brightness)
{
    highp float param = c;
    highp float param_1 = -contrast;
    highp float param_2 = 1.0 + contrast;
    return scale_to_range(param, param_1, param_2) + brightness;
}

highp vec2 mix_step(highp vec2 a, highp vec2 b, highp float m)
{
    return mix(a, b, vec2(m));
}

highp vec3 map_range(highp vec3 value, highp float min_in, highp float max_in, highp float min_out, highp float max_out)
{
    return vec3(min_out) + (((value - vec3(min_in)) * (max_out - min_out)) / vec3(max_in - min_in));
}

highp vec3 morph_shape_full_vec3(highp vec3 shape, highp vec3 l, highp float steep, highp float gamma)
{
    highp vec3 l_pow = pow(l, vec3(gamma));
    highp vec3 l2 = min(l_pow * 16.0, vec3(steep));
    highp vec3 s1 = pow(shape, inversesqrt(l2));
    highp vec3 s2 = (-l_pow) * s1 + l_pow;
    return (s2 / vec3(steep)) + s1;
}

highp vec3 morph_shape_full_no_steepness_vec3(highp vec3 shape, highp vec3 l, highp float gamma)
{
    highp vec3 l_pow = pow(l, vec3(gamma));
    highp vec3 l2 = clamp(l_pow * 16.0, vec3(0.0), vec3(1.0));
    highp vec3 s1 = pow(shape, inversesqrt(l2));
    highp vec3 s2 = (vec3(1.0) - s1) * l_pow;
    return s2 + s1;
}

highp float antiburn_flip_even(highp float toflip)
{
    return toflip;
}

highp vec4 fn_pixel_grid(inout highp vec2 in_coords, inout highp vec3 pixel, highp float min_inLum, highp float max_inLum)
{
    highp vec2 param = in_coords;
    highp vec2 param_1 = in_coords.yx;
    highp float param_2 = vDo_Tate;
    in_coords = mix_step(param, param_1, param_2);
    highp vec2 freq_base_core = in_coords * vPG_OriginalSize_tated_mul_pi;
    highp float decon_y_strength = global.DO_SHIFT_RGB * ((global.upscale_passSize.y / 540.0) / 2.2000000476837158203125);
    if (vFake_scanline_period > 0.0)
    {
        freq_base_core.y = vFake_scanline_period;
        decon_y_strength = 0.0;
    }
    highp vec2 freq_base_screen = vPG_freq_base_screen;
    highp vec2 freq_base = freq_base_core;
    highp vec2 freq_base_unfloored = freq_base_core;
    if (global.PIXELGRID_SIZE_W == 1.0)
    {
        freq_base.x = freq_base_screen.x;
        freq_base_unfloored.x = vPG_freq_base_screen.x;
    }
    highp vec3 PG_offsets = vPG_offsets_and_size.xyz + vec3(float((global.PIXELGRID_DO_SHADOWMASK * sin((freq_base_screen.y * 2.0) / global.PIXELGRID_SHADOWMASK_H)) > 0.0) * global.PIXELGRID_SHADOWMASK_SHIFT);
    highp vec3 freq_rgb = freq_base.xxx - PG_offsets;
    highp float sin_check_offset = sin(freq_base_unfloored.x);
    highp float is_even = step(sin_check_offset, 0.0);
    highp vec3 rgb_h = vec3(1.0);
    highp vec3 dedot_mix = vec3(0.0);
    highp vec3 phosphor_height = vec3(1.0);
    if (vDo_pixelgrid_h > 0.5)
    {
        highp vec3 param_3 = pixel;
        highp float param_4 = min_inLum;
        highp float param_5 = max_inLum;
        highp float param_6 = global.PIXELGRID_MIN_H;
        highp float param_7 = global.PIXELGRID_MAX_H;
        phosphor_height = map_range(param_3, param_4, param_5, param_6, param_7);
        highp float fakeslot_stagger_offset = (is_even * global.PIXELGRID_OFFSET_CORE) * 3.1415927410125732421875;
        highp vec3 decon_stagger = vec3(global.DECON_RY, global.DECON_GY, global.DECON_BY) * decon_y_strength;
        highp vec3 rgb_h_sin = sin((vec3((freq_base_core.y * vScanlinePeriod_multiplier) + fakeslot_stagger_offset) - decon_stagger) + vec3(vInterlace_offset));
        rgb_h_sin *= rgb_h_sin;
        dedot_mix = vec3((-global.PIXELGRID_H_DEDOT) * rgb_h_sin.x + global.PIXELGRID_H_DEDOT);
        dedot_mix *= (pixel / vec3(max_inLum));
        phosphor_height = pow(phosphor_height, vec3(global.PIXELGRID_GAMMA_H));
        highp vec3 param_8 = rgb_h_sin;
        highp vec3 param_9 = phosphor_height;
        highp float param_10 = global.PIXELGRID_NO_INTERBLEED_H;
        highp float param_11 = 1.0;
        rgb_h = morph_shape_full_vec3(param_8, param_9, param_10, param_11);
        rgb_h = mix(vec3(1.0), rgb_h, vec3(global.DO_PIXELGRID_H));
        rgb_h = clamp(rgb_h, vec3(0.0), vec3(1.0));
    }
    highp vec3 rgb_w = vec3(1.0);
    highp vec3 rgb_grille_basal = vec3(0.0);
    if (global.DO_PIXELGRID_W > 0.0)
    {
        highp vec3 param_12 = pixel;
        highp float param_13 = min_inLum;
        highp float param_14 = max_inLum;
        highp float param_15 = global.PIXELGRID_MIN_W;
        highp float param_16 = global.PIXELGRID_MAX_W;
        highp vec3 phosphor_width = map_range(param_12, param_13, param_14, param_15, param_16);
        highp vec3 param_17 = sin(freq_rgb) * sin(freq_rgb);
        highp vec3 param_18 = phosphor_width;
        highp float param_19 = global.PIXELGRID_GAMMA_W;
        rgb_w = morph_shape_full_no_steepness_vec3(param_17, param_18, param_19);
        rgb_w = mix(rgb_w, phosphor_width, dedot_mix);
        rgb_w = mix(vec3(1.0), rgb_w, vec3(global.DO_PIXELGRID_W));
        rgb_grille_basal = ((rgb_w * rgb_w) * (rgb_w * rgb_w)) * (global.PIXELGRID_BASAL_GRID * 0.0024999999441206455230712890625);
    }
    highp vec3 darklines_mask = vec3(1.0);
    if (global.PIXELGRID_Y_MASK > 0.0)
    {
        highp float ph_mask_height = vPG_mask_height * mix(freq_base_core.y, freq_base_screen.y, global.PIXELGRID_Y_MASK_COORDS);
        highp float param_20 = is_even;
        highp float mask_shape = abs(cos((vPG_y_shift + ph_mask_height) + ((global.PIXELGRID_Y_MASK_OFFSET * 1.57079637050628662109375) * antiburn_flip_even(param_20))));
        mask_shape = pow(mask_shape, global.PIXELGRID_Y_MASK_STEEP);
        highp vec3 lum = clamp(pixel * rgb_w, vec3(0.0), vec3(1.0));
        highp vec3 lum_adapted = vec3(1.0) - (lum * global.PIXELGRID_Y_MASK_ON_WHITE);
        highp vec3 V = min(lum_adapted, vec3(global.PIXELGRID_Y_MASK));
        highp vec3 V_JUST_EDGES = V * (vec3(1.0) - rgb_h);
        highp vec3 V_dehived = mix(V_JUST_EDGES, V, pow(phosphor_height, vec3(global.PIXELGRID_Y_MASK_OFFSET_DEHIVE)));
        V = mix(V, V_dehived, vec3(global.DO_PIXELGRID_H));
        darklines_mask = vec3(1.0) - (V * mask_shape);
        highp vec3 PG_spark = (V * global.PIXELGRID_Y_SPARK) * (0.5 / vPG_mask_height);
        darklines_mask = ((darklines_mask - vec3(0.5)) * (vec3(1.0) + PG_spark)) + vec3(0.5);
    }
    highp vec3 mask = (rgb_w * rgb_h) * darklines_mask;
    mask = ((mask - vec3(0.5)) * global.PIXELGRID_OVERMASK) + vec3(0.5);
    pixel = mix(pixel, pixel * global.PIXELGRID_OVERMASK, vec3(global.PIXELGRID_OVERMASK));
    highp vec3 mask_and_grille = max(mask * pixel, rgb_grille_basal);
    return vec4(mask_and_grille, dot(rgb_h, vec3(0.33329999446868896484375)));
}

highp float normalize_range(highp float value, highp float min_in, highp float max_in)
{
    return (value - min_in) / (max_in - min_in);
}

highp vec4 fn_pixel_dotmat(highp vec2 coords, highp vec3 pixel)
{
    highp vec2 angle_base = (coords * 3.1415927410125732421875) * params.OriginalSize.xy;
    highp float s_grid = vDotMat_Grid_Sharpness;
    highp vec2 grid = cos(angle_base);
    grid *= grid;
    grid = pow(grid, vec2(s_grid));
    grid = vec2(1.0) - grid;
    highp float fgrid = grid.x * grid.y;
    highp float fade_size = 0.300000011920928955078125;
    highp float lum_scaled = dot(pixel, vec3(0.3333300054073333740234375));
    lum_scaled = clamp(lum_scaled, 0.0, 1.0);
    highp float param = 1.0 - lum_scaled;
    highp float param_1 = lum_scaled;
    highp float param_2 = float(global.DOT_M_G_TRESH > 0.0);
    lum_scaled = mix_step(param, param_1, param_2);
    highp float smooth_threshold = abs(global.DOT_M_G_TRESH);
    highp vec2 smooth_range = vec2(smooth_threshold, smooth_threshold + fade_size);
    highp float grid_smoothstep = 1.0 - smoothstep(smooth_range.x, smooth_range.y, lum_scaled);
    highp float param_3 = vDotMat_Grid_Sharpness;
    highp float param_4 = 0.00999999977648258209228515625;
    highp float param_5 = 16.0;
    highp float m = normalize_range(param_3, param_4, param_5);
    m = pow(m, 0.25);
    highp float dot_m_g_str = mix(global.DOT_M_G_STR * 0.4000000059604644775390625, global.DOT_M_G_STR, m);
    highp float grid_str = dot_m_g_str * grid_smoothstep;
    highp float fgrid_adpt = mix(1.0, fgrid, grid_str);
    return vec4(mix(vDotMat_Grid_Color, pixel, vec3(fgrid_adpt)), fgrid_adpt);
}

highp vec3 fn_pixel_content(inout highp vec2 coords)
{
    highp vec2 param = coords;
    coords = antiburn(param);
    highp vec2 warpedglow = vec2(0.0);
    warpedglow.y = texture(in_glow_pass, coords + vec2(delta_render_enabled() * 9.9999997473787516355514526367188e-06)).w;
    warpedglow.x = texture(in_glow_pass_x, coords).w;
    if (global.IN_GLOW_WARPSHARP_X < 0.0)
    {
        highp float freq = vPG_OriginalSize_tated_mul_pi.y * 2.0;
        if (vDo_Tate == 0.0)
        {
            warpedglow.x *= (0.25 - (0.75 * cos(coords.y * freq)));
        }
        else
        {
            warpedglow.y *= (0.25 - (0.75 * cos(coords.x * freq)));
        }
    }
    coords += warpedglow;
    highp vec3 pixel_out = texture(in_glow_pass, coords).xyz;
    highp float dot_mat_or_pixelgrid = 1.0;
    if (global.DO_PIXELGRID == 1.0)
    {
        highp float param_1 = 1.0;
        highp float param_2 = global.CONTRAST;
        highp float param_3 = global.BRIGHTNESS;
        highp float vMax_inLum = mix(1.0, apply_contrast_brightness(param_1, param_2, param_3) * max(global.IN_GLOW_POWER, 1.0), global.DO_CCORRECTION);
        highp vec2 param_4 = coords;
        highp vec3 param_5 = pixel_out;
        highp float param_6 = 0.0;
        highp float param_7 = vMax_inLum;
        highp vec4 _2145 = fn_pixel_grid(param_4, param_5, param_6, param_7);
        highp vec4 pixel_grid = _2145;
        dot_mat_or_pixelgrid = pixel_grid.w;
        pixel_out = pixel_grid.xyz;
    }
    if (global.DO_DOT_MATRIX == 1.0)
    {
        highp vec2 param_8 = coords;
        highp vec3 param_9 = pixel_out;
        highp vec4 pixel_dotmat = fn_pixel_dotmat(param_8, param_9);
        dot_mat_or_pixelgrid = pixel_dotmat.w;
        pixel_out = pixel_dotmat.xyz;
    }
    if (global.DO_HALO == 1.0)
    {
        highp vec3 pixel_haloed = texture(halo_pass, coords).xyz;
        pixel_out += (pixel_haloed * mix(dot_mat_or_pixelgrid, 1.0, params.HALO_VS_SCAN));
    }
    pixel_out = pow(max(pixel_out, vec3(0.0)), vec3(global.GAMMA_OUT));
    if (params.DO_BLOOM == 1.0)
    {
        highp vec3 bloomed = texture(bloom_pass_final, coords).xyz;
        highp vec3 bloomed_adj = mix(bloomed * (vec3(1.0) - pixel_out), bloomed, vec3(global.BLOOM_OVER_WHITE));
        pixel_out = bloomed_adj + pixel_out;
        if (global.BLOOM_BYPASS == 1.0)
        {
            pixel_out = bloomed_adj;
        }
    }
    return pixel_out;
}

highp vec2 overlay_image_coords(highp vec2 co)
{
    highp vec2 param = co + vec2(global.BACKDROP_OFFX, global.BACKDROP_OFFY);
    highp float param_1 = global.BACKDROP_ZOOM;
    return zoom(param, param_1);
}

highp vec4 pixel_overlay_image_stretch(highp sampler2D tex, inout highp vec2 co)
{
    highp vec2 param = co;
    co = overlay_image_coords(param);
    return texture(tex, co);
}

highp float random_fast(highp vec2 seed)
{
    highp float noise_out = fract(sin(dot(seed, vec2(12.98980045318603515625, 78.233001708984375))) * 43758.546875);
    return noise_out;
}

highp vec2 zoomout_coords(highp vec2 in_coords, highp float zoom_out)
{
    highp float zoom_1 = 1.0 + zoom_out;
    highp float zoffset = zoom_out * 0.5;
    return (in_coords * zoom_1) - vec2(zoffset);
}

highp vec2 tilt_bezel(inout highp vec2 co, highp float is_rotated, inout highp float btilt)
{
    btilt *= 1.230000019073486328125;
    highp float param = btilt;
    highp float param_1 = 0.0;
    highp float param_2 = is_rotated;
    highp float param_3 = 0.0;
    highp float param_4 = -btilt;
    highp float param_5 = is_rotated;
    highp vec2 r_tilt = vec2(mix_step(param, param_1, param_2), mix_step(param_3, param_4, param_5));
    highp vec2 tilt_min = vec2(1.0) - r_tilt;
    highp vec2 tilt_max = vec2(1.0) + r_tilt;
    highp float param_6 = co.y;
    highp float param_7 = tilt_min.x;
    highp float param_8 = tilt_max.x;
    highp float tilt_x_range = scale_to_range(param_6, param_7, param_8);
    highp float param_9 = co.x;
    highp float param_10 = tilt_min.y;
    highp float param_11 = tilt_max.y;
    highp float tilt_y_range = scale_to_range(param_9, param_10, param_11);
    co = vec2(0.5) + ((co - vec2(0.5)) / vec2(tilt_y_range * tilt_x_range));
    if (is_rotated > 0.5)
    {
        co -= vec2((btilt - (btilt * 0.319999992847442626953125)) * 0.5, 0.0);
    }
    else
    {
        co += vec2(0.0, (btilt - (btilt * 0.319999992847442626953125)) * 0.5);
    }
    return co;
}

highp vec2 get_scaled_coords_for_bezel(inout highp vec2 co, highp float isrotated)
{
    highp vec2 param = co;
    highp float param_1 = -global.BEZEL_FRAME_ZOOM;
    co = zoomout_coords(param, param_1);
    if (global.DO_TILT == 1.0)
    {
        highp vec2 param_2 = co;
        highp float param_3 = isrotated;
        highp float param_4 = global.TILT_X;
        highp vec2 _1140 = tilt_bezel(param_2, param_3, param_4);
        return _1140;
    }
    else
    {
        return co;
    }
}

bool is_first_outside_rect(highp vec2 point, highp vec4 rect)
{
    highp vec2 bounded = clamp(point, rect.xy, rect.zw);
    return any(notEqual(point, bounded));
}

bool is_bezel_paint_area(highp vec2 lcoords_for_bezel)
{
    highp vec2 param = lcoords_for_bezel;
    highp vec4 param_1 = vec4(0.0, 0.0, 1.0, 1.0);
    if (is_first_outside_rect(param, param_1))
    {
        return false;
    }
    highp vec2 param_2 = lcoords_for_bezel;
    highp vec4 param_3 = vec4(0.119999997317790985107421875, 0.119999997317790985107421875, 0.87999999523162841796875, 0.87999999523162841796875);
    if (is_first_inside_rect(param_2, param_3))
    {
        return false;
    }
    return true;
}

highp float smoothstep_fast(highp float edge0, highp float edge1, highp float x)
{
    return clamp((x - edge0) / (edge1 - edge0), 0.0, 1.0);
}

highp float fuzzyrect(highp vec2 uv, highp vec2 size, highp float radius, highp float blur)
{
    highp vec2 hSize = (size / vec2(2.0)) - vec2(radius);
    highp float d = length(max(abs(uv - vec2(0.5)), hSize) - hSize);
    highp float param = (-radius) - blur;
    highp float param_1 = (-radius) + blur;
    highp float param_2 = -d;
    return smoothstep_fast(param, param_1, param_2);
}

highp float create_ambi_colorize_shade(highp vec2 co)
{
    highp float blur = global.AMBI_OVER_BEZEL_SIZE;
    highp vec2 size = vec2(1.0, 1.019999980926513671875) - vec2(blur);
    highp float radius = 0.0;
    highp vec2 param = co;
    highp vec2 param_1 = size;
    highp float param_2 = radius;
    highp float param_3 = blur;
    return 1.0 - min(fuzzyrect(param, param_1, param_2, param_3) * 2.0, 1.0);
}

highp vec3 scale_to_range_vec3(highp vec3 x, highp float dmin, highp float dmax)
{
    return (x * (dmax - dmin)) + vec3(dmin);
}

highp vec3 bezel_color(highp float lum)
{
    highp vec3 col = vec3(global.BEZEL_R, global.BEZEL_G, global.BEZEL_B) + vec3(lum);
    highp float con_max = 0.5 * global.BEZEL_CON + 0.5;
    highp vec3 param = col;
    highp float param_1 = (-con_max) + 1.0;
    highp float param_2 = con_max;
    col = scale_to_range_vec3(param, param_1, param_2);
    return clamp(col, vec3(0.0), vec3(1.0));
}

highp vec3 rgb2hsv(highp vec3 c)
{
    highp vec4 K = vec4(0.0, -0.3333333432674407958984375, 0.666666686534881591796875, -1.0);
    highp vec4 p = mix(vec4(c.zy, K.wz), vec4(c.yz, K.xy), vec4(step(c.z, c.y)));
    highp vec4 q = mix(vec4(p.xyw, c.x), vec4(c.x, p.yzx), vec4(step(p.x, c.x)));
    highp float d = q.x - min(q.w, q.y);
    return vec3(abs(q.z + ((q.w - q.y) / ((6.0 * d) + 1.0000000133514319600180897396058e-10))), d / (q.x + 1.0000000133514319600180897396058e-10), q.x);
}

highp vec2 scale_to_range_vec2(highp vec2 x, highp float dmin, highp float dmax)
{
    return (x * (dmax - dmin)) + vec2(dmin);
}

highp vec3 hsv2rgb(highp vec3 c)
{
    highp vec4 K = vec4(1.0, 0.666666686534881591796875, 0.3333333432674407958984375, 3.0);
    highp vec3 p = abs((fract(c.xxx + K.xyz) * 6.0) - K.www);
    return mix(K.xxx, clamp(p - K.xxx, vec3(0.0), vec3(1.0)), vec3(c.y)) * c.z;
}

highp vec3 fn_pixel_nightify(highp vec3 color_in, highp float strength, highp vec3 ambilight)
{
    if (strength == 0.0)
    {
        return color_in;
    }
    highp vec3 param = color_in;
    highp vec3 color_hsv_in = rgb2hsv(param);
    highp vec3 strength_vec3 = vec3(strength) - ambilight;
    strength_vec3 = clamp(strength_vec3, vec3(0.0), vec3(1.0));
    highp vec3 color_hsv_min = color_hsv_in;
    highp vec2 param_1 = color_hsv_min.yz;
    highp float param_2 = -0.100000001490116119384765625;
    highp float param_3 = 0.100000001490116119384765625;
    highp vec2 _1174 = scale_to_range_vec2(param_1, param_2, param_3);
    color_hsv_min.y = _1174.x;
    color_hsv_min.z = _1174.y;
    highp vec3 param_4 = color_hsv_min;
    highp vec3 color_rgb_min = hsv2rgb(param_4);
    highp vec3 pixel_out = mix(color_in, color_rgb_min, strength_vec3);
    return pixel_out;
}

highp vec3 light_over_image(inout highp vec3 light, highp vec3 image, highp float black_illumination)
{
    light = vec3(max(max(image.x, image.y), image.z)) * (-light) + light;
    highp vec3 light_on_black = light * black_illumination;
    highp vec3 modulated_on_black = (image + (light * image)) + light_on_black;
    return modulated_on_black;
}

highp vec4 fn_pixel_bezel(highp vec2 coords_for_bezel, highp vec2 coords_for_mirror, highp float nightify_str, highp vec3 pixel_ambilight)
{
    highp float bezel_frame_lod = log2((2178.0 * (global.BEZEL_FRAME_ZOOM + 1.0)) * global.FinalViewportSize.w);
    highp vec4 bezel_in;
    if (global.BEZEL_USE_STRAIGHT < 0.5)
    {
        bezel_in = textureLod(monitor_body_curved, coords_for_bezel, bezel_frame_lod + global.DO_TILT);
    }
    else
    {
        bezel_in = textureLod(monitor_body_straight, coords_for_bezel, bezel_frame_lod + global.DO_TILT);
    }
    if (bezel_in.w == 0.0)
    {
        return vec4(0.0);
    }
    highp float lut_specular = bezel_in.y * global.BEZEL_SPCL_STRENGTH;
    highp float reflection_modifier = 0.0;
    highp vec4 pixel_mirrored = vec4(0.0);
    if (bezel_in.z > 0.0)
    {
        highp vec2 param = vTexCoord;
        highp float roughness = ((1.0 - clamp(lut_specular * 10.0, 0.0, 1.0)) * (random_fast(param) * (0.00185185181908309459686279296875 * global.BEZEL_ROUGHNESS))) - ((0.00185185181908309459686279296875 * global.BEZEL_ROUGHNESS) * 0.5);
        reflection_modifier = bezel_in.z;
        pixel_mirrored = texture(reflected_blurred_pass, coords_for_mirror + vec2(roughness));
        highp vec4 _2336 = pixel_mirrored;
        highp vec3 _2340 = _2336.xyz * (1.0 + lut_specular);
        pixel_mirrored.x = _2340.x;
        pixel_mirrored.y = _2340.y;
        pixel_mirrored.z = _2340.z;
        highp float _2348 = pixel_mirrored.w;
        highp vec4 _2349 = pixel_mirrored;
        highp vec3 _2352 = _2349.xyz + vec3(_2348);
        pixel_mirrored.x = _2352.x;
        pixel_mirrored.y = _2352.y;
        pixel_mirrored.z = _2352.z;
    }
    highp vec2 param_1 = coords_for_bezel;
    highp float ambi_colorize_shade = create_ambi_colorize_shade(param_1);
    highp vec3 ambi_over_bezel = ((pixel_ambilight * global.AMBI_OVER_BEZEL) * (bezel_in.w * ambi_colorize_shade)) * (1.0 - reflection_modifier);
    highp float param_2 = bezel_in.x;
    highp vec3 bezel_out = bezel_color(param_2);
    highp vec3 param_3 = bezel_out;
    highp float param_4 = nightify_str;
    highp vec3 param_5 = ambi_over_bezel;
    bezel_out = fn_pixel_nightify(param_3, param_4, param_5);
    bezel_out += (pixel_mirrored.xyz * reflection_modifier);
    highp vec3 param_6 = ambi_over_bezel;
    highp vec3 param_7 = bezel_out;
    highp float param_8 = params.AMBI_ADD_ON_BLACK;
    highp vec3 _2402 = light_over_image(param_6, param_7, param_8);
    bezel_out = _2402;
    if (lut_specular > 0.0)
    {
        highp vec3 pixel_avglum = texture(avglum_pass, coords_for_mirror).xyz;
        bezel_out += (pixel_avglum * lut_specular);
    }
    return vec4(bezel_out, bezel_in.w);
}

highp vec2 get_scaled_coords_aspect_fgbg(highp vec2 pTexCoord, inout highp vec4 destsize, highp float aspect_image, bool is_rotated_bg, highp float is_rotated_content, inout highp float aspect_content)
{
    highp vec2 scale = vec2(1.0);
    highp vec2 offst = vec2(0.0);
    if (is_rotated_bg)
    {
        highp vec4 _562 = destsize;
        destsize.x = _562.yx.x;
        destsize.y = _562.yx.y;
    }
    if (is_rotated_content == 1.0)
    {
        aspect_content = 1.0 / aspect_content;
    }
    highp vec2 off_adj = vec2(0.0);
    if (destsize.x > (destsize.y * aspect_content))
    {
        scale.x = destsize.x / (destsize.y * aspect_image);
        off_adj.x = (((-global.BG_IMAGE_OFFX) * (1.0 - (destsize.x / destsize.y))) / aspect_image) / global.BG_IMAGE_ZOOM;
    }
    else
    {
        scale.x = aspect_content * (1.0 / aspect_image);
        scale.y = (destsize.y / destsize.x) * aspect_content;
        off_adj.x = (((-global.BG_IMAGE_OFFX) * (1.0 - aspect_content)) / aspect_image) / global.BG_IMAGE_ZOOM;
        off_adj.y = ((-global.BG_IMAGE_OFFY) * (1.0 - ((destsize.y * aspect_content) / destsize.x))) / global.BG_IMAGE_ZOOM;
    }
    offst = ((scale * 0.5) + off_adj) - vec2(0.5);
    highp vec2 scale_coord = (pTexCoord * scale) - offst;
    return scale_coord;
}

highp vec4 textureLod_wrap(highp sampler2D tex, inout highp vec2 co, highp float lod, highp float wrap_mode)
{
    if (wrap_mode == 1.0)
    {
        highp vec2 param = co;
        highp vec4 param_1 = vec4(0.0, 0.0, 1.0, 1.0);
        if (is_first_outside_rect(param, param_1))
        {
            return vec4(0.0, 0.0, 0.0, 1.0);
        }
    }
    else
    {
        if (wrap_mode == 2.0)
        {
            co = clamp(co, vec2(0.0), vec2(1.0));
        }
        else
        {
            if (wrap_mode == 3.0)
            {
                co = mod(co, vec2(1.0));
            }
        }
    }
    return textureLod(tex, co, lod);
}

highp vec4 fn_pixel_fgbg_image(highp sampler2D smp, inout highp vec2 image_coords, inout highp float image_aspect)
{
    highp vec2 tex_size = vec2(textureSize(smp, 0));
    image_aspect = tex_size.x / tex_size.y;
    bool rotated_bg = global.BG_IMAGE_ROTATION > 3.5;
    highp vec2 param = vBg_img_coords;
    highp vec4 param_1 = global.FinalViewportSize;
    highp float param_2 = image_aspect;
    bool param_3 = rotated_bg;
    highp float param_4 = vIsRotated;
    highp float param_5 = vIn_aspect;
    highp vec2 _1929 = get_scaled_coords_aspect_fgbg(param, param_1, param_2, param_3, param_4, param_5);
    image_coords = _1929;
    highp float bg_over_lod = log2(tex_size.y * global.FinalViewportSize.w);
    highp vec2 param_6 = image_coords;
    highp float param_7 = bg_over_lod;
    highp float param_8 = global.BG_IMAGE_WRAP_MODE;
    highp vec4 _1946 = textureLod_wrap(smp, param_6, param_7, param_8);
    highp vec4 pixel_bgover = _1946;
    return pixel_bgover;
}

highp vec3 ambi_blend_image(inout highp vec4 image, highp vec3 ambi, highp float blend_mode)
{
    if (global.DO_AMBILIGHT == 0.0)
    {
        return image.xyz;
    }
    highp float image_alpha_adapted = image.w - (global.AMBI_BG_IMAGE_FORCE * global.AMBI_BG_IMAGE_BLEND_MODE);
    if (global.AMBI_BG_IMAGE_BLEND_MODE == 0.0)
    {
        highp vec4 _2004 = image;
        highp vec3 _2008 = mix(ambi, _2004.xyz, vec3(image_alpha_adapted));
        image.x = _2008.x;
        image.y = _2008.y;
        image.z = _2008.z;
    }
    else
    {
        highp vec3 ambi_alpha_masked = ambi * vec3(-image_alpha_adapted) + ambi;
        highp vec3 param = ambi_alpha_masked;
        highp vec3 param_1 = image.xyz;
        highp float param_2 = params.AMBI_ADD_ON_BLACK;
        highp vec3 _2033 = light_over_image(param, param_1, param_2);
        image.x = _2033.x;
        image.y = _2033.y;
        image.z = _2033.z;
    }
    return image.xyz;
}

highp vec2 get_scaled_coords_aspect(highp vec2 pTexCoord, inout highp vec4 destsize, highp float in_aspect, bool is_rotated)
{
    highp vec2 scale = vec2(1.0);
    highp vec2 offst = vec2(0.0);
    if (is_rotated)
    {
        highp vec4 _510 = destsize;
        destsize.x = _510.yx.x;
        destsize.y = _510.yx.y;
    }
    if (destsize.x > (destsize.y * in_aspect))
    {
        scale.x = destsize.x / (destsize.y * in_aspect);
    }
    else
    {
        scale.y = destsize.y / (destsize.x / in_aspect);
    }
    offst = (scale * 0.5) - vec2(0.5);
    highp vec2 scale_coord = (pTexCoord * scale) - offst;
    return scale_coord;
}

highp vec3 pixel_backdrop_image(highp sampler2D tex, highp vec2 unrotated_coords, highp vec4 output_size)
{
    highp vec2 backdrop_offset = vec2(global.BACKDROP_OFFX, global.BACKDROP_OFFY);
    highp vec2 backdrop_tex_size = vec2(textureSize(tex, 0));
    highp vec2 param = unrotated_coords + backdrop_offset;
    highp vec4 param_1 = output_size;
    highp float param_2 = backdrop_tex_size.x / backdrop_tex_size.y;
    bool param_3 = false;
    highp vec2 _1082 = get_scaled_coords_aspect(param, param_1, param_2, param_3);
    highp vec2 backdrop_coords = _1082;
    highp vec2 param_4 = backdrop_coords;
    highp float param_5 = global.BACKDROP_ZOOM;
    backdrop_coords = zoom(param_4, param_5);
    return texture(tex, backdrop_coords).xyz;
}

void main()
{
    bool skipframe = false;
    if (skip_subframe())
    {
        skipframe = true;
    }
    if (fps_halver_is_skipped_frame())
    {
        skipframe = true;
    }
    if (skipframe)
    {
        highp vec3 _2444 = texture(final_passFeedback, vOutputCoord).xyz;
        FragColor.x = _2444.x;
        FragColor.y = _2444.y;
        FragColor.z = _2444.z;
        return;
    }
    highp vec2 co_content = vTexCoord;
    if (global.DO_TILT == 1.0)
    {
        highp vec2 param = co_content;
        highp float param_1 = vIsRotated;
        highp float param_2 = global.TILT_X;
        highp vec2 _2467 = tilt(param, param_1, param_2);
        co_content = _2467;
    }
    if (curvature_needed() > 0.0)
    {
        highp vec2 param_3 = co_content;
        highp vec2 param_4 = vec2(global.GEOM_WARP_X, global.GEOM_WARP_Y * float(need_NO_integer_scale()));
        highp float param_5 = 0.5;
        co_content = Warp_koko(param_3, param_4, param_5);
    }
    highp float content_mask = 0.0;
    if (global.DO_CURVATURE == 1.0)
    {
        highp vec2 param_6 = co_content;
        highp float _2493 = fn_border(param_6);
        content_mask = _2493;
    }
    else
    {
        highp vec2 param_7 = co_content;
        highp vec4 param_8 = vec4(0.0, 0.0, 1.0, 1.0);
        content_mask = float(is_first_inside_rect(param_7, param_8));
    }
    highp vec2 param_9 = co_content;
    highp float param_10 = 1.25;
    highp vec2 co_mirror = zoom(param_9, param_10);
    if (global.DO_GAME_GEOM_OVERRIDE == 1.0)
    {
        highp vec2 param_11 = co_content;
        highp float param_12 = global.GAME_GEOM_ASPECT;
        highp float param_13 = vIn_aspect;
        highp float param_14 = global.GAME_GEOM_VSHIFT;
        highp float param_15 = global.GAME_GEOM_HSHIFT;
        highp float param_16 = global.GAME_GEOM_ZOOM;
        highp vec2 _2531 = content_geom_override_zoom(param_11, param_12, param_13, param_14, param_15, param_16);
        co_content = _2531;
    }
    if (delta_render_enabled() == 1.0)
    {
        bool reuse_old = false;
        if ((vDeltaRenderOk > 0.0) && (content_mask > 0.999989986419677734375))
        {
            bool _2547 = vDeltaRenderOk > 0.0;
            bool _2555;
            if (_2547)
            {
                _2555 = texture(in_glow_pass, co_content).w == 0.0;
            }
            else
            {
                _2555 = _2547;
            }
            reuse_old = _2555;
        }
        if (reuse_old)
        {
            highp vec3 _2562 = texture(final_passFeedback, vOutputCoord).xyz;
            FragColor.x = _2562.x;
            FragColor.y = _2562.y;
            FragColor.z = _2562.z;
            return;
        }
    }
    if (global.DO_DYNZOOM > 0.0)
    {
        highp vec2 param_17 = co_content;
        highp float param_18 = get_dyn_zoom(avglum_pass);
        co_content = zoom(param_17, param_18);
    }
    if (global.AUTOCROP_MAX > 0.0)
    {
        highp vec2 param_19 = co_content;
        highp float param_20 = get_autocrop_zoom(avglum_pass);
        co_content = zoom(param_19, param_20);
    }
    highp vec3 pixel_ambi = vec3(0.0);
    highp vec3 pixel_under_content = vec3(0.0);
    highp vec3 pixel_out = vec3(0.0);
    if (content_mask > 0.5)
    {
        highp vec2 param_21 = co_content;
        highp vec3 _2600 = fn_pixel_content(param_21);
        pixel_out = _2600;
        if ((global.DO_BACKDROP * global.BACKDROP_JUST_TUBE) > 0.0)
        {
            highp vec3 blended = vec3(0.0);
            highp vec2 param_22 = co_content;
            highp vec4 _2616 = pixel_overlay_image_stretch(backdrop, param_22);
            highp vec4 backdrop_img = _2616;
            if (global.BACKDROP_BLEND_MODE == 1.0)
            {
                blended = (pixel_out + vec3(global.DO_BACKDROP)) * backdrop_img.xyz;
            }
            else
            {
                blended = pixel_out + ((backdrop_img.xyz * global.DO_BACKDROP) * (vec3(1.0) - pixel_out));
            }
            pixel_out = mix(pixel_out, blended, vec3(backdrop_img.w));
        }
        if ((global.DO_SPOT + global.DO_VIGNETTE) > 0.0)
        {
            highp vec2 param_23 = vTexCoord;
            highp float perlin = (random_fast(param_23) - 0.5) * 0.0039215688593685626983642578125;
            highp vec2 vignette_spot = texture(helper_pass, vTexCoord).zw;
            pixel_out *= vignette_spot.x;
            pixel_out = mix(pixel_out + vec3(abs(perlin)), pixel_out + vec3(content_mask), vec3(vignette_spot.y));
        }
    }
    else
    {
        bool skip_border = false;
        bool skip_because_is_subframe = false;
        if (skip_border)
        {
            highp vec3 _2698 = texture(final_passFeedback, vOutputCoord).xyz;
            FragColor.x = _2698.x;
            FragColor.y = _2698.y;
            FragColor.z = _2698.z;
            return;
        }
        if (global.DO_AMBILIGHT == 1.0)
        {
            pixel_ambi = texture(ambi_temporal_pass, vOutputCoord).xyz;
            if (global.DO_BG_IMAGE != 1.0)
            {
                highp float dynamicseed = mod(float(params.FrameCount), 30.00009918212890625);
                highp vec2 param_24 = vTexCoord * dynamicseed;
                highp float anoise1 = random_fast(param_24) * (-0.0141176469624042510986328125);
                anoise1 = (-anoise1) * pixel_ambi.y + anoise1;
                pixel_ambi += vec3(anoise1);
            }
            pixel_under_content = vec3(-content_mask) * pixel_ambi + pixel_ambi;
        }
    }
    pixel_out *= content_mask;
    highp float content_and_bezel_mask = content_mask;
    highp vec2 co_bezel = vec2(0.0);
    if (global.DO_BEZEL == 1.0)
    {
        highp vec2 param_25 = vTexCoord;
        highp float param_26 = vIsRotated;
        highp vec2 _2770 = get_scaled_coords_for_bezel(param_25, param_26);
        co_bezel = _2770;
        highp vec2 param_27 = co_bezel;
        if (is_bezel_paint_area(param_27))
        {
            highp vec2 param_28 = co_bezel;
            highp vec2 param_29 = co_mirror;
            highp float param_30 = global.BG_IMAGE_NIGHTIFY * global.DO_BG_IMAGE;
            highp vec3 param_31 = pixel_ambi;
            highp vec4 pixel_bezel = fn_pixel_bezel(param_28, param_29, param_30, param_31);
            pixel_out = mix(pixel_out, pixel_bezel.xyz, vec3(pixel_bezel.w));
            highp vec2 param_32 = co_bezel;
            highp vec4 param_33 = vec4(0.0599999986588954925537109375, 0.0599999986588954925537109375, 0.939999997615814208984375, 0.939999997615814208984375);
            highp float rect_bezel = float(is_first_inside_rect(param_32, param_33));
            content_and_bezel_mask = max(pixel_bezel.w, rect_bezel);
        }
    }
    bool _2813 = global.DO_BG_IMAGE == 1.0;
    bool _2820;
    if (_2813)
    {
        _2820 = global.BG_IMAGE_OVER == 0.0;
    }
    else
    {
        _2820 = _2813;
    }
    if (_2820 && (content_and_bezel_mask < 1.0))
    {
        highp vec2 param_34;
        highp float param_35;
        highp vec4 _2832 = fn_pixel_fgbg_image(bg_under, param_34, param_35);
        highp vec2 image_coords = param_34;
        highp float image_size = param_35;
        highp vec4 pixel_bg_image = _2832;
        highp vec3 anti_nightify_ambi = (pixel_ambi * global.AMBI_BG_IMAGE_BLEND_MODE) * max(global.AMBI_BG_IMAGE_FORCE, 1.0 - pixel_bg_image.w);
        highp vec3 param_36 = pixel_bg_image.xyz;
        highp float param_37 = global.BG_IMAGE_NIGHTIFY;
        highp vec3 param_38 = anti_nightify_ambi;
        highp vec3 _2855 = fn_pixel_nightify(param_36, param_37, param_38);
        pixel_bg_image.x = _2855.x;
        pixel_bg_image.y = _2855.y;
        pixel_bg_image.z = _2855.z;
        highp vec4 param_39 = pixel_bg_image;
        highp vec3 param_40 = pixel_ambi;
        highp float param_41 = global.AMBI_BG_IMAGE_BLEND_MODE;
        highp vec3 _2869 = ambi_blend_image(param_39, param_40, param_41);
        pixel_bg_image.x = _2869.x;
        pixel_bg_image.y = _2869.y;
        pixel_bg_image.z = _2869.z;
        pixel_under_content = pixel_bg_image.xyz;
    }
    pixel_out = mix(pixel_under_content, pixel_out, vec3(content_and_bezel_mask));
    highp float pixel_fg_image_alpha = 0.0;
    if ((global.DO_BG_IMAGE + global.BG_IMAGE_OVER) == 2.0)
    {
        highp vec2 param_42;
        highp float param_43;
        highp vec4 _2898 = fn_pixel_fgbg_image(bg_over, param_42, param_43);
        highp vec2 image_coords_1 = param_42;
        highp float image_aspect = param_43;
        highp vec4 pixel_fg_image = _2898;
        highp vec3 anti_nightify_ambi_1 = (pixel_ambi * global.AMBI_BG_IMAGE_BLEND_MODE) * max(global.AMBI_BG_IMAGE_FORCE, 1.0 - pixel_fg_image.w);
        highp vec3 param_44 = pixel_fg_image.xyz;
        highp float param_45 = global.BG_IMAGE_NIGHTIFY;
        highp vec3 param_46 = anti_nightify_ambi_1;
        highp vec3 _2921 = fn_pixel_nightify(param_44, param_45, param_46);
        pixel_fg_image.x = _2921.x;
        pixel_fg_image.y = _2921.y;
        pixel_fg_image.z = _2921.z;
        if ((global.DO_AMBILIGHT + global.AMBI_BG_IMAGE_BLEND_MODE) == 2.0)
        {
            highp vec2 param_47 = co_bezel;
            highp float ambi_mask = create_ambi_colorize_shade(param_47);
            highp float alpha_selective = clamp(pixel_fg_image.w + (1.0 - content_and_bezel_mask), 0.0, 1.0);
            pixel_out = mix(pixel_out, pixel_fg_image.xyz, vec3(alpha_selective));
            highp float fg_image_alpha_adapted = max(pixel_fg_image.w - global.AMBI_BG_IMAGE_FORCE, 0.0);
            highp vec3 light = (pixel_ambi * ambi_mask) * (1.0 - fg_image_alpha_adapted);
            highp vec3 param_48 = light;
            highp vec3 param_49 = pixel_out;
            highp float param_50 = params.AMBI_ADD_ON_BLACK;
            highp vec3 _2974 = light_over_image(param_48, param_49, param_50);
            pixel_out = _2974;
        }
        else
        {
            pixel_out = mix(pixel_out, pixel_fg_image.xyz, vec3(pixel_fg_image.w));
        }
        pixel_fg_image_alpha = pixel_fg_image.w;
        if (content_and_bezel_mask < 1.0)
        {
        }
    }
    if (((1.0 - global.BACKDROP_JUST_TUBE) + global.DO_BACKDROP) > 1.0)
    {
        highp vec2 param_51 = vUnrotated_Output_coords;
        highp vec4 param_52 = global.FinalViewportSize;
        highp vec3 backdrop_img_1 = pixel_backdrop_image(backdrop, param_51, param_52);
        pixel_out += (backdrop_img_1 * (1.0 - pixel_fg_image_alpha));
    }
    if (params.OriginalSize.x < 4.0)
    {
        FragColor.x = 0.0;
        FragColor.y = 0.0;
        FragColor.z = 0.0;
        return;
    }
    FragColor.x = pixel_out.x;
    FragColor.y = pixel_out.y;
    FragColor.z = pixel_out.z;
}

