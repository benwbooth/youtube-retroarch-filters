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
flat out float vIn_Aspect;
out vec2 vCoordsAdapted;
out vec2 vCoords_shade;
out vec2 vCoordsBackdrop;

bool is_rotated_new()
{
    bool _53 = float(params.Rotation) == 1.0;
    bool _62;
    if (!_53)
    {
        _62 = float(params.Rotation) == 3.0;
    }
    else
    {
        _62 = _53;
    }
    return _62;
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

vec2 zoomout_coords(vec2 in_coords, float zoom_out)
{
    float zoom_1 = 1.0 + zoom_out;
    float zoffset = zoom_out * 0.5;
    return (in_coords * zoom_1) - vec2(zoffset);
}

vec2 overlay_image_coords(vec2 co)
{
    vec2 param = co + vec2(global.BACKDROP_OFFX, global.BACKDROP_OFFY);
    float param_1 = global.BACKDROP_ZOOM;
    return zoom(param, param_1);
}

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    vIn_Aspect = get_in_aspect();
    vCoordsAdapted = vTexCoord;
    if (global.DO_GAME_GEOM_OVERRIDE > 0.5)
    {
        vec2 param = vCoordsAdapted;
        float param_1 = global.GAME_GEOM_ASPECT;
        float param_2 = get_in_aspect();
        float param_3 = global.GAME_GEOM_VSHIFT;
        float param_4 = global.GAME_GEOM_HSHIFT;
        float param_5 = global.GAME_GEOM_ZOOM;
        vec2 _314 = content_geom_override_zoom(param, param_1, param_2, param_3, param_4, param_5);
        vCoordsAdapted = _314;
    }
    vec2 param_6 = vCoordsAdapted;
    float param_7 = global.BEZEL_RFL_ZOOM * 0.100000001490116119384765625;
    vCoordsAdapted = zoomout_coords(param_6, param_7);
    vec2 param_8 = vTexCoord;
    float param_9 = 1.0499999523162841796875;
    vCoords_shade = zoom(param_8, param_9);
    vCoordsBackdrop = vCoordsAdapted;
    if ((global.DO_BACKDROP * global.BACKDROP_JUST_TUBE) > 0.0)
    {
        vec2 param_10 = vCoordsAdapted;
        vCoordsBackdrop = overlay_image_coords(param_10);
    }
}

