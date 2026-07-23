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
uniform highp sampler2D Source;
uniform highp sampler2D avglum_pass;

flat in highp vec2 vFuzzy_main_pass_stage_1;
in highp vec2 vTexCoord;
flat in highp vec2 blur_radius_adpt;
layout(location = 0) out highp vec4 FragColor;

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

highp vec3 apply_fuzzy_main_pass_stage_2(highp vec3 pixel_in, highp vec2 stage1)
{
    return pow(pixel_in, vec3(stage1.y)) * stage1.x;
}

highp float rgb_to_gray(highp vec3 rgb)
{
    return dot(rgb, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
}

highp float get_avg_lum_from_mip(highp sampler2D tex, highp vec2 co, highp float lod)
{
    highp vec3 mip = textureLod(colortools_and_ntsc_pass, co, lod).xyz;
    highp vec3 param = mip;
    highp vec2 param_1 = vFuzzy_main_pass_stage_1;
    mip = apply_fuzzy_main_pass_stage_2(param, param_1);
    highp vec3 param_2 = mip;
    return rgb_to_gray(param_2) + 9.9999997473787516355514526367188e-06;
}

highp vec3 soft_limiter01_chroma_safe(highp vec3 in_color, highp float m, highp float knee)
{
    highp vec3 param = in_color;
    highp float c_max = max3(param) + 9.9999997473787516355514526367188e-06;
    highp float c_max01 = clamp(c_max, 0.0, 1.0);
    highp float limited = m * ((2.0 * c_max01) - (c_max01 * c_max01));
    limited = mix(c_max * m, limited, knee);
    limited = clamp(limited, 0.0, 1.0);
    highp float scale_factor = limited / c_max;
    return in_color * scale_factor;
}

bool bdelta_render_enabled()
{
    return false;
}

highp vec3 get_halation(highp sampler2D mip_texture, highp vec4 mip_textureSize, highp vec2 co)
{
    highp float halation_lod = 6.0;
    highp vec2 mipsize = (mip_textureSize.zw * pow(2.0, halation_lod)) * 1.0;
    highp vec3 h0 = textureLod(mip_texture, co, halation_lod).xyz;
    highp vec3 h1 = textureLod(mip_texture, co + vec2(0.0, mipsize.y), halation_lod).xyz;
    highp vec3 h2 = textureLod(mip_texture, co + vec2(0.0, -mipsize.y), halation_lod).xyz;
    highp vec3 h3 = textureLod(mip_texture, co + vec2(mipsize.x, 0.0), halation_lod).xyz;
    highp vec3 h4 = textureLod(mip_texture, co + vec2(-mipsize.x, 0.0), halation_lod).xyz;
    highp vec3 halation = (((h1 + h2) + h3) + h4) / vec3(4.0);
    halation = pow(halation, vec3(4.0));
    highp vec3 param = halation;
    highp float param_1 = 1.5;
    halation = pixel_push_luminance(param, param_1);
    highp vec3 param_2 = textureLod(colortools_and_ntsc_pass, vTexCoord, 7.0).xyz;
    highp float lum = max3(param_2);
    highp float halation_mix_adapted = global.BLOOM_HALATION_MIX * mix(1.0, 0.125, pow(lum, 0.5));
    halation *= halation_mix_adapted;
    return halation;
}

void main()
{
    highp vec2 param = vTexCoord;
    highp vec4 param_1 = params.SourceSize;
    highp vec2 param_2 = blur_radius_adpt;
    highp float param_3 = params.BLOOM_QUALITY;
    highp float param_4 = 0.5890486240386962890625;
    highp float param_5 = 0.0;
    highp vec3 bloomed = bloom(Source, param, param_1, param_2, param_3, param_4, param_5);
    bloomed = pow(bloomed, vec3(global.BLOOM_GAMMA_OUT));
    highp vec3 param_6 = bloomed;
    highp float param_7 = global.BLOOM_POWER;
    bloomed = pixel_push_luminance(param_6, param_7);
    bloomed *= global.BLOOM_POWER;
    highp vec2 param_8 = vTexCoord;
    highp float param_9 = 6.0;
    highp float zone_luminance = get_avg_lum_from_mip(colortools_and_ntsc_pass, param_8, param_9);
    highp float smoothed_avglum = zone_luminance * global.BLOOM_EYE_ADPT_SRT;
    highp float bloom_mix_adapted = max(0.0, global.BLOOM_MIX - smoothed_avglum);
    highp float pow_exp = 0.3300000131130218505859375 - (smoothed_avglum * 0.3300000131130218505859375);
    pow_exp = max(0.0, pow_exp);
    bloom_mix_adapted = global.BLOOM_MIX * (1.0 - pow(smoothed_avglum, pow_exp));
    highp vec3 param_10 = bloomed;
    highp float param_11 = bloom_mix_adapted;
    highp float param_12 = global.BLOOM_SOFT_LIMITER;
    bloomed = soft_limiter01_chroma_safe(param_10, param_11, param_12);
    highp vec3 halation = vec3(0.0);
    if (!bdelta_render_enabled())
    {
        highp vec4 param_13 = global.colortools_and_ntsc_passSize;
        highp vec2 param_14 = vTexCoord;
        halation = get_halation(colortools_and_ntsc_pass, param_13, param_14);
    }
    bloomed = max(bloomed, halation);
    FragColor.x = bloomed.x;
    FragColor.y = bloomed.y;
    FragColor.z = bloomed.z;
}

