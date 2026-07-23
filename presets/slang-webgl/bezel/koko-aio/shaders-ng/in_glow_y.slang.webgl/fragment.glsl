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

uniform highp sampler2D colortools_and_ntsc_passFeedback;
uniform highp sampler2D colortools_and_ntsc_pass;
uniform highp sampler2D Source;
uniform highp sampler2D shift_and_bleed_pass;
uniform highp sampler2D upscale_pass;

in highp vec2 vDynamicSeed_noise;
flat in highp vec2 vR_offset;
flat in highp vec2 vG_offset;
flat in highp vec2 vB_offset;
flat in highp float vDeltaRenderOk;
in highp vec2 vTexCoord;
in highp float vWarpedglow_vtexcoord_offsets_plus;
in highp float vWarpedglow_vtexcoord_offsets_minus;
flat in highp float vWarpedglow;
flat in highp float vDo_wtfl;
flat in highp float vGlow_Gain;
layout(location = 0) out highp vec4 FragColor;
flat in highp float vIn_glow_h_adapted;
flat in highp float vSharp_sub;
flat in highp float vWtfl_sharpness_y;
flat in highp float vIn_glow_edge_defocus_strength;
flat in highp float vIn_glow_edge_sharpness;
flat in highp float glow_h_inside_interval;
flat in highp float vDoInGlowBias;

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

highp float delta_render_enabled()
{
    return 0.0;
}

highp float delta_render_get_check_area()
{
    return 1.0;
}

highp float delta_render_changed(highp sampler2D smp_past, highp sampler2D smp_now, highp vec2 co, highp float lod)
{
    highp vec3 s1 = textureLod(smp_now, co, 1.0).xyz;
    highp vec3 s2 = textureLod(smp_past, co, 1.0).xyz;
    highp vec3 m1 = textureLod(smp_now, co, lod).xyz;
    highp vec3 m2 = textureLod(smp_past, co, lod).xyz;
    if (all(equal(m1, m2)) && all(equal(s1, s2)))
    {
        return 0.0;
    }
    else
    {
        return 1.0;
    }
}

highp float scale_to_range(highp float x, highp float dmin, highp float dmax)
{
    return ((dmax - dmin) * x) + dmin;
}

highp float apply_contrast_brightness(highp float c, highp float contrast, highp float brightness)
{
    highp float param = c;
    highp float param_1 = -contrast;
    highp float param_2 = 1.0 + contrast;
    return scale_to_range(param, param_1, param_2) + brightness;
}

highp vec2 smoothstep_fast(highp vec2 edge0, highp vec2 edge1, highp vec2 x)
{
    return clamp((x - edge0) / (edge1 - edge0), vec2(0.0), vec2(1.0));
}

highp float distance_from_edge_linear(highp vec2 co, highp float aoe_inv)
{
    highp vec2 param = vec2(0.500010013580322265625);
    highp vec2 param_1 = vec2(aoe_inv);
    highp vec2 param_2 = abs(co - vec2(0.5));
    highp vec2 s = smoothstep_fast(param, param_1, param_2);
    highp float dfe = s.x * s.y;
    return dfe;
}

highp vec3 decon_passthrough(highp sampler2D smp, highp vec2 co, highp float offset_multiplier)
{
    return vec3(texture(smp, co + (vR_offset * offset_multiplier)).x, texture(smp, co + (vG_offset * offset_multiplier)).y, texture(smp, co + (vB_offset * offset_multiplier)).z);
}

highp vec3 clip_to_white_maybe(inout highp vec3 c)
{
    highp vec3 clips = max(vec3(0.0), c - vec3(1.0));
    c += (vec3(clips.y + clips.z, clips.x + clips.z, clips.x + clips.y) * global.CLIP_TO_WHITE);
    return c;
}

bool bdelta_render_enabled()
{
    return false;
}

highp float random_fast(highp vec2 seed)
{
    highp float noise_out = fract(sin(dot(seed, vec2(12.98980045318603515625, 78.233001708984375))) * 43758.546875);
    return noise_out;
}

highp float smoothstep_fast(highp float edge0, highp float edge1, highp float x)
{
    return clamp((x - edge0) / (edge1 - edge0), 0.0, 1.0);
}

