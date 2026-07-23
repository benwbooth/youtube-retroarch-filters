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

uniform highp sampler2D Source;
uniform highp sampler2D colortools_and_ntsc_pass;
uniform highp sampler2D sideshade;
uniform highp sampler2D colortools_and_ntsc_passFeedback;

in highp vec2 vCoords_zoomout;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
flat in highp float vIn_Aspect;
flat in highp vec2 vFuzzy_main_pass_stage_1;
flat in highp float vDo_Curvature;
in highp vec2 vTexCoord_rotated_maybe;
flat in highp vec3 vShadesUDS;

bool fps_halver_is_skipped_frame()
{
    return false;
}

highp vec2 smoothstep_fast(highp float edge0, highp float edge1, highp vec2 x)
{
    return clamp((x - vec2(edge0)) / vec2(edge1 - edge0), vec2(0.0), vec2(1.0));
}

highp float corners_shade(highp vec2 co, highp float size_multiplier)
{
    highp float gradient_start = 1.0 - ((0.0949999988079071044921875 * size_multiplier) + (0.0949999988079071044921875 * size_multiplier));
    highp float gradient_end = 1.0 - (0.0949999988079071044921875 * size_multiplier);
    highp float param = gradient_start - 0.5;
    highp float param_1 = gradient_end - 0.5;
    highp vec2 param_2 = abs(co - vec2(0.5));
    highp vec2 gradients = smoothstep_fast(param, param_1, param_2);
    highp float squares = gradients.x * gradients.y;
    return squares;
}

highp vec2 radius_blur_adapt_ext_inaspect(highp float bsize, highp float aspect)
{
    highp vec2 r;
    r.x = bsize / 360.0;
    r.y = r.x * aspect;
    return r;
}

highp vec3 bloom(highp sampler2D smp, highp vec2 uv, highp vec4 smpsize, highp vec2 bsize, highp float quality, highp float start_offset, highp float lod)
{
    highp vec3 color = vec3(0.0);
    highp float step_i = 1.0 / quality;
    for (highp float step_d = 0.785398185253143310546875, d = start_offset; d < 6.283185482025146484375; d += step_d)
    {
        highp vec2 dir = vec2(cos(d), sin(d)) * bsize;
        for (highp float i = step_i; i <= 1.0; i += step_i)
        {
            color += textureLod(smp, uv + (dir * i), lod).xyz;
        }
    }
    return color * (step_i / 8.0);
}

bool is_rotated_new()
{
    bool _105 = float(params.Rotation) == 1.0;
    bool _114;
    if (!_105)
    {
        _114 = float(params.Rotation) == 3.0;
    }
    else
    {
        _114 = _105;
    }
    return _114;
}

bool is_rotated()
{
    return is_rotated_new();
}

highp float get_in_aspect()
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
    highp float OriginalAspectRotated = 1.33333003520965576171875;
    highp float StretchedAspect = global.FinalViewportSize.x / global.FinalViewportSize.y;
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

