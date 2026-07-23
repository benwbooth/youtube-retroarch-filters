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

uniform highp sampler2D colortools_and_ntsc_pass;
uniform highp sampler2D colortools_and_ntsc_passFeedback;
uniform highp sampler2D helper_passFeedback;
uniform highp sampler2D monitor_body_curved;

flat in highp float vUniformity_return_current;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord_rotated_maybe;
flat in highp float vIsRotated;
flat in highp float vIn_aspect;
flat in highp float vEnough_res_y;

bool skip_subframe()
{
    return false;
}

bool fps_halver_is_skipped_frame()
{
    return false;
}

bool is_skipped_frame()
{
    if (skip_subframe())
    {
        return true;
    }
    if (fps_halver_is_skipped_frame())
    {
        return true;
    }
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

highp vec2 get_curved_coords(inout highp vec2 co)
{
    if (curvature_needed() > 0.0)
    {
        highp vec2 param = co;
        highp vec2 param_1 = vec2(global.GEOM_WARP_X, global.GEOM_WARP_Y * float(need_NO_integer_scale()));
        highp float param_2 = 0.5;
        co = Warp_koko(param, param_1, param_2);
    }
    return co;
}

highp float map_range(highp float value, highp float min_in, highp float max_in, highp float min_out, highp float max_out)
{
    return min_out + (((value - min_in) * (max_out - min_out)) / (max_in - min_in));
}

highp vec2 zoom(highp vec2 co, highp float zoom_factor)
{
    return vec2(0.5) + ((co - vec2(0.5)) / vec2(zoom_factor));
}

highp float vignette(inout highp vec2 co)
{
    highp vec2 param = co;
    highp float param_1 = 1.0499999523162841796875;
    co = zoom(param, param_1);
    highp float s = mix(0.300000011920928955078125, 0.800000011920928955078125, abs(global.V_SHAPE));
    highp float pillow_exp = mix(0.0, 0.300000011920928955078125, 1.0 - abs(global.V_SHAPE));
    highp vec2 xo = vec2(1.0) - abs((co * 2.0) - vec2(1.0));
    xo = pow(xo, vec2(pillow_exp));
    highp vec2 pillow = smoothstep(vec2(s), vec2(0.89999997615814208984375), xo);
    highp vec2 vignette_1 = cos((co - vec2(0.5)) / vec2(global.V_SIZE));
    if (global.V_SHAPE < 0.0)
    {
        vignette_1.y = 1.0;
        pillow.y = 1.0;
    }
    return (vignette_1.x * vignette_1.y) * (pillow.x * pillow.y);
}

highp float screen_uniformity(inout highp vec2 co)
{
    highp vec4 subscale = vec4(5.0, 3.0, 7.0, 4.0);
    co *= 1.0;
    highp float t = float(params.FrameCount) * 0.004999999888241291046142578125;
    highp float uniformity = sin((co.x * subscale.x) + t) * cos((co.y * subscale.y) - t);
    uniformity += (sin((co.y * subscale.z) * sin(t * 0.5)) * cos((co.x * subscale.w) + t));
    uniformity *= uniformity;
    highp float param = uniformity;
    highp float param_1 = -1.0;
    highp float param_2 = 1.0;
    highp float param_3 = global.UNIFORMITY;
    highp float param_4 = ((1.0 - global.UNIFORMITY) / 2.5) + 1.0;
    uniformity = map_range(param, param_1, param_2, param_3, param_4);
    highp vec2 param_5 = co;
    highp float _454 = vignette(param_5);
    return uniformity * _454;
}

bool bdelta_render_enabled()
{
    return false;
}

highp float rgb_to_gray(highp vec3 rgb)
{
    return dot(rgb, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
}

bool DR_uniformity_safe_update()
{
    highp vec3 param = textureLod(colortools_and_ntsc_pass, vec2(0.5), 20.0).xyz;
    highp float present_avg_lum = rgb_to_gray(param);
    if (present_avg_lum < 0.01960784383118152618408203125)
    {
        return true;
    }
    highp vec3 param_1 = textureLod(colortools_and_ntsc_passFeedback, vec2(0.5), 20.0).xyz;
    highp float past_avg_lum = rgb_to_gray(param_1);
    highp float diff_avg_lum = abs(past_avg_lum - present_avg_lum);
    return diff_avg_lum >= 0.300000011920928955078125;
}

highp float screen_uniformity_wrap(highp vec2 co)
{
    highp vec2 param = co;
    highp float _494 = screen_uniformity(param);
    highp float current_uniformity = _494;
    if (!bdelta_render_enabled())
    {
        return current_uniformity;
    }
    if (vUniformity_return_current == 1.0)
    {
        return current_uniformity;
    }
    if (DR_uniformity_safe_update())
    {
        return current_uniformity;
    }
    if (float(params.FrameCount) < 10.0)
    {
        return current_uniformity;
    }
    if (any(notEqual(global.colortools_and_ntsc_passFeedbackSize, global.colortools_and_ntsc_passSize)))
    {
        return current_uniformity;
    }
    return texture(helper_passFeedback, vTexCoord).z;
}

void main()
{
    if (is_skipped_frame())
    {
        return;
    }
    FragColor = vec4(0.0);
    highp vec2 co = vTexCoord_rotated_maybe;
    if (global.DO_TILT == 1.0)
    {
        highp vec2 param = co;
        highp float param_1 = vIsRotated;
        highp float param_2 = global.TILT_X;
        highp vec2 _591 = tilt(param, param_1, param_2);
        co = _591;
    }
    highp vec2 param_3 = co;
    highp vec2 _594 = get_curved_coords(param_3);
    co = _594;
    FragColor.z = 1.0;
    FragColor.w = 0.0;
    if (global.DO_VIGNETTE == 1.0)
    {
        highp vec2 param_4 = co;
        FragColor.z = screen_uniformity_wrap(param_4);
    }
    if (global.DO_SPOT == 1.0)
    {
        highp float dist = length(vec2((vTexCoord_rotated_maybe.x - 0.5) * vIn_aspect, vTexCoord_rotated_maybe.y - 0.5) + vec2(global.S_POSITION_X * vIn_aspect, global.S_POSITION_Y));
        FragColor.w = smoothstep(global.S_SIZE, 0.0, dist) * global.S_POWER;
    }
}

