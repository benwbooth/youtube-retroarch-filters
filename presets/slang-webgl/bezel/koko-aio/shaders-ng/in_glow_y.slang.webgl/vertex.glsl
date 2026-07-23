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
flat out float vDoInGlowBias;
flat out float vDo_wtfl;
flat out float glow_h_inside_interval;
flat out float vGlow_Gain;
flat out float vSharp_sub;
flat out float vDeltaRenderOk;
flat out float vWarpedglow;
out float vWarpedglow_vtexcoord_offsets_minus;
out float vWarpedglow_vtexcoord_offsets_plus;
out vec2 vDynamicSeed_noise;
flat out float vIn_glow_edge_defocus_strength;
flat out float vIn_glow_edge_sharpness;
flat out float vIn_glow_h_adapted;
flat out float vWtfl_sharpness_y;
flat out vec2 vR_offset;
flat out vec2 vG_offset;
flat out vec2 vB_offset;

bool is_interlaced()
{
    bool _230 = global.MIN_LINES_INTERLACED != 0.0;
    bool _238;
    if (_230)
    {
        _238 = params.OriginalSize.y > global.MIN_LINES_INTERLACED;
    }
    else
    {
        _238 = _230;
    }
    return _238;
}

float delta_render_get_force_refresh()
{
    return 4.0;
}

bool deltarender_frame_is_not_forced_refresh()
{
    return float(params.FrameCount % uint(int(delta_render_get_force_refresh()))) != 0.0;
}

bool deltarender_preconditions_met(bool is_interlaced_1)
{
    bool _614 = !is_interlaced_1;
    bool _621;
    if (!_614)
    {
        _621 = global.PIXELGRID_INTR_DISABLE_Y >= 1.0;
    }
    else
    {
        _621 = _614;
    }
    bool _629;
    if (!_621)
    {
        _629 = global.DO_PIXELGRID_H == 0.0;
    }
    else
    {
        _629 = _621;
    }
    return _629;
}

float is_deltarender_allowed(bool is_interlaced_1)
{
    bool _632 = deltarender_frame_is_not_forced_refresh();
    bool _638;
    if (_632)
    {
        bool param = is_interlaced_1;
        _638 = deltarender_preconditions_met(param);
    }
    else
    {
        _638 = _632;
    }
    return float(_638);
}

bool is_rotated_new()
{
    bool _129 = float(params.Rotation) == 1.0;
    bool _138;
    if (!_129)
    {
        _138 = float(params.Rotation) == 3.0;
    }
    else
    {
        _138 = _129;
    }
    return _138;
}

bool is_rotated()
{
    return is_rotated_new();
}

float need_tate(bool is_rotated_1)
{
    bool _154 = (global.TATE == 1.0) && is_rotated_1;
    bool _162;
    if (!_154)
    {
        _162 = global.TATE == 2.0;
    }
    else
    {
        _162 = _154;
    }
    if (_162)
    {
        return 1.0;
    }
    else
    {
        return 0.0;
    }
}

bool scanlines_will_alternate(bool is_interlaced_1)
{
    bool _248;
    if (is_interlaced_1)
    {
        _248 = global.PIXELGRID_INTR_DISABLE_Y != 2.0;
    }
    else
    {
        _248 = is_interlaced_1;
    }
    return _248;
}

