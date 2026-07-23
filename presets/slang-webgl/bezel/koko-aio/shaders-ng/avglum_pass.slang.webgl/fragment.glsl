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
uniform highp sampler2D avglum_passFeedback;
uniform highp sampler2D colortools_and_ntsc_passFeedback;
uniform highp sampler2D halo_pre_gamma_passFeedback;

flat in highp vec2 vFuzzy_main_pass_stage_1;
in highp vec2 vTexCoord;
flat in highp float vResSwitch_res_changed;
flat in highp float vDo_dynzoom;
flat in highp float vResChanged;
flat in highp float vAvglum_needed;
flat in highp float vDo_autocrop;
in highp vec2 vTexCoord_scaled;
layout(location = 0) out highp vec4 FragColor;
flat in highp float lod;

bool is_first_inside_rect(highp vec2 point, highp vec4 rect)
{
    highp vec2 bounded = clamp(point, rect.xy, rect.zw);
    return all(equal(point, bounded));
}

highp float get_fps(highp sampler2D estimatesampler)
{
    return 60.0;
}

bool low_fps(highp sampler2D estimatesampler)
{
    highp float fps = get_fps(estimatesampler);
    return fps < 40.0;
}

highp float rgb_to_gray(highp vec3 rgb)
{
    return dot(rgb, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
}

bool scene_changed(highp sampler2D pre_smp, highp sampler2D cur_smp, highp float threshold)
{
    highp vec3 pre_mip = textureLod(pre_smp, vec2(0.5), 20.0).xyz;
    highp vec3 cur_mip = textureLod(cur_smp, vec2(0.5), 20.0).xyz;
    if (vResChanged == 1.0)
    {
        return true;
    }
    highp vec3 param = pre_mip;
    highp float pre_v = rgb_to_gray(param);
    highp vec3 param_1 = cur_mip;
    highp float cur_v = rgb_to_gray(param_1);
    highp float diff_v = cur_v - pre_v;
    if (pre_v < 0.007843137718737125396728515625)
    {
        if (pre_v < cur_v)
        {
            return true;
        }
    }
    highp float diff_v_abs = abs(diff_v);
    if (diff_v_abs >= threshold)
    {
        return true;
    }
    return false;
}

highp float quasirandom(highp float n)
{
    return fract(n * 0.754877626895904541015625);
}

highp float scale_to_range(highp float x, highp float dmin, highp float dmax)
{
    return ((dmax - dmin) * x) + dmin;
}

highp float get_next_autocrop_amount(highp float max_autocrop_amount)
{
    highp float size_max = max(params.OriginalSize.x, params.OriginalSize.y);
    highp float next_line_step = 1.0 / size_max;
    highp vec2 d = (params.OriginalSize.zw * 0.5) * (1.0 + (global.AUTOCROP_MIN * 2.0));
    highp vec3 ref = textureLod(colortools_and_ntsc_pass, d, 0.0).xyz;
    highp float ref_lum = (ref.x + ref.y) + ref.z;
    highp float max_crop_lines = (size_max * (max_autocrop_amount - 1.0)) / (2.0 * max_autocrop_amount);
    for (highp float croppedlines = global.AUTOCROP_MIN; croppedlines < max_crop_lines; croppedlines += 1.0)
    {
        highp float fuzzy = global.AUTOCROP_SAMPLE_SIZE;
        highp vec3 smp_sum = vec3(0.0);
        highp float _394 = float(params.FrameCount);
        for (highp float x = _394; x < (float(params.FrameCount) + global.AUTOCROP_SAMPLES); x += 1.0)
        {
            highp float param = x;
            highp float param_1 = quasirandom(param);
            highp float param_2 = d.x;
            highp float param_3 = 1.0 - d.x;
            smp_sum += textureLod(colortools_and_ntsc_pass, vec2(scale_to_range(param_1, param_2, param_3), 0.0 + (next_line_step * croppedlines)), fuzzy).xyz;
        }
        highp float line_lum = ((smp_sum.x + smp_sum.y) + smp_sum.z) / global.AUTOCROP_SAMPLES;
        if (abs(ref_lum - line_lum) > 0.0039215688593685626983642578125)
        {
            return size_max / (size_max - (croppedlines * 2.0));
        }
        smp_sum = vec3(0.0);
        highp float _464 = float(params.FrameCount);
        for (highp float x_1 = _464; x_1 < (float(params.FrameCount) + global.AUTOCROP_SAMPLES); x_1 += 1.0)
        {
            highp float param_4 = x_1;
            highp float param_5 = quasirandom(param_4);
            highp float param_6 = d.x;
            highp float param_7 = 1.0 - d.x;
            smp_sum += textureLod(colortools_and_ntsc_pass, vec2(scale_to_range(param_5, param_6, param_7), 0.999989986419677734375 - (next_line_step * croppedlines)), fuzzy).xyz;
        }
        line_lum = ((smp_sum.x + smp_sum.y) + smp_sum.z) / global.AUTOCROP_SAMPLES;
        if (abs(ref_lum - line_lum) > 0.0039215688593685626983642578125)
        {
            return size_max / (size_max - (croppedlines * 2.0));
        }
        smp_sum = vec3(0.0);
        highp float _532 = float(params.FrameCount);
        for (highp float y = _532; y < (float(params.FrameCount) + global.AUTOCROP_SAMPLES); y += 1.0)
        {
            highp float param_8 = y;
            highp float param_9 = quasirandom(param_8);
            highp float param_10 = d.y;
            highp float param_11 = 1.0 - d.y;
            smp_sum += textureLod(colortools_and_ntsc_pass, vec2(0.0 + (next_line_step * croppedlines), scale_to_range(param_9, param_10, param_11)), fuzzy).xyz;
        }
        line_lum = ((smp_sum.x + smp_sum.y) + smp_sum.z) / global.AUTOCROP_SAMPLES;
        if (abs(ref_lum - line_lum) > 0.0039215688593685626983642578125)
        {
            return size_max / (size_max - (croppedlines * 2.0));
        }
        smp_sum = vec3(0.0);
        highp float _599 = float(params.FrameCount);
        for (highp float y_1 = _599; y_1 < (float(params.FrameCount) + global.AUTOCROP_SAMPLES); y_1 += 1.0)
        {
            highp float param_12 = y_1;
            highp float param_13 = quasirandom(param_12);
            highp float param_14 = d.y;
            highp float param_15 = 1.0 - d.y;
            smp_sum += textureLod(colortools_and_ntsc_pass, vec2(0.999989986419677734375 - (next_line_step * croppedlines), scale_to_range(param_13, param_14, param_15)), fuzzy).xyz;
        }
        line_lum = ((smp_sum.x + smp_sum.y) + smp_sum.z) / global.AUTOCROP_SAMPLES;
        if (abs(ref_lum - line_lum) > 0.0039215688593685626983642578125)
        {
            return size_max / (size_max - (croppedlines * 2.0));
        }
    }
    return max_autocrop_amount;
}

highp float get_autocrop()
{
    highp float previous_autocrop_amount = global.AUTOCROP_MAX + 1.0;
    if (params.FrameCount < 30u)
    {
        previous_autocrop_amount = global.AUTOCROP_MAX + 1.0;
    }
    else
    {
        previous_autocrop_amount = texture(avglum_passFeedback, vec2(0.125)).w;
    }
    highp float param = global.AUTOCROP_STEADINESS;
    highp float next_autocrop_amount;
    if (scene_changed(colortools_and_ntsc_passFeedback, colortools_and_ntsc_pass, param))
    {
        highp float param_1 = global.AUTOCROP_MAX + 1.0;
        next_autocrop_amount = get_next_autocrop_amount(param_1);
        return next_autocrop_amount;
    }
    else
    {
        previous_autocrop_amount = texture(avglum_passFeedback, vec2(0.125)).w;
        highp float param_2 = previous_autocrop_amount;
        next_autocrop_amount = get_next_autocrop_amount(param_2);
        highp float r = mix(previous_autocrop_amount, next_autocrop_amount, global.AUTOCROP_TRANSITION_SPEED);
        return clamp(r, 1.0, global.AUTOCROP_MAX + 1.0);
    }
}

highp vec3 apply_fuzzy_main_pass_stage_2(highp vec3 pixel_in, highp vec2 stage1)
{
    return pow(pixel_in, vec3(stage1.y)) * stage1.x;
}

highp float get_avg_lum_from_mip()
{
    highp vec3 mip = textureLod(colortools_and_ntsc_pass, vec2(0.5), 20.0).xyz;
    highp vec3 param = mip;
    highp vec2 param_1 = vFuzzy_main_pass_stage_1;
    mip = apply_fuzzy_main_pass_stage_2(param, param_1);
    highp vec3 param_2 = mip;
    return rgb_to_gray(param_2);
}

highp float get_avg_lum_from_mip_nocc()
{
    highp vec3 mip = textureLod(colortools_and_ntsc_pass, vec2(0.5), 20.0).xyz;
    highp vec3 param = mip;
    return rgb_to_gray(param);
}

highp float get_avglum()
{
    highp vec2 param = vTexCoord;
    highp vec4 param_1 = vec4(0.64999997615814208984375, 0.64999997615814208984375, 0.85000002384185791015625, 0.85000002384185791015625);
    bool smoothed_sampling_co_dynzoom = is_first_inside_rect(param, param_1);
    if (smoothed_sampling_co_dynzoom)
    {
        highp float prev_lum = texture(avglum_passFeedback, vec2(0.75)).w;
        highp float myframecount = float(params.FrameCount);
        highp float transition_speed_breathing = 0.20000000298023223876953125;
        if (myframecount < 10.0)
        {
            prev_lum = (-1.0) / ((global.DO_DYNZOOM + 9.9999997473787516355514526367188e-06) * 5.0);
        }
        if (vResSwitch_res_changed == 1.0)
        {
            prev_lum -= (1.75 - global.RESSWITCH_SYNC_SPEED);
        }
        return mix(prev_lum, get_avg_lum_from_mip(), transition_speed_breathing) * vDo_dynzoom;
    }
    highp vec2 param_2 = vTexCoord;
    highp vec4 param_3 = vec4(0.4000000059604644775390625, 0.4000000059604644775390625, 0.60000002384185791015625, 0.60000002384185791015625);
    bool smoothed_sampling_co_nocc = is_first_inside_rect(param_2, param_3);
    if (smoothed_sampling_co_nocc)
    {
        highp float transition_speed_adaptive_black = 0.100000001490116119384765625;
        return mix(texture(avglum_passFeedback, vec2(0.5)).w, get_avg_lum_from_mip_nocc(), transition_speed_adaptive_black);
    }
    highp vec2 param_4 = vTexCoord;
    highp vec4 param_5 = vec4(0.2125000059604644775390625, 0.2125000059604644775390625, 0.4124999940395355224609375, 0.4124999940395355224609375);
    bool instant_sampling_no_cc = is_first_inside_rect(param_4, param_5);
    if (instant_sampling_no_cc)
    {
        highp float transition_speed_adaptive_black_1 = 0.100000001490116119384765625;
        return get_avg_lum_from_mip_nocc();
    }
    return get_avg_lum_from_mip();
}

void main()
{
    if (vAvglum_needed == 0.0)
    {
        return;
    }
    highp vec4 pixel_out;
    pixel_out.w = 1.0;
    highp vec2 param = vTexCoord;
    highp vec4 param_1 = vec4(0.88999998569488525390625, 0.88999998569488525390625, 0.910000026226043701171875, 0.910000026226043701171875);
    if (is_first_inside_rect(param, param_1))
    {
        if (vResSwitch_res_changed == 1.0)
        {
            pixel_out.w = 1.0;
        }
        else
        {
            highp vec2 early_late_cut = vec2(0.039999999105930328369140625, 2.0);
            if (low_fps(halo_pre_gamma_passFeedback))
            {
                early_late_cut *= 2.0;
            }
            highp float t = texture(avglum_passFeedback, vTexCoord).w;
            if (t >= global.RESSWITCH_SYNC_SPEED)
            {
                pixel_out.w = clamp(t - early_late_cut.x, 0.0, 1.0);
            }
            else
            {
                pixel_out.w = t / early_late_cut.y;
            }
        }
    }
    else
    {
        highp vec2 param_2 = vTexCoord;
        highp vec4 param_3 = vec4(0.115000002086162567138671875, 0.115000002086162567138671875, 0.13500000536441802978515625, 0.13500000536441802978515625);
        if (is_first_inside_rect(param_2, param_3))
        {
            if (vDo_autocrop == 1.0)
            {
                pixel_out.w = get_autocrop();
            }
        }
        else
        {
            pixel_out.w = get_avglum();
        }
    }
    if (global.DO_BEZEL > 0.0)
    {
        highp vec3 _813 = textureLod(colortools_and_ntsc_pass, vTexCoord_scaled, 4.0).xyz;
        pixel_out.x = _813.x;
        pixel_out.y = _813.y;
        pixel_out.z = _813.z;
    }
    FragColor = pixel_out;
}

