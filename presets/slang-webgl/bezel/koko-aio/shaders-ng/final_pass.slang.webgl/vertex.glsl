#version 300 es
const float _1622[6] = float[](1.0, 2.7000000476837158203125, 3.0, 4.0, 7.0, 10.0);
const float _1627[6] = float[](0.00999999977648258209228515625, 0.0500000007450580596923828125, 1.39999997615814208984375, 3.0, 10.0, 16.0);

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
flat out float vIsRotated;
flat out float vDo_Tate;
flat out float vIn_aspect;
layout(location = 1) in vec2 TexCoord;
out vec2 vTexCoord;
out vec2 vOutputCoord;
out vec2 vBg_img_coords;
out vec2 vUnrotated_Output_coords;
flat out float vScanlinePeriod_multiplier;
flat out float vInterlace_offset;
flat out vec4 vPG_offsets_and_size;
flat out vec2 vPG_OriginalSize_tated_mul_pi;
out float vInteger_fragment_x;
out vec2 vPG_freq_base_screen;
flat out float vPG_mask_height;
flat out float vPG_y_shift;
flat out float vDo_pixelgrid_h;
flat out float vDotMat_Grid_Sharpness;
flat out vec3 vDotMat_Grid_Color;
flat out float vDeltaRenderOk;
out float vFake_scanline_period;

bool is_rotated_new()
{
    bool _225 = float(params.Rotation) == 1.0;
    bool _234;
    if (!_225)
    {
        _234 = float(params.Rotation) == 3.0;
    }
    else
    {
        _234 = _225;
    }
    return _234;
}

bool is_rotated()
{
    return is_rotated_new();
}