highp vec3 apply_fuzzy_main_pass_stage_2(highp vec3 pixel_in, highp vec2 stage1)
{
    return pow(pixel_in, vec3(stage1.y)) * stage1.x;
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

highp vec2 smoothstep_fast(highp vec2 edge0, highp vec2 edge1, highp vec2 x)
{
    return clamp((x - edge0) / (edge1 - edge0), vec2(0.0), vec2(1.0));
}

highp float light_fadeout(highp vec2 co)
{
    highp vec2 param = vec2(global.BEZEL_LIGHT_NO_FADEOUT);
    highp vec2 param_1 = vec2(0.4000000059604644775390625);
    highp vec2 param_2 = abs(co - vec2(0.5));
    highp vec2 gradients = smoothstep_fast(param, param_1, param_2);
    return gradients.x * gradients.y;
}

void main()
{
    if (fps_halver_is_skipped_frame())
    {
        return;
    }
    if (global.DO_BEZEL == 0.0)
    {
        return;
    }
    highp float skip_border = 0.07999999821186065673828125;
    bool _508 = vCoords_zoomout.x > skip_border;
    bool _516;
    if (_508)
    {
        _516 = vCoords_zoomout.x < (1.0 - skip_border);
    }
    else
    {
        _516 = _508;
    }
    bool _523;
    if (_516)
    {
        _523 = vCoords_zoomout.y > skip_border;
    }
    else
    {
        _523 = _516;
    }
    bool _531;
    if (_523)
    {
        _531 = vCoords_zoomout.y < (1.0 - skip_border);
    }
    else
    {
        _531 = _523;
    }
    if (_531)
    {
        FragColor.x = 0.0;
        FragColor.y = 0.0;
        FragColor.z = 0.0;
        return;
    }
    highp float shade_sharp_blur = texture(Source, vCoords_zoomout).w;
    highp vec2 param = vTexCoord;
    highp float param_1 = 0.89999997615814208984375;
    highp float fcorners_shade = (corners_shade(param, param_1) * 0.60000002384185791015625) * 0.89999997615814208984375;
    shade_sharp_blur = max(fcorners_shade, shade_sharp_blur);
    highp float blur_radius = shade_sharp_blur * 3.5;
    blur_radius = max(blur_radius, 1.0);
    highp float param_2 = blur_radius;
    highp float param_3 = vIn_Aspect;
    highp vec2 blur_radius_adpt = radius_blur_adapt_ext_inaspect(param_2, param_3);
    highp float start_offset = 0.19634954631328582763671875;
    highp vec2 param_4 = vCoords_zoomout;
    highp vec4 param_5 = global.FinalViewportSize;
    highp vec2 param_6 = blur_radius_adpt;
    highp float param_7 = 1.0;
    highp float param_8 = start_offset;
    highp float param_9 = 0.0;
    highp vec3 pixel_out = bloom(Source, param_4, param_5, param_6, param_7, param_8, param_9);
    pixel_out *= global.BEZEL_REFL_STRENGTH;
    highp vec2 co_diffused = vCoords_zoomout;
    if (global.DO_GAME_GEOM_OVERRIDE > 0.5)
    {
        highp vec2 param_10 = vCoords_zoomout;
        highp float param_11 = global.GAME_GEOM_ASPECT;
        highp float param_12 = get_in_aspect();
        highp float param_13 = global.GAME_GEOM_VSHIFT;
        highp float param_14 = global.GAME_GEOM_HSHIFT;
        highp float param_15 = global.GAME_GEOM_ZOOM;
        highp vec2 _627 = content_geom_override_zoom(param_10, param_11, param_12, param_13, param_14, param_15);
        co_diffused = _627;
    }
    highp vec3 pixel_diffused = textureLod(colortools_and_ntsc_pass, co_diffused, 6.0).xyz;
    pixel_diffused = pow(pixel_diffused, vec3(global.IN_GLOW_GAMMA));
    pixel_out += (pixel_diffused * global.BEZEL_DIFFUSION_STR);
    highp vec3 param_16 = pixel_out;
    highp vec2 param_17 = vFuzzy_main_pass_stage_1;
    pixel_out = apply_fuzzy_main_pass_stage_2(param_16, param_17);
    if (vDo_Curvature > 0.0)
    {
        highp vec2 param_18 = vTexCoord;
        highp vec2 param_19 = vec2(-global.GEOM_WARP_X, -global.GEOM_WARP_Y);
        highp float param_20 = 0.5;
        highp vec2 curvedco = Warp_koko(param_18, param_19, param_20);
        highp vec2 param_21 = curvedco;
        pixel_out *= vec3(light_fadeout(param_21));
    }
    else
    {
        highp vec2 param_22 = vTexCoord;
        pixel_out *= vec3(light_fadeout(param_22));
    }
    highp vec3 side_shade_lut_DRUL = textureLod(sideshade, vTexCoord_rotated_maybe, 0.0).xyz;
    highp float side_shade = dot(side_shade_lut_DRUL, vShadesUDS.yzx);
    highp vec2 param_23 = vTexCoord;
    highp float param_24 = 1.125;
    highp float fcorners_dark = 1.0 - (corners_shade(param_23, param_24) * global.BEZEL_CORNER_DARK);
    FragColor = vec4(pixel_out * fcorners_dark, side_shade);
}