highp float get_rf_noise(highp vec2 seed)
{
    highp vec2 param = seed;
    highp float anoise = random_fast(param);
    highp float param_1 = anoise;
    highp float param_2 = (-global.RF_NOISE_STRENGTH) * global.RF_NOISE_STRENGTH;
    highp float param_3 = global.RF_NOISE_STRENGTH * global.RF_NOISE_STRENGTH;
    highp float param_4 = 0.980000019073486328125;
    highp float param_5 = 1.0;
    highp float param_6 = anoise;
    return scale_to_range(param_1, param_2, param_3) + (smoothstep_fast(param_4, param_5, param_6) * global.RF_NOISE_SPARK);
}

highp vec3 apply_noise_to(inout highp vec3 c)
{
    if (bdelta_render_enabled())
    {
        return c;
    }
    c = pow(c, vec3(1.0 / global.IN_GLOW_GAMMA));
    highp vec2 param = vDynamicSeed_noise;
    c += vec3(get_rf_noise(param));
    c = max(c, vec3(0.0));
    c = pow(c, vec3(global.IN_GLOW_GAMMA));
    return c;
}

highp vec4 texture_NEAREST_lod(highp sampler2D tex, highp vec2 co_linear, highp vec4 tex_size, highp float lod)
{
    highp vec2 integerCoords = floor(co_linear * tex_size.xy);
    highp vec2 co_nearest = (integerCoords + vec2(0.5)) * tex_size.zw;
    return textureLod(tex, co_nearest, 0.0);
}

highp vec2 unpack_21(highp float result, highp float compensation)
{
    highp float hi = floor(result / 1024.0) * 1024.0;
    highp float mid = floor((result - hi) / 1.0) * 1.0;
    highp vec2 o = vec2(hi / 32768.0, mid / 1024.0) * compensation;
    return clamp(o, vec2(0.0), vec2(1.0));
}

highp vec3 blur9_y(highp sampler2D image, highp vec2 uv, highp vec2 sourcesize, highp float sharpness_y)
{
    highp float resolution = sourcesize.y * sharpness_y;
    highp vec2 off1 = vec2(0.0, 1.384615421295166015625 / resolution);
    highp vec2 off2 = vec2(0.0, 3.23076915740966796875 / resolution);
    highp vec3 w = vec3(0.2270270287990570068359375, 0.3162162303924560546875, 0.0702702701091766357421875);
    highp vec3 color = texture(image, uv).xyz * w.x;
    color += ((texture(image, uv + off1).xyz + texture(image, uv - off1).xyz) * w.y);
    color += ((texture(image, uv + off2).xyz + texture(image, uv - off2).xyz) * w.z);
    return color;
}

highp vec3 blur9_y_box(highp sampler2D image, highp vec2 uv, highp vec2 sourcesize, highp float sharpness_y, highp float sharp_sub)
{
    highp float resolution = sourcesize.y * sharpness_y;
    highp vec2 off1 = vec2(0.0, 1.0 / resolution);
    highp vec2 off2 = vec2(0.0, 2.0 / resolution);
    highp vec3 color = texture(image, uv).xyz;
    color += (texture(image, uv + off1).xyz + texture(image, uv - off1).xyz);
    color += ((texture(image, uv + off2).xyz + texture(image, uv - off2).xyz) * sharp_sub);
    color /= vec3(3.0 + (sharp_sub * 2.0));
    return max(vec3(0.0), color);
}

highp vec3 blur_select_wrap(highp sampler2D texture_in, highp vec2 co, highp vec4 sourcesize, highp float sharpness, bool use_gauss, highp float sharp_sub)
{
    if (use_gauss)
    {
        highp vec2 param = co;
        highp vec2 param_1 = sourcesize.xy;
        highp float param_2 = sharpness;
        return blur9_y(texture_in, param, param_1, param_2);
    }
    else
    {
        highp vec2 param_3 = co;
        highp vec2 param_4 = sourcesize.xy;
        highp float param_5 = sharpness;
        highp float param_6 = sharp_sub;
        return blur9_y_box(texture_in, param_3, param_4, param_5, param_6);
    }
}

