#version 300 es
struct UBO
{
    mat4 MVP;
    vec4 FinalViewportSize;
    vec4 final_passFeedbackSize;
    vec4 in_glow_passSize;
    vec4 placeholder;
    vec4 avglum_passSize;
    vec4 upscale_passSize;
    vec4 colortools_and_ntsc_passSize;
    vec4 colortools_and_ntsc_passFeedbackSize;
    float COLOR_MONO_COLORIZE;
    float COLOR_MONO_HUE1;
    float COLOR_MONO_HUE2;
    float COLOR_MONO_HUE_BIAS;
    float DO_IN_GLOW;
    float DO_HALO;
    float DO_CCORRECTION;
    float IN_GLOW_BIAS;
    float IN_GLOW_SPREAD;
    float IN_GLOW_W;
    float IN_GLOW_H;
    float IN_GLOW_POWER;
    float IN_GLOW_GAMMA;
    float BLOOM_MIX;
    float BLOOM_EYE_ADPT_SRT;
    float BLOOM_SOFT_LIMITER;
    float BLOOM_SIZE;
    float BLOOM_GAMMA;
    float BLOOM_BYPASS;
    float BLOOM_POWER;
    float BLOOM_HALATION_MIX;
    float BLOOM_OVER_WHITE;
    float BLOOM_GAMMA_OUT;
    float DO_FXAA;
    float DO_CVBS_BLEED;
    float CVBS_BLEED_SAMPLES;
    float CVBS_BLEED_COARSE;
    float CVBS_BLEED_ADJUST;
    float CVBS_BLEED_PAL;
    float DO_PPERSISTENCE;
    float PPERSISTENCE_START;
    float PPERSISTENCE_END;
    float GAMMA_OUT;
    float SATURATION;
    float LUMINANCE;
    float VIBRANCE;
    float CONTRAST;
    float ADAPTIVE_BLACK;
    float BRIGHTNESS;
    float TEMPERATURE;
    float DO_CURVATURE;
    float GEOM_WARP_X;
    float GEOM_WARP_Y;
    float GEOM_CORNER_SIZE;
    float GEOM_CORNER_SMOOTH;
    float DO_BEZEL;
    float BEZEL_R;
    float BEZEL_G;
    float BEZEL_B;
    float BEZEL_CON;
    float BEZEL_FRAME_ZOOM;
    float BEZEL_USE_STRAIGHT;
    float BEZEL_RFL_BLR_SHD;
    float BEZEL_RFL_ZOOM;
    float BEZEL_REFL_STRENGTH;
    float BEZEL_DIFFUSION_STR;
    float BEZEL_SPCL_STRENGTH;
    float BEZEL_ROUGHNESS;
    float BEZEL_CORNER_DARK;
    float DO_SPOT;
    float S_POSITION_X;
    float S_POSITION_Y;
    float S_SIZE;
    float S_POWER;
    float DO_VIGNETTE;
    float V_SIZE;
    float V_POWER;
    float DO_DYNZOOM;
    float DO_AMBILIGHT;
    float AMBI_FALLOFF;
    float AMBI_POWER;
    float AMBI_GAMMA;
    float AMBI_OVER_BEZEL;
    float AMBI_OVER_BEZEL_SIZE;
    float AMBI_STEPS;
    float AMBI_BG_IMAGE_BLEND_MODE;
    float AMBI_BG_IMAGE_FORCE;
    float ASPECT_X;
    float ASPECT_Y;
    float DO_BG_IMAGE;
    float BG_IMAGE_OVER;
    float BG_IMAGE_OFFY;
    float BG_IMAGE_OFFX;
    float BG_IMAGE_ZOOM;
    float BG_IMAGE_ROTATION;
    float BG_IMAGE_NIGHTIFY;
    float BG_IMAGE_WRAP_MODE;
    float DO_SHIFT_RGB;
    float DO_GLOBAL_SHZO;
    float GLOBAL_ZOOM;
    float GLOBAL_OFFX;
    float GLOBAL_OFFY;
    float DO_RF_NOISE;
    float RF_NOISE_STRENGTH;
    float DO_GAME_GEOM_OVERRIDE;
    float GAME_GEOM_INT_SCALE;
    float GAME_GEOM_INT_SCALE_OVR;
    float GAME_GEOM_INT_SCALE_MAX;
    float GAME_GEOM_ASPECT;
    float GAME_GEOM_VSHIFT;
    float GAME_GEOM_HSHIFT;
    float GAME_GEOM_ZOOM;
    float DO_TILT;
    float TILT_X;
    float PIXELGRID_INTR_GAMMA_ADJ;
    float AUTOCROP_MAX;
    float AUTOCROP_MIN;
    float AUTOCROP_SAMPLES;
    float AUTOCROP_SAMPLE_SIZE;
    float AUTOCROP_TRANSITION_SPEED;
    float AUTOCROP_STEADINESS;
    float DO_BACKDROP;
    float BACKDROP_JUST_TUBE;
    float BACKDROP_OFFX;
    float BACKDROP_OFFY;
    float BACKDROP_ZOOM;
    float BACKDROP_BLEND_MODE;
    float RESSWITCH_SYNC_SPEED;
    float TATE;
    float DO_DOT_MATRIX;
    float DOT_M_G_SHARP;
    float DOT_M_G_TRESH;
    float DOT_M_G_STR;
    float DOT_M_G_BRT;
    float DOT_M_RGB_SHARP;
    float DOT_M_RGB_STR;
    float DOT_M_G_GAIN;
    float DOT_M_MBLUR_STR;
    float DOT_M_MBLUR_MODE;
    float DOT_M_MULTIPLY;
    float DOT_M_SHADOW_STR;
    float DOT_M_SHADOW_OFF;
    float MIN_LINES_INTERLACED;
    float DO_PIXELGRID;
    float PIXELGRID_OVERMASK;
    float DO_PIXELGRID_W;
    float DO_PIXELGRID_H;
    float PIXELGRID_COREY_FAKE_SCAN;
    float PIXELGRID_DOUBLESCAN;
    float PIXELGRID_MIN_H;
    float PIXELGRID_MIN_W;
    float PIXELGRID_MAX_H;
    float PIXELGRID_MAX_W;
    float PIXELGRID_SIZE_W;
    float BEZEL_LIGHT_NO_FADEOUT;
    float IN_GLOW_SPREAD_SHARPNESS;
    float PIXELGRID_MUL_X;
    float PIXELGRID_TVL_X;
    float PIXELGRID_OFFSET_CORE;
    float PIXELGRID_OFFSET_CORE_W;
    float PIXELGRID_NO_INTERBLEED_W;
    float PIXELGRID_NO_INTERBLEED_H;
    float PIXELGRID_H_DEDOT;
    float PIXELGRID_INTR_FLICK_MODE;
    float PIXELGRID_INTR_FLICK_POWR;
    float PIXELGRID_INTR_DISABLE_Y;
    float PIXELGRID_INTR_PAST_FIELD;
    float PIXELGRID_Y_MASK;
    float PIXELGRID_Y_MASK_ON_WHITE;
    float PIXELGRID_Y_MASK_HEIGHT;
    float PIXELGRID_Y_MASK_OFFSET;
    float PIXELGRID_Y_MASK_OFFSET_DEHIVE;
    float PIXELGRID_Y_MASK_STEEP;
    float PIXELGRID_Y_MASK_COORDS;
    float PIXELGRID_Y_MASK_SHIFT;
    float PIXELGRID_Y_SPARK;
    float PIXELGRID_R_SHIFT;
    float PIXELGRID_G_SHIFT;
    float PIXELGRID_B_SHIFT;
    float PIXELGRID_H_COUNT;
    float PIXELGRID_H_PRST;
    float PIXELGRID_GAMMA_H;
    float PIXELGRID_GAMMA_W;
    float PIXELGRID_DO_SHADOWMASK;
    float PIXELGRID_SHADOWMASK_H;
    float PIXELGRID_SHADOWMASK_SHIFT;
    float PIXELGRID_BASAL_GRID;
    float DO_DEDITHER;
    float DEDITHER_STRENGTH;
    float DEDITHER_STRENGTH2;
    float DEDITHER_TRESHMAX;
    float DO_NTSC_ARTIFACTS;
    float NTSC_FILTER_WIDTH;
    float NTSC_FILTER_SCF;
    float NTSC_FILTER_FC;
    float NTSC_MIX;
    float NTSC_PHASE_SHIFT;
    float NTSC_ARTF_TRSH;
    float NTSC_SHOW_ARTF_MASK;
    float NTSC_ARTF_ZAP;
    float SERVICE1;
    float IN_GLOW_WARPSHARP_X;
    float IN_GLOW_WARPSHARP_Y;
    float IN_GLOW_WARPSHARP_GAMMA;
    float DO_TEST;
    float DECON_RX;
    float DECON_RY;
    float DECON_GX;
    float DECON_GY;
    float DECON_BX;
    float DECON_BY;
    float EDGE_DEFOCUS;
    float EDGE_DEFOCUS_AREA_INV;
    float EDGE_DEFOCUS_DO_BLUR;
    float RF_NOISE_SPARK;
    float DOT_C;
    float DOT_C_SPEED;
    float OriginalAspectRotated;
    float BEZEL_RFL_CONTRAST;
    float CLIP_TO_WHITE;
    float OriginalFPS;
    uint FrameTimeDelta;
    float DO_WTFL;
    float WTFL_SHARPNESS_X;
    float WTFL_SHARPNESS_Y;
    float LCD_ANTIGHOSTING;
    float LCD_ANTIGHOSTING_CEIL;
    float LCD_ANTIGHOSTING_FLIP_MASK;
    uint TotalSubFrames;
    uint CurrentSubFrame;
    float ADPT_STROBE_STR;
    float ADPT_STROBE_GAIN_ADJ;
    float ADPT_STROBE_GAMMA_ADJ;
    float ADPT_LCD_RETENTION_FIX;
    float ADPT_STROBE_GAIN_ADJ_NODARK;
    float ADPT_STROBE_CEIL;
    float ADPT_STROBE_SELECTIVE;
    float UNIFORMITY;
    float V_SHAPE;
    float PPERSISTENCE_MUL_R;
    float PPERSISTENCE_MUL_G;
    float CVBS_UNSHARP_COMPENSATION;
    float LED1_SIZE;
    float LED1_SHAPE;
    float LED1_ASPECT;
    float LED1_EXPOSURE;
    float LED1_HUE;
    float LED1_X;
    float LED1_Y;
    float LED1_IS_DRIVE;
    float LedDriveState;
    float LED2_SIZE;
    float LED2_SHAPE;
    float LED2_ASPECT;
    float LED2_EXPOSURE;
    float LED2_HUE;
    float LED2_X;
    float LED2_Y;
    float LED3_SIZE;
    float LED3_SHAPE;
    float LED3_ASPECT;
    float LED3_EXPOSURE;
    float LED3_HUE;
    float LED3_X;
    float LED3_Y;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    vec4 avglum_passFeedbackSize;
    uint FrameCount;
    uint Rotation;
    float HALO_SHARPNESS;
    float HALO_NO_PREGAIN;
    float HALO_POWER;
    float HALO_GAMMA;
    float HALO_GAMMA_OUT;
    float HALO_VS_SCAN;
    float DO_BLOOM;
    float BLOOM_QUALITY;
    float AMBI_ADD_ON_BLACK;
    float AMBI_STRETCH;
    float AMBI_STRETCH_VERTICAL;
    float AMBI_INT_OFFSET;
    float AMBI_SMP_INT_OFFSET;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
flat out float vSmpBorder_min;
flat out float vSmpBorder_max;
flat out float vIs_rotated;
flat out float vAMBI_STRETCH;
flat out float vLedBorder_min;
flat out float vLedBorder_max;
flat out float vLed_step;
flat out float vSmp_step;
flat out float lod;
out vec2 pre_pass_coords;

bool is_rotated_new()
{
    bool _84 = float(params.Rotation) == 1.0;
    bool _93;
    if (!_84)
    {
        _93 = float(params.Rotation) == 3.0;
    }
    else
    {
        _93 = _84;
    }
    return _93;
}

bool is_rotated()
{
    return is_rotated_new();
}

float get_in_aspect()
{
    if (global.ASPECT_X == 0.0)
    {
        return 1.33333301544189453125;
    }
    if (global.ASPECT_X == (-1.0))
    {
        return 1.5;
    }
    if (global.ASPECT_X == (-2.0))
    {
        return 1.25;
    }
    if (global.ASPECT_X == (-3.0))
    {
        return 1.14300000667572021484375;
    }
    if (global.ASPECT_X == (-4.0))
    {
        return 1.427999973297119140625;
    }
    if (global.ASPECT_X == (-5.0))
    {
        return params.OriginalSize.x / params.OriginalSize.y;
    }
    if (global.ASPECT_X == (-6.0))
    {
        return 0.75;
    }
    float OriginalAspectRotated = 1.33333003520965576171875;
    float StretchedAspect = global.FinalViewportSize.x / global.FinalViewportSize.y;
    if (is_rotated())
    {
        StretchedAspect = global.FinalViewportSize.y / global.FinalViewportSize.x;
    }
    if (global.ASPECT_X == (-7.0))
    {
        if (global.DO_BG_IMAGE == 0.0)
        {
            return OriginalAspectRotated;
        }
        else
        {
            return 1.33333301544189453125;
        }
    }
    if (global.ASPECT_X == (-8.0))
    {
        return OriginalAspectRotated;
    }
    if (global.ASPECT_X == (-9.0))
    {
        return StretchedAspect;
    }
    return global.ASPECT_X / global.ASPECT_Y;
}

vec2 zoom(vec2 co, float zoom_factor)
{
    return vec2(0.5) + ((co - vec2(0.5)) / vec2(zoom_factor));
}

vec2 content_geom_override_zoom(inout vec2 co, float aspect, float in_aspect, float vshift, float hshift, float out_zoom)
{
    float scale_y;
    if (aspect > 0.00999999977648258209228515625)
    {
        scale_y = aspect / in_aspect;
    }
    else
    {
        scale_y = 1.0;
    }
    float offset_y = (0.5 * scale_y) - 0.5;
    co.y = (co.y * scale_y) - offset_y;
    vec2 param = co;
    float param_1 = out_zoom;
    return zoom(param, param_1);
}

float need_tate(bool is_rotated_1)
{
    bool _109 = (global.TATE == 1.0) && is_rotated_1;
    bool _117;
    if (!_109)
    {
        _117 = global.TATE == 2.0;
    }
    else
    {
        _117 = _109;
    }
    if (_117)
    {
        return 1.0;
    }
    else
    {
        return 0.0;
    }
}

bool need_NO_integer_scale()
{
    return (global.DO_GAME_GEOM_OVERRIDE * global.GAME_GEOM_INT_SCALE) == 0.0;
}

vec2 get_scaled_coords_aspect(vec2 pTexCoord, inout vec4 destsize, float in_aspect, bool is_rotated_1)
{
    vec2 scale = vec2(1.0);
    vec2 offst = vec2(0.0);
    if (is_rotated_1)
    {
        vec4 _285 = destsize;
        destsize.x = _285.yx.x;
        destsize.y = _285.yx.y;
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
    vec2 scale_coord = (pTexCoord * scale) - offst;
    return scale_coord;
}

float mix_step(float a, float b, float m)
{
    return mix(a, b, m);
}

float zoom1D(float co, float zoom_factor)
{
    return 0.5 + ((co - 0.5) / zoom_factor);
}

vec2 zoomxy(vec2 co, vec2 zoom_factor)
{
    return vec2(0.5) + ((co - vec2(0.5)) / zoom_factor);
}

vec2 integer_scale(inout vec2 in_coords, inout float target_aspect, bool is_rotated_1, float do_tate, float uncorrected_aspect)
{
    float raw_in_aspect;
    if (do_tate == 1.0)
    {
        target_aspect = 1.0 / target_aspect;
        raw_in_aspect = params.OriginalSize.y / params.OriginalSize.x;
    }
    else
    {
        raw_in_aspect = params.OriginalSize.x / params.OriginalSize.y;
    }
    float adapted_aspect = target_aspect / raw_in_aspect;
    float param = adapted_aspect;
    float param_1 = 1.0;
    float param_2 = uncorrected_aspect;
    adapted_aspect = mix_step(param, param_1, param_2);
    vec2 OriginalSize_adapted = params.OriginalSize.xy;
    if (do_tate == 0.0)
    {
        float param_3 = in_coords.x;
        float param_4 = adapted_aspect;
        in_coords.x = zoom1D(param_3, param_4);
        OriginalSize_adapted.x *= adapted_aspect;
    }
    else
    {
        float param_5 = in_coords.y;
        float param_6 = adapted_aspect;
        in_coords.y = zoom1D(param_5, param_6);
        OriginalSize_adapted.y *= adapted_aspect;
    }
    vec2 izoom;
    if (!is_rotated_1)
    {
        izoom = params.OriginalSize.xy / global.FinalViewportSize.xy;
        vec2 int_zoom = floor(global.FinalViewportSize.xy / (OriginalSize_adapted / vec2(global.GAME_GEOM_INT_SCALE_OVR)));
        int_zoom = clamp(int_zoom, vec2(1.0), vec2(global.GAME_GEOM_INT_SCALE_MAX));
        izoom *= min(int_zoom.x, int_zoom.y);
    }
    else
    {
        izoom = params.OriginalSize.xy / global.FinalViewportSize.yx;
        vec2 int_zoom_1 = floor(global.FinalViewportSize.xy / (OriginalSize_adapted.yx / vec2(global.GAME_GEOM_INT_SCALE_OVR)));
        int_zoom_1 = clamp(int_zoom_1, vec2(1.0), vec2(global.GAME_GEOM_INT_SCALE_MAX));
        izoom *= min(int_zoom_1.x, int_zoom_1.y);
    }
    vec2 param_7 = in_coords;
    vec2 param_8 = izoom;
    return zoomxy(param_7, param_8);
}

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    vSmpBorder_min = params.AMBI_SMP_INT_OFFSET;
    vSmpBorder_max = 1.0 - params.AMBI_SMP_INT_OFFSET;
    if (global.DO_GAME_GEOM_OVERRIDE > 0.5)
    {
        vec2 param = vec2(vSmpBorder_min);
        float param_1 = global.GAME_GEOM_ASPECT;
        float param_2 = get_in_aspect();
        float param_3 = global.GAME_GEOM_VSHIFT;
        float param_4 = global.GAME_GEOM_HSHIFT;
        float param_5 = global.GAME_GEOM_ZOOM;
        vec2 _563 = content_geom_override_zoom(param, param_1, param_2, param_3, param_4, param_5);
        vSmpBorder_min = _563.x;
        vec2 param_6 = vec2(vSmpBorder_max);
        float param_7 = global.GAME_GEOM_ASPECT;
        float param_8 = get_in_aspect();
        float param_9 = global.GAME_GEOM_VSHIFT;
        float param_10 = global.GAME_GEOM_HSHIFT;
        float param_11 = global.GAME_GEOM_ZOOM;
        vec2 _582 = content_geom_override_zoom(param_6, param_7, param_8, param_9, param_10, param_11);
        vSmpBorder_max = _582.x;
    }
    bool isrotated = is_rotated();
    vIs_rotated = float(isrotated);
    if (isrotated)
    {
        vAMBI_STRETCH = params.AMBI_STRETCH_VERTICAL;
    }
    else
    {
        vAMBI_STRETCH = params.AMBI_STRETCH;
    }
    float ambi_int_offset = params.AMBI_INT_OFFSET;
    if ((global.DO_GAME_GEOM_OVERRIDE + global.DO_BEZEL) > 1.5)
    {
        vec2 param_12 = vec2(ambi_int_offset);
        float param_13 = global.GAME_GEOM_ASPECT;
        float param_14 = get_in_aspect();
        float param_15 = global.GAME_GEOM_VSHIFT;
        float param_16 = global.GAME_GEOM_HSHIFT;
        float param_17 = global.GAME_GEOM_ZOOM;
        vec2 _630 = content_geom_override_zoom(param_12, param_13, param_14, param_15, param_16, param_17);
        ambi_int_offset = _630.x;
    }
    float led_internalness = ambi_int_offset + (vAMBI_STRETCH * 0.02500000037252902984619140625);
    led_internalness -= (0.070000000298023223876953125 * global.DO_BEZEL);
    vLedBorder_min = led_internalness;
    vLedBorder_max = 1.0 - led_internalness;
    vLed_step = (vLedBorder_max - vLedBorder_min) / 7.0;
    vSmp_step = (vSmpBorder_max - vSmpBorder_min) / 7.0;
    lod = log2(global.upscale_passSize.y / 8.0) - 1.0;
    float in_aspect = get_in_aspect();
    bool param_18 = isrotated;
    float Do_Tate = need_tate(param_18);
    bool bNeed_NO_integer_scale = need_NO_integer_scale();
    if (bNeed_NO_integer_scale)
    {
        vec2 param_19 = TexCoord;
        vec4 param_20 = global.FinalViewportSize;
        float param_21 = in_aspect;
        bool param_22 = isrotated;
        vec2 _689 = get_scaled_coords_aspect(param_19, param_20, param_21, param_22);
        pre_pass_coords = _689 + vec2(9.9999997473787516355514526367188e-06);
    }
    else
    {
        vec2 param_23 = TexCoord;
        float param_24 = in_aspect;
        bool param_25 = isrotated;
        float param_26 = Do_Tate;
        float param_27 = global.GAME_GEOM_INT_SCALE - 1.0;
        vec2 _706 = integer_scale(param_23, param_24, param_25, param_26, param_27);
        pre_pass_coords = _706;
    }
    if (global.DO_GLOBAL_SHZO > 0.5)
    {
        if (bNeed_NO_integer_scale)
        {
            vec2 param_28 = pre_pass_coords + vec2(-global.GLOBAL_OFFX, -global.GLOBAL_OFFY);
            float param_29 = global.GLOBAL_ZOOM;
            pre_pass_coords = zoom(param_28, param_29);
        }
        else
        {
            pre_pass_coords += vec2(-global.GLOBAL_OFFX, -global.GLOBAL_OFFY);
        }
    }
    if (bNeed_NO_integer_scale)
    {
        if (global.DO_GAME_GEOM_OVERRIDE > 0.5)
        {
            vec2 param_30 = pre_pass_coords;
            float param_31 = global.GAME_GEOM_ASPECT;
            float param_32 = in_aspect;
            float param_33 = global.GAME_GEOM_VSHIFT;
            float param_34 = global.GAME_GEOM_HSHIFT;
            float param_35 = global.GAME_GEOM_ZOOM;
            vec2 _767 = content_geom_override_zoom(param_30, param_31, param_32, param_33, param_34, param_35);
            pre_pass_coords = _767;
        }
    }
}