float need_tate(bool is_rotated_1)
{
    bool _250 = (global.TATE == 1.0) && is_rotated_1;
    bool _258;
    if (!_250)
    {
        _258 = global.TATE == 2.0;
    }
    else
    {
        _258 = _250;
    }
    if (_258)
    {
        return 1.0;
    }
    else
    {
        return 0.0;
    }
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
        vec4 _541 = destsize;
        destsize.x = _541.yx.x;
        destsize.y = _541.yx.y;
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

vec2 get_bg_image_coords(vec2 in_vOutputCoord)
{
    vec2 bg_img_coords = in_vOutputCoord;
    uint Rotation = params.Rotation;
    if (global.BG_IMAGE_ROTATION == 0.0)
    {
        if (Rotation == 1u)
        {
            bg_img_coords = bg_img_coords.yx;
            bg_img_coords.y = 1.0 - bg_img_coords.y;
        }
        else
        {
            if (Rotation == 2u)
            {
                bg_img_coords = vec2(1.0) - bg_img_coords;
            }
            else
            {
                if (Rotation == 3u)
                {
                    bg_img_coords = bg_img_coords.yx;
                    bg_img_coords.x = 1.0 - bg_img_coords.x;
                }
            }
        }
        bg_img_coords += vec2(global.BG_IMAGE_OFFX, global.BG_IMAGE_OFFY);
        vec2 param = bg_img_coords;
        float param_1 = global.BG_IMAGE_ZOOM;
        bg_img_coords = zoom(param, param_1);
        return bg_img_coords;
    }
    if (global.BG_IMAGE_ROTATION < 0.0)
    {
        bg_img_coords = bg_img_coords.yx;
        bg_img_coords.y = 1.0 - bg_img_coords.y;
    }
    if (abs(global.BG_IMAGE_ROTATION) == 1.0)
    {
        bg_img_coords = bg_img_coords;
    }
    else
    {
        if (abs(global.BG_IMAGE_ROTATION) == 2.0)
        {
            bg_img_coords = vec2(1.0 - bg_img_coords.x, 1.0 - bg_img_coords.y);
        }
        else
        {
            if (abs(global.BG_IMAGE_ROTATION) == 3.0)
            {
                bg_img_coords = vec2(1.0 - bg_img_coords.x, bg_img_coords.y);
            }
            else
            {
                if (abs(global.BG_IMAGE_ROTATION) == 4.0)
                {
                    bg_img_coords = vec2(bg_img_coords.x, 1.0 - bg_img_coords.y);
                }
                else
                {
                    if (abs(global.BG_IMAGE_ROTATION) == 5.0)
                    {
                        bg_img_coords = vec2(bg_img_coords.y, 1.0 - bg_img_coords.x);
                    }
                    else
                    {
                        if (abs(global.BG_IMAGE_ROTATION) == 6.0)
                        {
                            bg_img_coords = vec2(1.0 - bg_img_coords.y, bg_img_coords.x);
                        }
                        else
                        {
                            if (abs(global.BG_IMAGE_ROTATION) == 7.0)
                            {
                                bg_img_coords = vec2(bg_img_coords.y, bg_img_coords.x);
                            }
                            else
                            {
                                if (abs(global.BG_IMAGE_ROTATION) == 8.0)
                                {
                                    bg_img_coords = vec2(1.0 - bg_img_coords.y, 1.0 - bg_img_coords.x);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    bg_img_coords += vec2(global.BG_IMAGE_OFFX, global.BG_IMAGE_OFFY);
    vec2 param_2 = bg_img_coords;
    float param_3 = global.BG_IMAGE_ZOOM;
    bg_img_coords = zoom(param_2, param_3);
    return bg_img_coords;
}

vec2 get_unrotated_output_coords(inout vec2 in_coords)
{
    uint Rotation = params.Rotation;
    if (Rotation == 1u)
    {
        in_coords = in_coords.yx;
        in_coords.y = 1.0 - in_coords.y;
    }
    else
    {
        if (Rotation == 2u)
        {
            in_coords = vec2(1.0) - in_coords;
        }
        else
        {
            if (Rotation == 3u)
            {
                in_coords = in_coords.yx;
                in_coords.x = 1.0 - in_coords.x;
            }
        }
    }
    return in_coords;
}

bool is_interlaced()
{
    bool _340 = global.MIN_LINES_INTERLACED != 0.0;
    bool _348;
    if (_340)
    {
        _348 = params.OriginalSize.y > global.MIN_LINES_INTERLACED;
    }
    else
    {
        _348 = _340;
    }
    return _348;
}

bool scanlines_will_alternate(bool is_interlaced_1)
{
    bool _358;
    if (is_interlaced_1)
    {
        _358 = global.PIXELGRID_INTR_DISABLE_Y != 2.0;
    }
    else
    {
        _358 = is_interlaced_1;
    }
    return _358;
}

bool frame_is_even()
{
    return (int(params.FrameCount) & 1) == 0;
}

vec4 PG_get_hmask_preset_wrapped()
{
    bool _1167 = global.PIXELGRID_SIZE_W == 1.0;
    bool _1174;
    if (_1167)
    {
        _1174 = global.PIXELGRID_MUL_X == 1.0;
    }
    else
    {
        _1174 = _1167;
    }
    bool snap = _1174;
    vec3 gm;
    vec3 gmx;
    vec3 rgb;
    vec3 rgbx;
    vec3 rbg;
    vec3 rbgx;
    vec3 wx;
    vec3 rgxb;
    vec3 wwx;
    if (snap)
    {
        gm = vec3(0.5, -0.5, 0.5);
        gmx = vec3(0.0, 2.0, 0.0);
        rgb = vec3(2.0, 3.0, 1.0);
        rgbx = vec3(2.5, 3.5, 0.5);
        rbg = vec3(2.0, 1.0, 3.0);
        rbgx = vec3(2.5, 0.5, 3.5);
        wx = vec3(0.5);
        rgxb = vec3(2.5, 3.5, 1.5);
        wwx = vec3(0.5);
    }
    else
    {
        gm = vec3(0.5, -0.5, 0.5);
        gmx = vec3(0.5, -0.5, 0.5);
        rgb = vec3(-1.0, 0.0, 1.0);
        rgbx = vec3(-1.0, 0.0, 1.0);
        rbg = vec3(-1.0, 1.0, 0.0);
        rbgx = vec3(-1.0, 1.0, 0.0);
        wx = vec3(0.0);
        rgxb = vec3(0.0, 1.0, -1.0);
        wwx = vec3(0.0);
    }
    if (global.PIXELGRID_H_PRST == 0.0)
    {
        return vec4(global.PIXELGRID_R_SHIFT, global.PIXELGRID_G_SHIFT, global.PIXELGRID_B_SHIFT, global.PIXELGRID_H_COUNT);
    }
    if (global.PIXELGRID_H_PRST == 1.0)
    {
        return vec4(gm, 2.0);
    }
    if (global.PIXELGRID_H_PRST == 2.0)
    {
        return vec4(gmx, 3.0);
    }
    if (global.PIXELGRID_H_PRST == 3.0)
    {
        return vec4(rgb, 3.0);
    }
    if (global.PIXELGRID_H_PRST == 4.0)
    {
        return vec4(rgbx, 4.0);
    }
    if (global.PIXELGRID_H_PRST == 5.0)
    {
        return vec4(rbg, 3.0);
    }
    if (global.PIXELGRID_H_PRST == 6.0)
    {
        return vec4(rbgx, 4.0);
    }
    if (global.PIXELGRID_H_PRST == 7.0)
    {
        return vec4(wx, 2.0);
    }
    if (global.PIXELGRID_H_PRST == 8.0)
    {
        return vec4(rgxb, 4.0);
    }
    return vec4(wwx, 2.0);
}

vec4 PG_get_hmask_preset()
{
    vec4 c = PG_get_hmask_preset_wrapped();
    return c;
}

bool need_doublescan()
{
    bool _318 = global.PIXELGRID_DOUBLESCAN == 1.0;
    bool _335;
    if (_318)
    {
        bool _327 = params.OriginalSize.y < global.MIN_LINES_INTERLACED;
        bool _334;
        if (!_327)
        {
            _334 = global.MIN_LINES_INTERLACED == 0.0;
        }
        else
        {
            _334 = _327;
        }
        _335 = _334;
    }
    else
    {
        _335 = _318;
    }
    return _335;
}

bool pixelgrid_h_needed()
{
    bool _364 = global.DO_PIXELGRID > 0.0;
    bool _371;
    if (_364)
    {
        _371 = global.DO_PIXELGRID_H > 0.0;
    }
    else
    {
        _371 = _364;
    }
    bool _382;
    if (_371)
    {
        bool _376 = global.PIXELGRID_INTR_DISABLE_Y == 1.0;
        bool _380;
        if (_376)
        {
            _380 = is_interlaced();
        }
        else
        {
            _380 = _376;
        }
        _382 = !_380;
    }
    else
    {
        _382 = _371;
    }
    return _382;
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
        vec2 _1378 = get_scaled_coords_aspect(param, param_1, param_2, param_3);
        co_scaled_min = _1378;
        vec2 param_4 = co_scaled_max;
        vec4 param_5 = global.FinalViewportSize;
        float param_6 = in_aspect;
        bool param_7 = isrotated;
        vec2 _1388 = get_scaled_coords_aspect(param_4, param_5, param_6, param_7);
        co_scaled_max = _1388;
    }
    else
    {
        vec2 param_8 = co_scaled_min;
        float param_9 = in_aspect;
        bool param_10 = isrotated;
        float param_11 = do_tate;
        float param_12 = global.GAME_GEOM_INT_SCALE - 1.0;
        vec2 _1402 = integer_scale(param_8, param_9, param_10, param_11, param_12);
        co_scaled_min = _1402;
        vec2 param_13 = co_scaled_max;
        float param_14 = in_aspect;
        bool param_15 = isrotated;
        float param_16 = do_tate;
        float param_17 = global.GAME_GEOM_INT_SCALE - 1.0;
        vec2 _1415 = integer_scale(param_13, param_14, param_15, param_16, param_17);
        co_scaled_max = _1415;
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
            vec2 _1486 = content_geom_override_zoom(param_22, param_23, param_24, param_25, param_26, param_27);
            co_scaled_min = _1486;
            vec2 param_28 = co_scaled_max;
            float param_29 = global.GAME_GEOM_ASPECT;
            float param_30 = in_aspect;
            float param_31 = global.GAME_GEOM_VSHIFT;
            float param_32 = global.GAME_GEOM_HSHIFT;
            float param_33 = global.GAME_GEOM_ZOOM;
            vec2 _1503 = content_geom_override_zoom(param_28, param_29, param_30, param_31, param_32, param_33);
            co_scaled_max = _1503;
        }
    }
    vec2 zoom_modifier_raw = vec2(1.0) / vec2(co_scaled_max.x - co_scaled_min.x, co_scaled_max.y - co_scaled_min.y);
    return (out_size_xy * zoom_modifier_raw) / params.OriginalSize.xy;
}

float get_dotmat_auto_sharpness(float do_tate, bool no_integer_scale, bool rotated, float aspect)
{
    float param = do_tate;
    bool param_1 = no_integer_scale;
    bool param_2 = rotated;
    float param_3 = aspect;
    vec2 param_4 = global.FinalViewportSize.xy;
    vec2 zooms_modifier_xy = get_zooms_modifier(param, param_1, param_2, param_3, param_4);
    float z = min(zooms_modifier_xy.x, zooms_modifier_xy.y);
    float s = _1627[0];
    for (int i = 4; i >= 0; i--)
    {
        if (z > _1622[i])
        {
            s = mix(_1627[i], _1627[i + 1], (z - _1622[i]) / (_1622[i + 1] - _1622[i]));
            break;
        }
    }
    float grid_sharpness = clamp(s, _1627[0], _1627[5]);
    grid_sharpness = mix((grid_sharpness * 1.5) + 0.100000001490116119384765625, grid_sharpness, global.DOT_M_G_STR);
    return grid_sharpness;
}

vec3 kelvin2rgb(inout float k)
{
    k = clamp(k, 1000.0, 40000.0);
    k /= 100.0;
    vec3 pixel;
    if (k <= 66.0)
    {
        pixel.x = 255.0;
        pixel.y = (99.47080230712890625 * log(k)) - 161.11956787109375;
    }
    else
    {
        pixel.x = 329.69873046875 * pow(k - 60.0, -0.133204758167266845703125);
        pixel.y = 288.122161865234375 * pow(k - 60.0, -0.075514845550060272216796875);
    }
    if (k >= 66.0)
    {
        pixel.z = 255.0;
    }
    else
    {
        if (k <= 19.0)
        {
            pixel.z = 0.0;
        }
        else
        {
            pixel.z = (138.517730712890625 * log(k - 10.0)) - 305.0447998046875;
        }
    }
    return pixel / vec3(255.0);
}

float max3(vec3 v)
{
    return max(max(v.x, v.y), v.z);
}

vec3 pixel_push_luminance(vec3 c, float strength)
{
    vec3 param = c;
    float whiteness = clamp(max3(param), 0.0, 1.0);
    return c * vec3(strength * (-whiteness) + strength) + c;
}

vec3 scale_to_range_vec3(vec3 x, float dmin, float dmax)
{
    return (x * (dmax - dmin)) + vec3(dmin);
}

vec3 apply_contrast_brightness(vec3 c, float contrast, float brightness)
{
    vec3 param = c;
    float param_1 = -contrast;
    float param_2 = 1.0 + contrast;
    return scale_to_range_vec3(param, param_1, param_2) + vec3(brightness);
}

vec3 rgb2hsv(vec3 c)
{
    vec4 K = vec4(0.0, -0.3333333432674407958984375, 0.666666686534881591796875, -1.0);
    vec4 p = mix(vec4(c.zy, K.wz), vec4(c.yz, K.xy), vec4(step(c.z, c.y)));
    vec4 q = mix(vec4(p.xyw, c.x), vec4(c.x, p.yzx), vec4(step(p.x, c.x)));
    float d = q.x - min(q.w, q.y);
    return vec3(abs(q.z + ((q.w - q.y) / ((6.0 * d) + 1.0000000133514319600180897396058e-10))), d / (q.x + 1.0000000133514319600180897396058e-10), q.x);
}

float scale_to_range(float x, float dmin, float dmax)
{
    return ((dmax - dmin) * x) + dmin;
}

vec3 hsv2rgb(vec3 c)
{
    vec4 K = vec4(1.0, 0.666666686534881591796875, 0.3333333432674407958984375, 3.0);
    vec3 p = abs((fract(c.xxx + K.xyz) * 6.0) - K.www);
    return mix(K.xxx, clamp(p - K.xxx, vec3(0.0), vec3(1.0)), vec3(c.y)) * c.z;
}

float saturation_get(vec3 rgb)
{
    float Cmax = max(max(rgb.x, rgb.y), rgb.z);
    float Cmin = min(min(rgb.x, rgb.y), rgb.z);
    return (Cmax - Cmin) / (Cmax + 9.9999997473787516355514526367188e-06);
}

vec3 saturation_set_gain(vec3 c, float s)
{
    float gray = dot(c, vec3(0.2125000059604644775390625, 0.7153999805450439453125, 0.07209999859333038330078125));
    return mix(vec3(gray), c, vec3(s));
}

vec3 vibrance_set(vec3 c, float v)
{
    vec3 param = c;
    float start_saturation = saturation_get(param);
    float saturation_compressed = pow(start_saturation, v + 9.9999997473787516355514526367188e-06);
    float saturation_gain = 2.0 - saturation_compressed;
    vec3 param_1 = c;
    float param_2 = saturation_gain;
    return saturation_set_gain(param_1, param_2);
}

vec3 color_tools(inout vec3 pixel, vec3 Temperature_rgb)
{
    vec3 param = pixel;
    float param_1 = global.LUMINANCE;
    pixel = pixel_push_luminance(param, param_1);
    if ((abs(global.CONTRAST) + abs(global.BRIGHTNESS)) > 0.0)
    {
        vec3 param_2 = pixel;
        float param_3 = global.CONTRAST;
        float param_4 = global.BRIGHTNESS;
        pixel = apply_contrast_brightness(param_2, param_3, param_4);
    }
    if (global.TEMPERATURE != 6500.0)
    {
        pixel *= Temperature_rgb;
    }
    if (global.COLOR_MONO_COLORIZE > 0.00999999977648258209228515625)
    {
        vec3 pixel_grayscale = vec3(dot(pixel, vec3(0.2125000059604644775390625, 0.7153999805450439453125, 0.07209999859333038330078125)));
        vec3 param_5 = pixel_grayscale;
        vec3 pixel_in_hsv = rgb2hsv(param_5);
        float lum = pixel_in_hsv.z * pixel_in_hsv.z;
        vec2 bias;
        if (global.COLOR_MONO_HUE_BIAS > 0.0)
        {
            bias = vec2(abs(global.COLOR_MONO_HUE_BIAS), 0.0);
        }
        else
        {
            bias = vec2(0.0, abs(global.COLOR_MONO_HUE_BIAS));
        }
        float param_6 = lum;
        float param_7 = 0.0 - bias.x;
        float param_8 = 1.0 + bias.y;
        lum = scale_to_range(param_6, param_7, param_8);
        pixel_in_hsv.y = 1.0;
        vec3 param_9 = vec3(global.COLOR_MONO_HUE1, 1.0, pixel_in_hsv.z);
        vec3 pixel_rgb_hue1 = hsv2rgb(param_9);
        vec3 param_10 = vec3(global.COLOR_MONO_HUE2, 1.0, pixel_in_hsv.z);
        vec3 pixel_rgb_hue2 = hsv2rgb(param_10);
        vec3 pixel_rgb_hue12 = mix(pixel_rgb_hue2, pixel_rgb_hue1, vec3(lum));
        pixel = mix(pixel, pixel_rgb_hue12, vec3(global.COLOR_MONO_COLORIZE));
    }
    if (global.VIBRANCE > 0.0)
    {
        vec3 param_11 = pixel;
        float param_12 = global.VIBRANCE;
        pixel = vibrance_set(param_11, param_12);
    }
    if (global.SATURATION != 1.0)
    {
        vec3 intensity = vec3(dot(pixel, vec3(0.2125000059604644775390625, 0.7153999805450439453125, 0.07209999859333038330078125)));
        pixel = mix(intensity, pixel, vec3(global.SATURATION));
    }
    return pixel;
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
    bool _1337 = !is_interlaced_1;
    bool _1344;
    if (!_1337)
    {
        _1344 = global.PIXELGRID_INTR_DISABLE_Y >= 1.0;
    }
    else
    {
        _1344 = _1337;
    }
    bool _1351;
    if (!_1344)
    {
        _1351 = global.DO_PIXELGRID_H == 0.0;
    }
    else
    {
        _1351 = _1344;
    }
    return _1351;
}

float is_deltarender_allowed(bool is_interlaced_1)
{
    bool _1354 = deltarender_frame_is_not_forced_refresh();
    bool _1360;
    if (_1354)
    {
        bool param = is_interlaced_1;
        _1360 = deltarender_preconditions_met(param);
    }
    else
    {
        _1360 = _1354;
    }
    return float(_1360);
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
    bool _1577 = (global.PIXELGRID_INTR_DISABLE_Y <= (-1.0)) && bIs_Interlaced;
    bool _1585;
    if (!_1577)
    {
        _1585 = global.PIXELGRID_COREY_FAKE_SCAN == 1.0;
    }
    else
    {
        _1585 = _1577;
    }
    bool _1594;
    if (!_1585)
    {
        _1594 = (global.PIXELGRID_COREY_FAKE_SCAN == (-1.0)) && very_lowres_y;
    }
    else
    {
        _1594 = _1585;
    }
    return _1594;
}

void main()
{
    gl_Position = global.MVP * Position;
    bool bIsRotated = is_rotated();
    vIsRotated = float(bIsRotated);
    bool param = bIsRotated;
    vDo_Tate = need_tate(param);
    vIn_aspect = get_in_aspect();
    vec2 antiburn_TexCoord = TexCoord;
    bool bNeed_NO_integer_scale = need_NO_integer_scale();
    if (bNeed_NO_integer_scale)
    {
        vec2 param_1 = antiburn_TexCoord;
        vec4 param_2 = global.FinalViewportSize;
        float param_3 = vIn_aspect;
        bool param_4 = bIsRotated;
        vec2 _1956 = get_scaled_coords_aspect(param_1, param_2, param_3, param_4);
        vTexCoord = _1956;
    }
    else
    {
        vec2 param_5 = antiburn_TexCoord;
        float param_6 = vIn_aspect;
        bool param_7 = bIsRotated;
        float param_8 = vDo_Tate;
        float param_9 = global.GAME_GEOM_INT_SCALE - 1.0;
        vec2 _1970 = integer_scale(param_5, param_6, param_7, param_8, param_9);
        vTexCoord = _1970 + vec2(0.0, params.OriginalSize.w / 4.0);
    }
    if (global.DO_GLOBAL_SHZO == 1.0)
    {
        if (bNeed_NO_integer_scale)
        {
            vec2 param_10 = vTexCoord + vec2(-global.GLOBAL_OFFX, -global.GLOBAL_OFFY);
            float param_11 = global.GLOBAL_ZOOM;
            vTexCoord = zoom(param_10, param_11);
        }
        else
        {
            vTexCoord += vec2(-global.GLOBAL_OFFX, -global.GLOBAL_OFFY);
        }
    }
    vOutputCoord = antiburn_TexCoord;
    vec2 param_12 = vOutputCoord;
    vBg_img_coords = get_bg_image_coords(param_12);
    vec2 param_13 = vOutputCoord;
    vec2 _2017 = get_unrotated_output_coords(param_13);
    vUnrotated_Output_coords = _2017;
    bool bIs_Interlaced = is_interlaced();
    vScanlinePeriod_multiplier = 1.0;
    vInterlace_offset = 0.0;
    bool param_14 = bIs_Interlaced;
    if (scanlines_will_alternate(param_14))
    {
        vScanlinePeriod_multiplier = 0.5;
        vInterlace_offset = 2.35619449615478515625;
        if (frame_is_even())
        {
            vInterlace_offset += 4.7123889923095703125;
        }
    }
    vPG_offsets_and_size = PG_get_hmask_preset();
    float _2038 = vPG_offsets_and_size.w;
    vec4 _2040 = vPG_offsets_and_size;
    vec3 _2042 = _2040.xyz * (3.1415927410125732421875 / _2038);
    vPG_offsets_and_size.x = _2042.x;
    vPG_offsets_and_size.y = _2042.y;
    vPG_offsets_and_size.z = _2042.z;
    vec2 PG_OutputSize_tated;
    vec2 PG_OutputCoord_tated;
    if (vDo_Tate == 0.0)
    {
        PG_OutputSize_tated = params.OutputSize.xy;
        PG_OutputCoord_tated = vOutputCoord + vec2(9.9999997473787516355514526367188e-06);
        vPG_OriginalSize_tated_mul_pi = params.OriginalSize.xy * 3.1415927410125732421875;
    }
    else
    {
        PG_OutputSize_tated = params.OutputSize.yx;
        PG_OutputCoord_tated = vOutputCoord.yx;
        vPG_OriginalSize_tated_mul_pi = params.OriginalSize.yx * 3.1415927410125732421875;
    }
    vInteger_fragment_x = PG_OutputCoord_tated.x * PG_OutputSize_tated.x;
    float rgbw_size;
    if ((global.PIXELGRID_OFFSET_CORE * global.PIXELGRID_OFFSET_CORE_W) > 0.0)
    {
        rgbw_size = 1.0 / global.PIXELGRID_OFFSET_CORE_W;
    }
    else
    {
        rgbw_size = 1.0 / vPG_offsets_and_size.w;
    }
    vPG_freq_base_screen = (vec2(rgbw_size, 0.5) * 3.1415927410125732421875) * (PG_OutputCoord_tated * PG_OutputSize_tated);
    if (need_doublescan())
    {
        vPG_OriginalSize_tated_mul_pi.y *= 2.0;
    }
    float PG_period_multiplier_x = 1.0 / global.PIXELGRID_MUL_X;
    if (PG_period_multiplier_x < 0.0)
    {
        PG_period_multiplier_x = 1.0 / (-PG_period_multiplier_x);
    }
    bool _2129 = global.PIXELGRID_SIZE_W == 0.0;
    bool _2136;
    if (_2129)
    {
        _2136 = global.PIXELGRID_TVL_X > 0.0;
    }
    else
    {
        _2136 = _2129;
    }
    if (_2136)
    {
        PG_period_multiplier_x = global.PIXELGRID_TVL_X / params.OriginalSize.x;
    }
    vPG_OriginalSize_tated_mul_pi.x *= PG_period_multiplier_x;
    vPG_freq_base_screen.x *= PG_period_multiplier_x;
    vPG_mask_height = global.PIXELGRID_Y_MASK_HEIGHT;
    if (vPG_mask_height < 0.0)
    {
        vPG_mask_height = 1.0 / (-vPG_mask_height);
    }
    bool _2169 = global.PIXELGRID_Y_MASK_SHIFT < 0.0;
    bool _2176;
    if (_2169)
    {
        _2176 = global.PIXELGRID_Y_MASK_COORDS == 1.0;
    }
    else
    {
        _2176 = _2169;
    }
    bool _2183;
    if (_2176)
    {
        _2183 = fract(1.0 / vPG_mask_height) == 0.0;
    }
    else
    {
        _2183 = _2176;
    }
    bool y_mask_align_to_screen_lines = _2183;
    if (y_mask_align_to_screen_lines)
    {
        vPG_y_shift = vPG_mask_height * 0.785398185253143310546875;
    }
    else
    {
        vPG_y_shift = global.PIXELGRID_Y_MASK_SHIFT * 3.1415927410125732421875;
    }
    vDo_pixelgrid_h = float(pixelgrid_h_needed());
    vDotMat_Grid_Sharpness = global.DOT_M_G_SHARP;
    if (global.DOT_M_G_SHARP == 0.0)
    {
        float param_15 = vDo_Tate;
        bool param_16 = bNeed_NO_integer_scale;
        bool param_17 = bIsRotated;
        float param_18 = vIn_aspect;
        vDotMat_Grid_Sharpness = get_dotmat_auto_sharpness(param_15, param_16, param_17, param_18);
    }
    vDotMat_Grid_Color = vec3(global.DOT_M_G_BRT);
    if ((global.DO_DOT_MATRIX + global.DO_CCORRECTION) > 1.10000002384185791015625)
    {
        float param_19 = global.TEMPERATURE;
        vec3 _2239 = kelvin2rgb(param_19);
        vec3 param_20 = vec3(global.DOT_M_G_BRT);
        vec3 param_21 = _2239;
        vec3 _2242 = color_tools(param_20, param_21);
        vDotMat_Grid_Color = _2242;
        vDotMat_Grid_Color *= global.DOT_M_G_BRT;
    }
    bool param_22 = bIs_Interlaced;
    vDeltaRenderOk = is_deltarender_allowed(param_22);
    vFake_scanline_period = 0.0;
    vec2 param_23 = params.OutputSize.xy;
    vec4 param_24 = params.OriginalSize;
    float param_25 = vDo_Tate;
    bool param_26 = bIsRotated;
    bool param_27 = !bNeed_NO_integer_scale;
    float param_28 = vIn_aspect;
    float param_29 = vScanlinePeriod_multiplier;
    bool very_lowres_y = fn_very_lowres_y(param_23, param_24, param_25, param_26, param_27, param_28, param_29);
    bool param_30 = very_lowres_y;
    bool param_31 = bIs_Interlaced;
    if (fake_scanlines_needed(param_30, param_31))
    {
        vec4 out_size = params.OutputSize;
        vec4 ori_size = params.OriginalSize;
        vec2 out_coord = vOutputCoord;
        float param_32 = vDo_Tate;
        bool param_33 = bNeed_NO_integer_scale;
        bool param_34 = bIsRotated;
        float param_35 = vIn_aspect;
        vec2 param_36 = global.FinalViewportSize.xy;
        vec2 zoom_modifier = get_zooms_modifier(param_32, param_33, param_34, param_35, param_36);
        if (vDo_Tate == 1.0)
        {
            vec4 _2305 = out_size;
            out_size.x = _2305.yx.x;
            out_size.y = _2305.yx.y;
            ori_size = ori_size.yxwz;
            out_coord = out_coord.yx;
            zoom_modifier = zoom_modifier.yx;
        }
        float target_line_size = ori_size.w;
        if (need_doublescan())
        {
            target_line_size /= 2.0;
        }
        else
        {
            if ((global.PIXELGRID_INTR_DISABLE_Y == (-2.0)) && bIs_Interlaced)
            {
                target_line_size /= 1.5;
            }
        }
        float rounded_denominator = round((zoom_modifier.y * params.OriginalSize.y) * target_line_size);
        rounded_denominator = max(rounded_denominator, 2.0);
        float fake_scanlines_numlines = out_size.y / rounded_denominator;
        vFake_scanline_period = (3.1415927410125732421875 * fake_scanlines_numlines) * out_coord.y;
        vInterlace_offset += 1.0;
    }
    vPG_offsets_and_size.w = 3.1415927410125732421875 / vPG_offsets_and_size.w;
}