highp vec3 glow_blur_bias(highp vec3 naked_color, highp vec2 co, highp vec3 pixel_glowed, highp float bias)
{
    highp vec3 glow_light = pixel_glowed - naked_color;
    glow_light = clamp(glow_light * global.IN_GLOW_SPREAD, vec3(0.0), vec3(1.0));
    glow_light = pow(glow_light, vec3(global.IN_GLOW_SPREAD_SHARPNESS));
    highp vec3 proper_glow = glow_light + naked_color;
    return mix(proper_glow, pixel_glowed, vec3(max(0.0, bias)));
}

void main()
{
    if (is_skipped_frame())
    {
        return;
    }
    highp float DR_changed = 1.0;
    if (delta_render_enabled() == 1.0)
    {
        if (vDeltaRenderOk == 1.0)
        {
            highp vec2 param = vTexCoord;
            highp float param_1 = delta_render_get_check_area();
            DR_changed = delta_render_changed(colortools_and_ntsc_passFeedback, colortools_and_ntsc_pass, param, param_1);
        }
    }
    highp float warpedglow_y = 9.9999997473787516355514526367188e-06;
    if (global.DO_IN_GLOW == 1.0)
    {
        highp float param_2 = 1.0;
        highp float param_3 = global.CONTRAST;
        highp float param_4 = global.BRIGHTNESS;
        highp float max_inLum = max(1.0, global.DO_CCORRECTION * apply_contrast_brightness(param_2, param_3, param_4));
        highp vec3 gy = texture(Source, vec2(vTexCoord.x, vWarpedglow_vtexcoord_offsets_plus)).xyz - texture(Source, vec2(vTexCoord.x, vWarpedglow_vtexcoord_offsets_minus)).xyz;
        gy /= vec3(max_inLum);
        warpedglow_y = ((gy.x + gy.y) + gy.z) / 3.0;
        warpedglow_y = pow(abs(warpedglow_y), global.IN_GLOW_WARPSHARP_GAMMA) * sign(warpedglow_y);
        warpedglow_y *= vWarpedglow;
        warpedglow_y += (9.9999997473787516355514526367188e-06 * delta_render_enabled());
    }
    highp float warpedglow_or_DR = warpedglow_y;
    if (DR_changed == 0.0)
    {
        warpedglow_or_DR = DR_changed;
    }
    highp vec3 passthrough = vec3(0.0);
    highp float dist_from_edge = 1.0;
    highp float offset_multiplier = 1.0;
    if (global.DO_SHIFT_RGB == 1.0)
    {
        highp vec2 param_5 = vTexCoord;
        highp float param_6 = global.EDGE_DEFOCUS_AREA_INV;
        dist_from_edge = distance_from_edge_linear(param_5, param_6);
        offset_multiplier = mix(global.EDGE_DEFOCUS, 1.0, dist_from_edge);
        highp vec2 param_7 = vTexCoord;
        highp float param_8 = offset_multiplier;
        passthrough = decon_passthrough(Source, param_7, param_8);
    }
    else
    {
        passthrough = texture(Source, vTexCoord).xyz;
    }
    bool _773 = global.DO_IN_GLOW == 0.0;
    bool _779;
    if (_773)
    {
        _779 = vDo_wtfl == 0.0;
    }
    else
    {
        _779 = _773;
    }
    if (_779)
    {
        passthrough *= vGlow_Gain;
        highp vec3 param_9 = passthrough;
        highp vec3 _788 = clip_to_white_maybe(param_9);
        passthrough = _788;
        if (global.DO_RF_NOISE < (-0.5))
        {
            highp vec3 param_10 = passthrough;
            highp vec3 _798 = apply_noise_to(param_10);
            passthrough = _798;
        }
        FragColor = vec4(passthrough, warpedglow_or_DR);
        return;
    }
    highp float in_glow_h_adapted = vIn_glow_h_adapted;
    highp float sharp_sub_adapted = vSharp_sub;
    if (vDo_wtfl == 1.0)
    {
        highp vec2 param_11 = vTexCoord;
        highp vec4 param_12 = params.OriginalSize;
        highp float param_13 = 0.0;
        highp float waterfall = texture_NEAREST_lod(colortools_and_ntsc_pass, param_11, param_12, param_13).w;
        highp float param_14 = waterfall;
        highp float param_15 = 1.2000000476837158203125;
        waterfall = unpack_21(param_14, param_15).y;
        in_glow_h_adapted = mix(in_glow_h_adapted, vWtfl_sharpness_y, waterfall);
        sharp_sub_adapted = mix(sharp_sub_adapted, 1.0, waterfall);
    }
    if (vIn_glow_edge_defocus_strength > 0.0)
    {
        highp float new_in_glow_h_adapted = mix(vIn_glow_edge_sharpness, in_glow_h_adapted, dist_from_edge);
        in_glow_h_adapted = min(new_in_glow_h_adapted, in_glow_h_adapted);
        sharp_sub_adapted = mix(sharp_sub_adapted, 1.0, (1.0 - dist_from_edge) * vIn_glow_edge_defocus_strength);
    }
    in_glow_h_adapted /= ((global.upscale_passSize.y / 540.0) / 2.2000000476837158203125);
    if (all(equal(params.OutputSize.xy, params.OriginalSize.xy)))
    {
        in_glow_h_adapted *= 1.5;
    }
    highp vec3 pixel_glowed;
    if (glow_h_inside_interval == 1.0)
    {
        bool use_gauss = global.IN_GLOW_H >= 0.0;
        if (global.DO_SHIFT_RGB == 1.0)
        {
            highp vec2 param_16 = vTexCoord + (vR_offset * offset_multiplier);
            highp vec4 param_17 = global.upscale_passSize;
            highp float param_18 = in_glow_h_adapted;
            bool param_19 = use_gauss;
            highp float param_20 = sharp_sub_adapted;
            highp vec2 param_21 = vTexCoord + (vG_offset * offset_multiplier);
            highp vec4 param_22 = global.upscale_passSize;
            highp float param_23 = in_glow_h_adapted;
            bool param_24 = use_gauss;
            highp float param_25 = sharp_sub_adapted;
            highp vec2 param_26 = vTexCoord + (vB_offset * offset_multiplier);
            highp vec4 param_27 = global.upscale_passSize;
            highp float param_28 = in_glow_h_adapted;
            bool param_29 = use_gauss;
            highp float param_30 = sharp_sub_adapted;
            pixel_glowed = vec3(blur_select_wrap(Source, param_16, param_17, param_18, param_19, param_20).x, blur_select_wrap(Source, param_21, param_22, param_23, param_24, param_25).y, blur_select_wrap(Source, param_26, param_27, param_28, param_29, param_30).z);
        }
        else
        {
            highp vec2 param_31 = vTexCoord;
            highp vec4 param_32 = global.upscale_passSize;
            highp float param_33 = in_glow_h_adapted;
            bool param_34 = use_gauss;
            highp float param_35 = sharp_sub_adapted;
            pixel_glowed = blur_select_wrap(Source, param_31, param_32, param_33, param_34, param_35);
        }
    }
    else
    {
        pixel_glowed = passthrough;
    }
    if (vDoInGlowBias == 1.0)
    {
        highp float in_glow_bias_faded = mix(global.IN_GLOW_BIAS, 1.0, (1.0 - dist_from_edge) * (global.DO_SHIFT_RGB * global.EDGE_DEFOCUS_DO_BLUR));
        highp vec3 naked_pixel = vec3(0.0);
        if (global.DO_SHIFT_RGB == 1.0)
        {
            highp vec2 param_36 = vTexCoord;
            highp float param_37 = offset_multiplier;
            naked_pixel = decon_passthrough(shift_and_bleed_pass, param_36, param_37);
        }
        else
        {
            naked_pixel = texture(shift_and_bleed_pass, vTexCoord).xyz;
        }
        highp vec3 param_38 = naked_pixel;
        highp vec2 param_39 = vTexCoord;
        highp vec3 param_40 = pixel_glowed;
        highp float param_41 = in_glow_bias_faded;
        pixel_glowed = glow_blur_bias(param_38, param_39, param_40, param_41);
    }
    pixel_glowed *= vGlow_Gain;
    highp vec3 param_42 = pixel_glowed;
    highp vec3 _1025 = clip_to_white_maybe(param_42);
    pixel_glowed = _1025;
    FragColor = vec4(pixel_glowed, warpedglow_or_DR);
    if (global.DO_RF_NOISE < (-0.5))
    {
        highp vec3 param_43 = FragColor.xyz;
        highp vec3 _1040 = apply_noise_to(param_43);
        FragColor.x = _1040.x;
        FragColor.y = _1040.y;
        FragColor.z = _1040.z;
    }
}