bool need_integer_scale()
{
    return (global.DO_GAME_GEOM_OVERRIDE * global.GAME_GEOM_INT_SCALE) != 0.0;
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

vec2 get_scaled_coords_aspect(vec2 pTexCoord, inout vec4 destsize, float in_aspect, bool is_rotated_1)
{
    vec2 scale = vec2(1.0);
    vec2 offst = vec2(0.0);
    if (is_rotated_1)
    {
        vec4 _375 = destsize;
        destsize.x = _375.yx.x;
        destsize.y = _375.yx.y;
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

vec2 get_zooms_modifier(float do_tate, bool bNeed_NO_integer_scale, bool isrotated, float in_aspect, vec2 out_size_xy)
{
    vec2 co_scaled_min = vec2(0.0);
    vec2 co_scaled_max = vec2(1.0);
    if (bNeed_NO_integer_scale)
    {
        vec2 param = co_scaled_min;
        vec4 param_1 = global.FinalViewportSize;
        float param_2 = in_aspect;
        bool param_3 = isrotated;
        vec2 _656 = get_scaled_coords_aspect(param, param_1, param_2, param_3);
        co_scaled_min = _656;
        vec2 param_4 = co_scaled_max;
        vec4 param_5 = global.FinalViewportSize;
        float param_6 = in_aspect;
        bool param_7 = isrotated;
        vec2 _666 = get_scaled_coords_aspect(param_4, param_5, param_6, param_7);
        co_scaled_max = _666;
    }
    else
    {
        vec2 param_8 = co_scaled_min;
        float param_9 = in_aspect;
        bool param_10 = isrotated;
        float param_11 = do_tate;
        float param_12 = global.GAME_GEOM_INT_SCALE - 1.0;
        vec2 _680 = integer_scale(param_8, param_9, param_10, param_11, param_12);
        co_scaled_min = _680;
        vec2 param_13 = co_scaled_max;
        float param_14 = in_aspect;
        bool param_15 = isrotated;
        float param_16 = do_tate;
        float param_17 = global.GAME_GEOM_INT_SCALE - 1.0;
        vec2 _693 = integer_scale(param_13, param_14, param_15, param_16, param_17);
        co_scaled_max = _693;
    }
    float global_zoom = global.GLOBAL_ZOOM;
    if (!bNeed_NO_integer_scale)
    {
        global_zoom = 1.0;
    }
    if (global.DO_GLOBAL_SHZO == 1.0)
    {
        vec2 param_18 = co_scaled_min + vec2(-global.GLOBAL_OFFX, -global.GLOBAL_OFFY);
        float param_19 = global_zoom;
        co_scaled_min = zoom(param_18, param_19);
        vec2 param_20 = co_scaled_max + vec2(-global.GLOBAL_OFFX, -global.GLOBAL_OFFY);
        float param_21 = global_zoom;
        co_scaled_max = zoom(param_20, param_21);
    }
    if (bNeed_NO_integer_scale)
    {
        if (global.DO_GAME_GEOM_OVERRIDE == 1.0)
        {
            vec2 param_22 = co_scaled_min;
            float param_23 = global.GAME_GEOM_ASPECT;
            float param_24 = in_aspect;
            float param_25 = global.GAME_GEOM_VSHIFT;
            float param_26 = global.GAME_GEOM_HSHIFT;
            float param_27 = global.GAME_GEOM_ZOOM;
            vec2 _764 = content_geom_override_zoom(param_22, param_23, param_24, param_25, param_26, param_27);
            co_scaled_min = _764;
            vec2 param_28 = co_scaled_max;
            float param_29 = global.GAME_GEOM_ASPECT;
            float param_30 = in_aspect;
            float param_31 = global.GAME_GEOM_VSHIFT;
            float param_32 = global.GAME_GEOM_HSHIFT;
            float param_33 = global.GAME_GEOM_ZOOM;
            vec2 _781 = content_geom_override_zoom(param_28, param_29, param_30, param_31, param_32, param_33);
            co_scaled_max = _781;
        }
    }
    vec2 zoom_modifier_raw = vec2(1.0) / vec2(co_scaled_max.x - co_scaled_min.x, co_scaled_max.y - co_scaled_min.y);
    return (out_size_xy * zoom_modifier_raw) / params.OriginalSize.xy;
}

bool need_doublescan()
{
    bool _206 = global.PIXELGRID_DOUBLESCAN == 1.0;
    bool _225;
    if (_206)
    {
        bool _217 = params.OriginalSize.y < global.MIN_LINES_INTERLACED;
        bool _224;
        if (!_217)
        {
            _224 = global.MIN_LINES_INTERLACED == 0.0;
        }
        else
        {
            _224 = _217;
        }
        _225 = _224;
    }
    else
    {
        _225 = _206;
    }
    return _225;
}

bool fn_very_lowres_y(vec2 out_size_xy, vec4 ori_size, float do_tate, bool bIsRotated, bool bInteger_scaled, float in_aspect, float scanline_period_multiplier)
{
    bool very_lowres_y = false;
    if (!bInteger_scaled)
    {
        float param = do_tate;
        bool param_1 = !bInteger_scaled;
        bool param_2 = bIsRotated;
        float param_3 = in_aspect;
        vec2 param_4 = out_size_xy;
        vec2 zoom_modifier = get_zooms_modifier(param, param_1, param_2, param_3, param_4);
        if (do_tate == 1.0)
        {
            zoom_modifier = zoom_modifier.yx;
        }
        zoom_modifier.y /= scanline_period_multiplier;
        if (need_doublescan())
        {
            zoom_modifier.y *= 0.5;
        }
        if (zoom_modifier.y < 3.5)
        {
            very_lowres_y = true;
        }
    }
    return very_lowres_y;
}

bool fake_scanlines_needed(bool very_lowres_y, bool bIs_Interlaced)
{
    bool _856 = (global.PIXELGRID_INTR_DISABLE_Y <= (-1.0)) && bIs_Interlaced;
    bool _864;
    if (!_856)
    {
        _864 = global.PIXELGRID_COREY_FAKE_SCAN == 1.0;
    }
    else
    {
        _864 = _856;
    }
    bool _873;
    if (!_864)
    {
        _873 = (global.PIXELGRID_COREY_FAKE_SCAN == (-1.0)) && very_lowres_y;
    }
    else
    {
        _873 = _864;
    }
    return _873;
}

float warpedglow_x_allowed(float in_glow_warpsharp_x)
{
    if (in_glow_warpsharp_x >= 0.0)
    {
        return 1.0;
    }
    bool bIsRotated = is_rotated();
    bool param = bIsRotated;
    float do_tate = need_tate(param);
    float vScanlinePeriod = 1.0;
    bool bIs_Interlaced = is_interlaced();
    bool param_1 = bIs_Interlaced;
    if (scanlines_will_alternate(param_1))
    {
        vScanlinePeriod = 0.5;
    }
    vec2 out_size = global.final_passFeedbackSize.xy;
    vec2 param_2 = out_size;
    vec4 param_3 = params.OriginalSize;
    float param_4 = do_tate;
    bool param_5 = bIsRotated;
    bool param_6 = need_integer_scale();
    float param_7 = get_in_aspect();
    float param_8 = vScanlinePeriod;
    bool lowres_y = fn_very_lowres_y(param_2, param_3, param_4, param_5, param_6, param_7, param_8);
    bool param_9 = lowres_y;
    bool param_10 = bIs_Interlaced;
    if (fake_scanlines_needed(param_9, param_10))
    {
        return 0.0;
    }
    bool param_11 = bIs_Interlaced;
    if (scanlines_will_alternate(param_11))
    {
        return 0.0;
    }
    return 1.0;
}

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    bool _957 = global.DO_IN_GLOW == 1.0;
    bool _964;
    if (_957)
    {
        _964 = global.IN_GLOW_BIAS < 1.0;
    }
    else
    {
        _964 = _957;
    }
    bool _981;
    if (_964)
    {
        bool _972 = abs(global.IN_GLOW_W) < 7.0;
        bool _980;
        if (!_972)
        {
            _980 = global.IN_GLOW_H < 7.0;
        }
        else
        {
            _980 = _972;
        }
        _981 = _980;
    }
    else
    {
        _981 = _964;
    }
    bool _992;
    if (_981)
    {
        _992 = (global.DO_NTSC_ARTIFACTS + global.NTSC_SHOW_ARTF_MASK) < 1.5;
    }
    else
    {
        _992 = _981;
    }
    bool _999;
    if (_992)
    {
        _999 = global.DO_WTFL < 0.5;
    }
    else
    {
        _999 = _992;
    }
    vDoInGlowBias = float(_999);
    bool _1005 = global.DO_WTFL > 0.89999997615814208984375;
    bool _1012;
    if (_1005)
    {
        _1012 = global.WTFL_SHARPNESS_Y < 3.0;
    }
    else
    {
        _1012 = _1005;
    }
    bool bDo_wtfl = _1012;
    bool _1017 = global.DO_SHIFT_RGB > 0.5;
    bool _1024;
    if (_1017)
    {
        _1024 = global.EDGE_DEFOCUS_DO_BLUR > 0.0;
    }
    else
    {
        _1024 = _1017;
    }
    bool bDo_defocus = _1024;
    vDo_wtfl = float(bDo_wtfl);
    bool bGlow_h_inside_interval = true;
    if (global.IN_GLOW_H >= 7.0)
    {
        bGlow_h_inside_interval = false;
    }
    if (global.DO_IN_GLOW < 0.5)
    {
        bGlow_h_inside_interval = false;
    }
    if (bDo_wtfl)
    {
        bGlow_h_inside_interval = true;
    }
    if (bDo_defocus)
    {
        bGlow_h_inside_interval = true;
    }
    glow_h_inside_interval = float(bGlow_h_inside_interval);
    vGlow_Gain = mix(1.0, global.IN_GLOW_POWER, global.DO_CCORRECTION);
    float in_glow_h = abs(global.IN_GLOW_H);
    in_glow_h = max(in_glow_h, 0.4000000059604644775390625);
    float sharp_sub = 0.8125 * in_glow_h;
    vSharp_sub = clamp(sharp_sub, 0.0, 1.0);
    vSharp_sub = ((-2.0) * vSharp_sub) + 1.0;
    bool bIs_Interlaced = is_interlaced();
    bool param = bIs_Interlaced;
    vDeltaRenderOk = is_deltarender_allowed(param);
    float warpedglow_scale = 1.0;
    bool _1083 = global.DO_PIXELGRID > 0.0;
    bool _1089;
    if (_1083)
    {
        _1089 = global.DO_PIXELGRID_H > 0.0;
    }
    else
    {
        _1089 = _1083;
    }
    if (_1089)
    {
        warpedglow_scale = global.PIXELGRID_MAX_H;
    }
    float IN_GLOW_WARPSHARP_TATED = abs(global.IN_GLOW_WARPSHARP_Y);
    bool param_1 = is_rotated();
    if (need_tate(param_1) == 1.0)
    {
        IN_GLOW_WARPSHARP_TATED = abs(global.IN_GLOW_WARPSHARP_X);
        float param_2 = global.IN_GLOW_WARPSHARP_X;
        warpedglow_scale *= warpedglow_x_allowed(param_2);
    }
    vWarpedglow = (((IN_GLOW_WARPSHARP_TATED * warpedglow_scale) * 0.60000002384185791015625) / 1400.0) * 3.0;
    float warpedglow_delta = params.OriginalSize.w * 0.5;
    vWarpedglow_vtexcoord_offsets_minus = vTexCoord.y - warpedglow_delta;
    vWarpedglow_vtexcoord_offsets_plus = vTexCoord.y + warpedglow_delta;
    vDynamicSeed_noise = vTexCoord;
    if (global.RF_NOISE_STRENGTH > 0.0)
    {
        vDynamicSeed_noise *= mod(float(params.FrameCount), 120.00009918212890625);
    }
    if ((global.EDGE_DEFOCUS_DO_BLUR * global.DO_SHIFT_RGB) > 0.001000000047497451305389404296875)
    {
        vIn_glow_edge_defocus_strength = global.EDGE_DEFOCUS_DO_BLUR;
        vIn_glow_edge_defocus_strength = mix(vIn_glow_edge_defocus_strength, 0.0, global.DO_PIXELGRID_H);
        vIn_glow_edge_defocus_strength = max(0.0, vIn_glow_edge_defocus_strength);
        if (global.DO_PIXELGRID == 0.0)
        {
            vIn_glow_edge_defocus_strength = global.EDGE_DEFOCUS_DO_BLUR;
        }
    }
    else
    {
        vIn_glow_edge_defocus_strength = 0.0;
    }
    vIn_glow_edge_sharpness = mix(abs(in_glow_h), 0.300000011920928955078125, vIn_glow_edge_defocus_strength);
    vIn_glow_h_adapted = abs(global.IN_GLOW_H);
    bool _1192 = vDo_wtfl == 1.0;
    bool _1198;
    if (_1192)
    {
        _1198 = global.DO_IN_GLOW == 0.0;
    }
    else
    {
        _1198 = _1192;
    }
    if (_1198)
    {
        vIn_glow_h_adapted = 7.0;
    }
    bool _1202 = vIn_glow_edge_defocus_strength > 0.0;
    bool _1208;
    if (_1202)
    {
        _1208 = global.DO_IN_GLOW == 0.0;
    }
    else
    {
        _1208 = _1202;
    }
    if (_1208)
    {
        vIn_glow_h_adapted = 7.0;
    }
    vWtfl_sharpness_y = (global.WTFL_SHARPNESS_Y + 1.0) * ((global.upscale_passSize.y / 540.0) / 2.2000000476837158203125);
    if (global.DO_SHIFT_RGB == 1.0)
    {
        vR_offset = (-((vec2(global.DECON_RX, global.DECON_RY) * vec2((global.upscale_passSize.x / 720.0) / 2.2000000476837158203125, (global.upscale_passSize.y / 540.0) / 2.2000000476837158203125)) / global.upscale_passSize.xy)) / vec2(1.57079637050628662109375);
        vG_offset = (-((vec2(global.DECON_GX, global.DECON_GY) * vec2((global.upscale_passSize.x / 720.0) / 2.2000000476837158203125, (global.upscale_passSize.y / 540.0) / 2.2000000476837158203125)) / global.upscale_passSize.xy)) / vec2(1.57079637050628662109375);
        vB_offset = (-((vec2(global.DECON_BX, global.DECON_BY) * vec2((global.upscale_passSize.x / 720.0) / 2.2000000476837158203125, (global.upscale_passSize.y / 540.0) / 2.2000000476837158203125)) / global.upscale_passSize.xy)) / vec2(1.57079637050628662109375);
    }
}

