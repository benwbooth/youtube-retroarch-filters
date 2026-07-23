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

uniform highp sampler2D avglum_pass;
uniform highp sampler2D colortools_and_ntsc_pass;
uniform highp sampler2D backdrop;
uniform highp sampler2D colortools_and_ntsc_passFeedback;
uniform highp sampler2D ambi_temporal_passFeedback;
uniform highp sampler2D avglum_passFeedback;

flat in highp float vIs_rotated;
flat in highp float vAMBI_STRETCH;
flat in highp float vLedBorder_min;
flat in highp float vSmpBorder_min;
flat in highp float lod;
flat in highp float vLed_step;
flat in highp float vSmp_step;
flat in highp float vLedBorder_max;
flat in highp float vSmpBorder_max;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 pre_pass_coords;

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

bool is_rotated_new()
{
    bool _149 = float(params.Rotation) == 1.0;
    bool _158;
    if (!_149)
    {
        _158 = float(params.Rotation) == 3.0;
    }
    else
    {
        _158 = _149;
    }
    return _158;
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

highp vec2 content_geom_override_zoom_inv(inout highp vec2 co, highp float aspect, highp float in_aspect, highp float vshift, highp float hshift, highp float out_zoom)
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
    highp float param_1 = 1.0 / out_zoom;
    return zoom(param, param_1);
}

bool is_first_inside_rect(highp vec2 point, highp vec4 rect)
{
    highp vec2 bounded = clamp(point, rect.xy, rect.zw);
    return all(equal(point, bounded));
}

highp vec2 zoomxy(highp vec2 co, highp vec2 zoom_factor)
{
    return vec2(0.5) + ((co - vec2(0.5)) / zoom_factor);
}

highp float fcircle_smooth(highp vec2 coords, highp vec2 middle, highp float f_radius, highp float FALLOFF)
{
    highp float fdistance = distance(middle, vec2(coords.x, coords.y));
    return 1.0 - smoothstep(f_radius - FALLOFF, f_radius + FALLOFF, fdistance);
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

highp float max3(highp vec3 v)
{
    return max(max(v.x, v.y), v.z);
}

highp vec3 pixel_push_luminance(highp vec3 c, highp float strength)
{
    highp vec3 param = c;
    highp float whiteness = clamp(max3(param), 0.0, 1.0);
    return c * vec3(strength * (-whiteness) + strength) + c;
}

highp vec3 ambi_push_pass(highp vec2 coords, highp float f_lod)
{
    highp vec2 smp_coords = coords;
    if (global.AUTOCROP_MAX > 0.0)
    {
        highp float autocrop_zoom = texture(avglum_pass, vec2(0.125)).w;
        highp vec2 param = smp_coords;
        highp float param_1 = autocrop_zoom;
        smp_coords = zoom(param, param_1);
    }
    highp vec3 pixel_out = textureLod(colortools_and_ntsc_pass, smp_coords, f_lod).xyz;
    if ((global.DO_BACKDROP * global.BACKDROP_JUST_TUBE) > 0.0)
    {
        highp vec2 param_2 = coords;
        highp vec4 _530 = pixel_overlay_image_stretch(backdrop, param_2);
        highp vec4 backdrop_img = _530;
        highp vec3 blended = (pixel_out + vec3(global.DO_BACKDROP)) * backdrop_img.xyz;
        pixel_out = mix(pixel_out, blended, vec3(backdrop_img.w));
    }
    pixel_out = pow(pixel_out, vec3(global.AMBI_GAMMA));
    highp vec3 param_3 = pixel_out;
    highp float param_4 = global.AMBI_POWER - 1.0;
    pixel_out = pixel_push_luminance(param_3, param_4);
    return pixel_out;
}

highp vec3 ambi_pre_pass(inout highp vec2 coords)
{
    if (global.DO_TILT == 1.0)
    {
        highp vec2 param = coords;
        highp float param_1 = vIs_rotated;
        highp float param_2 = global.TILT_X;
        highp vec2 _598 = tilt(param, param_1, param_2);
        coords = _598;
    }
    highp vec2 skip_coords = coords;
    if (global.DO_GAME_GEOM_OVERRIDE > 0.5)
    {
        highp vec2 param_3 = skip_coords;
        highp float param_4 = global.GAME_GEOM_ASPECT;
        highp float param_5 = get_in_aspect();
        highp float param_6 = global.GAME_GEOM_VSHIFT;
        highp float param_7 = global.GAME_GEOM_HSHIFT;
        highp float param_8 = global.GAME_GEOM_ZOOM;
        highp vec2 _627 = content_geom_override_zoom_inv(param_3, param_4, param_5, param_6, param_7, param_8);
        skip_coords = _627;
    }
    highp vec2 param_9 = skip_coords;
    highp vec4 param_10 = vec4(0.07999999821186065673828125, 0.07999999821186065673828125, 0.920000016689300537109375, 0.920000016689300537109375);
    if (is_first_inside_rect(param_9, param_10))
    {
        return vec3(0.0);
    }
    highp float z1 = distance(vec2(0.5), coords);
    highp vec2 param_11 = coords;
    highp vec2 param_12 = vec2(1.0 + z1);
    highp vec2 zoomed_coords = zoomxy(param_11, param_12);
    coords = mix(coords, zoomed_coords, vec2(vAMBI_STRETCH * 0.5));
    highp float lAMBI_FALLOFF = global.AMBI_FALLOFF + ((z1 * vAMBI_STRETCH) * 0.5);
    highp vec3 pixel_out = vec3(0.0);
    highp vec2 led_point = vec2(vLedBorder_min);
    highp vec2 smp_point = vec2(vSmpBorder_min);
    for (int i = 1; i <= 8; i++)
    {
        highp vec2 param_13 = coords;
        highp vec2 param_14 = led_point;
        highp float param_15 = 0.001000000047497451305389404296875;
        highp float param_16 = lAMBI_FALLOFF;
        highp float circle_shape = fcircle_smooth(param_13, param_14, param_15, param_16);
        highp vec2 param_17 = smp_point;
        highp float param_18 = lod;
        highp vec3 circle_color = ambi_push_pass(param_17, param_18);
        pixel_out += (circle_color * circle_shape);
        led_point.y += vLed_step;
        smp_point.y += vSmp_step;
    }
    led_point = vec2(vLedBorder_max, vLedBorder_min);
    smp_point = vec2(vSmpBorder_max, vSmpBorder_min);
    for (int i_1 = 1; i_1 <= 8; i_1++)
    {
        highp vec2 param_19 = coords;
        highp vec2 param_20 = led_point;
        highp float param_21 = 0.001000000047497451305389404296875;
        highp float param_22 = lAMBI_FALLOFF;
        highp float circle_shape_1 = fcircle_smooth(param_19, param_20, param_21, param_22);
        highp vec2 param_23 = smp_point;
        highp float param_24 = lod;
        highp vec3 circle_color_1 = ambi_push_pass(param_23, param_24);
        pixel_out += (circle_color_1 * circle_shape_1);
        led_point.y += vLed_step;
        smp_point.y += vSmp_step;
    }
    led_point = vec2(vLedBorder_min + vLed_step, vLedBorder_min);
    smp_point = vec2(vSmpBorder_min + vSmp_step, vSmpBorder_min);
    for (int i_2 = 1; i_2 <= 6; i_2++)
    {
        highp vec2 param_25 = coords;
        highp vec2 param_26 = led_point;
        highp float param_27 = 0.001000000047497451305389404296875;
        highp float param_28 = lAMBI_FALLOFF;
        highp float circle_shape_2 = fcircle_smooth(param_25, param_26, param_27, param_28);
        highp vec2 param_29 = smp_point;
        highp float param_30 = lod;
        highp vec3 circle_color_2 = ambi_push_pass(param_29, param_30);
        pixel_out += (circle_color_2 * circle_shape_2);
        led_point.x += vLed_step;
        smp_point.x += vSmp_step;
    }
    led_point = vec2(vLedBorder_min + vLed_step, vLedBorder_max);
    smp_point = vec2(vSmpBorder_min + vSmp_step, vSmpBorder_max);
    for (int i_3 = 1; i_3 <= 6; i_3++)
    {
        highp vec2 param_31 = coords;
        highp vec2 param_32 = led_point;
        highp float param_33 = 0.001000000047497451305389404296875;
        highp float param_34 = lAMBI_FALLOFF;
        highp float circle_shape_3 = fcircle_smooth(param_31, param_32, param_33, param_34);
        highp vec2 param_35 = smp_point;
        highp float param_36 = lod;
        highp vec3 circle_color_3 = ambi_push_pass(param_35, param_36);
        pixel_out += (circle_color_3 * circle_shape_3);
        led_point.x += vLed_step;
        smp_point.x += vSmp_step;
    }
    return pow(pixel_out, vec3(1.0) / vec3(1.0 + vAMBI_STRETCH));
}

highp vec3 pixel_sanitize(highp vec3 color_in)
{
    return clamp(color_in, vec3(0.0), vec3(10.0));
}

highp float rgb_to_gray(highp vec3 rgb)
{
    return dot(rgb, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
}

bool scene_changed()
{
    highp vec3 present_color = textureLod(colortools_and_ntsc_pass, vec2(0.5), 20.0).xyz;
    highp vec3 past_color = textureLod(colortools_and_ntsc_passFeedback, vec2(0.5), 20.0).xyz;
    highp vec3 param = past_color;
    highp float past_lum = rgb_to_gray(param);
    highp vec3 param_1 = present_color;
    highp float present_lum = rgb_to_gray(param_1);
    highp float diff_lum = abs(past_lum - present_lum);
    return diff_lum >= 0.300000011920928955078125;
}

highp float ambi_step(highp float start, highp float end, highp float mystep)
{
    highp float diff = start - end;
    if (abs(diff) < mystep)
    {
        return end;
    }
    if (start >= end)
    {
        return start - mystep;
    }
    else
    {
        return start + mystep;
    }
}

highp vec3 ambi_step_rgb(highp vec3 s, highp vec3 d, highp vec3 mystep)
{
    highp float param = s.x;
    highp float param_1 = d.x;
    highp float param_2 = mystep.x;
    highp float param_3 = s.y;
    highp float param_4 = d.y;
    highp float param_5 = mystep.y;
    highp float param_6 = s.z;
    highp float param_7 = d.z;
    highp float param_8 = mystep.z;
    return vec3(ambi_step(param, param_1, param_2), ambi_step(param_3, param_4, param_5), ambi_step(param_6, param_7, param_8));
}

highp vec4 pixel_ambilight(highp vec2 local_pre_pass_coords)
{
    highp vec2 param = local_pre_pass_coords;
    highp vec3 _977 = ambi_pre_pass(param);
    highp vec3 present_pixel = _977;
    highp vec3 param_1 = present_pixel;
    present_pixel = pixel_sanitize(param_1);
    if (dot(global.colortools_and_ntsc_passSize.xy, vec2(1.0)) != dot(global.colortools_and_ntsc_passFeedbackSize.xy, vec2(1.0)))
    {
        return vec4(present_pixel, 0.0);
    }
    highp vec4 past_pixel = texture(ambi_temporal_passFeedback, vTexCoord);
    highp float scene_change_remaining = past_pixel.w;
    if (scene_changed())
    {
        scene_change_remaining = 4.0;
    }
    highp vec3 mystep;
    if (scene_change_remaining > 0.0)
    {
        mystep = vec3(max(1.0 / global.AMBI_STEPS, 0.25));
        scene_change_remaining -= 0.25;
    }
    else
    {
        mystep = abs((past_pixel.xyz - present_pixel) / vec3(global.AMBI_STEPS));
    }
    highp vec3 param_2 = past_pixel.xyz;
    highp vec3 param_3 = present_pixel;
    highp vec3 param_4 = mystep;
    return vec4(ambi_step_rgb(param_2, param_3, param_4), scene_change_remaining);
}

void main()
{
    if (global.DO_AMBILIGHT != 1.0)
    {
        FragColor = vec4(0.0, 0.0, 0.0, 1.0);
        return;
    }
    highp vec2 param = pre_pass_coords;
    FragColor = pixel_ambilight(param);
}

