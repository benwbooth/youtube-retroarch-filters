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
uniform highp sampler2D halo_pre_gamma_passFeedback;
uniform highp sampler2D colortools_and_ntsc_passFeedback;

in highp vec2 vTexCoord;
in highp vec2 vFlickerCoords;
in highp vec4 vxt1;
flat in highp float vDo_flickering;
in highp vec2 vDynamicSeed_noise;
layout(location = 0) out highp vec4 FragColor;
in highp vec4 vpt1;
in highp vec4 vpt2;
in highp vec4 vhqt1;
in highp vec4 vhqt2;
in highp vec4 vhqt3;
in highp vec4 vhqt4;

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

highp vec4 texture_NEAREST(highp sampler2D tex, highp vec2 co_linear, highp vec4 tex_size)
{
    highp vec2 integerCoords = floor(co_linear * tex_size.xy);
    highp vec2 co_nearest = (integerCoords + vec2(0.5)) * tex_size.zw;
    return texture(tex, co_nearest);
}

highp vec4 textureLod_ovr(highp sampler2D tex, highp vec2 co, highp float lod)
{
    highp vec4 c = textureLod(tex, co, lod);
    return c;
}

highp vec4 FxaaTexOff(highp sampler2D tex, highp vec2 pos, ivec2 off, highp vec4 sourcesize, highp vec4 outputsize)
{
    highp float x = pos.x + (float(off.x) * sourcesize.z);
    highp float y = pos.y + (float(off.y) * sourcesize.w);
    highp vec2 fragmentShift = vec2(off) * outputsize.zw;
    highp vec2 shiftedUV = pos + fragmentShift;
    highp vec2 nearestUV = (floor(shiftedUV * sourcesize.xy) * sourcesize.zw) + (sourcesize.zw * 0.5);
    highp vec2 param = nearestUV;
    highp float param_1 = 0.0;
    return textureLod_ovr(tex, param, param_1);
}

highp float FxaaLuma(highp vec3 rgb)
{
    return rgb.y * 1.96321070194244384765625 + rgb.x;
}

highp vec2 coords_NEAREST(highp vec2 co, highp vec4 texsize)
{
    highp vec2 integerCoords = floor(co * texsize.xy);
    return (integerCoords + vec2(0.5)) * texsize.zw;
}

highp vec3 FxaaLerp3(highp vec3 a, highp vec3 b, highp float amountOfA)
{
    return (vec3(-amountOfA) * b) + ((a * vec3(amountOfA)) + b);
}

highp vec3 FxaaPixelShader(highp vec2 pos, highp sampler2D tex, highp vec4 sourcesize, highp vec4 outputsize)
{
    highp vec2 param = pos;
    ivec2 param_1 = ivec2(0, -1);
    highp vec4 param_2 = sourcesize;
    highp vec4 param_3 = outputsize;
    highp vec3 rgbN = FxaaTexOff(tex, param, param_1, param_2, param_3).xyz;
    highp vec2 param_4 = pos;
    ivec2 param_5 = ivec2(-1, 0);
    highp vec4 param_6 = sourcesize;
    highp vec4 param_7 = outputsize;
    highp vec3 rgbW = FxaaTexOff(tex, param_4, param_5, param_6, param_7).xyz;
    highp vec2 param_8 = pos;
    ivec2 param_9 = ivec2(0);
    highp vec4 param_10 = sourcesize;
    highp vec4 param_11 = outputsize;
    highp vec3 rgbM = FxaaTexOff(tex, param_8, param_9, param_10, param_11).xyz;
    highp vec2 param_12 = pos;
    ivec2 param_13 = ivec2(1, 0);
    highp vec4 param_14 = sourcesize;
    highp vec4 param_15 = outputsize;
    highp vec3 rgbE = FxaaTexOff(tex, param_12, param_13, param_14, param_15).xyz;
    highp vec2 param_16 = pos;
    ivec2 param_17 = ivec2(0, 1);
    highp vec4 param_18 = sourcesize;
    highp vec4 param_19 = outputsize;
    highp vec3 rgbS = FxaaTexOff(tex, param_16, param_17, param_18, param_19).xyz;
    highp vec3 param_20 = rgbN;
    highp float lumaN = FxaaLuma(param_20);
    highp vec3 param_21 = rgbW;
    highp float lumaW = FxaaLuma(param_21);
    highp vec3 param_22 = rgbM;
    highp float lumaM = FxaaLuma(param_22);
    highp vec3 param_23 = rgbE;
    highp float lumaE = FxaaLuma(param_23);
    highp vec3 param_24 = rgbS;
    highp float lumaS = FxaaLuma(param_24);
    highp float rangeMin = min(lumaM, min(min(lumaN, lumaW), min(lumaS, lumaE)));
    highp float rangeMax = max(lumaM, max(max(lumaN, lumaW), max(lumaS, lumaE)));
    highp float range = rangeMax - rangeMin;
    if (range < max(0.0416666679084300994873046875, rangeMax * 0.125))
    {
        return rgbM;
    }
    highp vec3 rgbL = (((rgbN + rgbW) + rgbM) + rgbE) + rgbS;
    highp float lumaL = (((lumaN + lumaW) + lumaE) + lumaS) * 0.25;
    highp float rangeL = abs(lumaL - lumaM);
    highp float blendL = 0.0;
    highp vec2 param_25 = pos;
    ivec2 param_26 = ivec2(-1);
    highp vec4 param_27 = sourcesize;
    highp vec4 param_28 = outputsize;
    highp vec3 rgbNW = FxaaTexOff(tex, param_25, param_26, param_27, param_28).xyz;
    highp vec2 param_29 = pos;
    ivec2 param_30 = ivec2(1, -1);
    highp vec4 param_31 = sourcesize;
    highp vec4 param_32 = outputsize;
    highp vec3 rgbNE = FxaaTexOff(tex, param_29, param_30, param_31, param_32).xyz;
    highp vec2 param_33 = pos;
    ivec2 param_34 = ivec2(-1, 1);
    highp vec4 param_35 = sourcesize;
    highp vec4 param_36 = outputsize;
    highp vec3 rgbSW = FxaaTexOff(tex, param_33, param_34, param_35, param_36).xyz;
    highp vec2 param_37 = pos;
    ivec2 param_38 = ivec2(1);
    highp vec4 param_39 = sourcesize;
    highp vec4 param_40 = outputsize;
    highp vec3 rgbSE = FxaaTexOff(tex, param_37, param_38, param_39, param_40).xyz;
    rgbL += (((rgbNW + rgbNE) + rgbSW) + rgbSE);
    rgbL *= vec3(0.111111111938953399658203125);
    highp vec3 param_41 = rgbNW;
    highp float lumaNW = FxaaLuma(param_41);
    highp vec3 param_42 = rgbNE;
    highp float lumaNE = FxaaLuma(param_42);
    highp vec3 param_43 = rgbSW;
    highp float lumaSW = FxaaLuma(param_43);
    highp vec3 param_44 = rgbSE;
    highp float lumaSE = FxaaLuma(param_44);
    highp float edgeVert = (abs(((0.25 * lumaNW) + ((-0.5) * lumaN)) + (0.25 * lumaNE)) + abs(((0.5 * lumaW) + ((-1.0) * lumaM)) + (0.5 * lumaE))) + abs(((0.25 * lumaSW) + ((-0.5) * lumaS)) + (0.25 * lumaSE));
    highp float edgeHorz = (abs(((0.25 * lumaNW) + ((-0.5) * lumaW)) + (0.25 * lumaSW)) + abs(((0.5 * lumaN) + ((-1.0) * lumaM)) + (0.5 * lumaS))) + abs(((0.25 * lumaNE) + ((-0.5) * lumaE)) + (0.25 * lumaSE));
    bool horzSpan = edgeHorz >= edgeVert;
    highp vec2 texel_size_scaled = sourcesize.zw * 0.5;
    highp float _2621;
    if (horzSpan)
    {
        _2621 = -texel_size_scaled.y;
    }
    else
    {
        _2621 = -texel_size_scaled.x;
    }
    highp float lengthSign = _2621;
    if (!horzSpan)
    {
        lumaN = lumaW;
        lumaS = lumaE;
    }
    highp float gradientN = abs(lumaN - lumaM);
    highp float gradientS = abs(lumaS - lumaM);
    lumaN = (lumaN + lumaM) * 0.5;
    lumaS = (lumaS + lumaM) * 0.5;
    if (gradientN < gradientS)
    {
        lumaN = lumaS;
        lumaN = lumaS;
        gradientN = gradientS;
        lengthSign *= (-1.0);
    }
    highp float _2670;
    if (horzSpan)
    {
        _2670 = 0.0;
    }
    else
    {
        _2670 = lengthSign * 0.5;
    }
    highp vec2 posN;
    posN.x = pos.x + _2670;
    highp float _2682;
    if (horzSpan)
    {
        _2682 = lengthSign * 0.5;
    }
    else
    {
        _2682 = 0.0;
    }
    posN.y = pos.y + _2682;
    gradientN *= 0.25;
    highp vec2 posP = posN;
    highp vec2 _2697;
    if (horzSpan)
    {
        _2697 = vec2(texel_size_scaled.x, 0.0);
    }
    else
    {
        _2697 = vec2(0.0, texel_size_scaled.y);
    }
    highp vec2 offNP = _2697;
    highp float lumaEndN = lumaN;
    highp float lumaEndP = lumaN;
    bool doneN = false;
    bool doneP = false;
    posN += (offNP * vec2(-1.0));
    posP += (offNP * vec2(1.0));
    highp vec2 posN_adjusted;
    highp vec2 posP_adjusted;
    for (int i = 0; i < 4; i++)
    {
        if (horzSpan)
        {
            highp vec2 param_45 = posN;
            highp vec4 param_46 = params.SourceSize;
            posN_adjusted.x = coords_NEAREST(param_45, param_46).x;
            posN_adjusted.y = posN.y;
            highp vec2 param_47 = posP;
            highp vec4 param_48 = params.SourceSize;
            posP_adjusted.x = coords_NEAREST(param_47, param_48).x;
            posP_adjusted.y = posP.y;
        }
        else
        {
            posN_adjusted.x = posN.x;
            highp vec2 param_49 = posN;
            highp vec4 param_50 = params.SourceSize;
            posN_adjusted.y = coords_NEAREST(param_49, param_50).y;
            posP_adjusted.x = posP.x;
            highp vec2 param_51 = posP;
            highp vec4 param_52 = params.SourceSize;
            posP_adjusted.y = coords_NEAREST(param_51, param_52).y;
        }
        if (!doneN)
        {
            highp vec2 param_53 = posN_adjusted;
            highp float param_54 = 0.0;
            highp vec3 param_55 = textureLod_ovr(tex, param_53, param_54).xyz;
            lumaEndN = FxaaLuma(param_55);
        }
        if (!doneP)
        {
            highp vec2 param_56 = posP_adjusted;
            highp float param_57 = 0.0;
            highp vec3 param_58 = textureLod_ovr(tex, param_56, param_57).xyz;
            lumaEndP = FxaaLuma(param_58);
        }
        bool _2814;
        if (!doneN)
        {
            _2814 = abs(lumaEndN - lumaN) >= gradientN;
        }
        else
        {
            _2814 = doneN;
        }
        doneN = _2814;
        bool _2825;
        if (!doneP)
        {
            _2825 = abs(lumaEndP - lumaN) >= gradientN;
        }
        else
        {
            _2825 = doneP;
        }
        doneP = _2825;
        if (doneN && doneP)
        {
            break;
        }
        if (!doneN)
        {
            posN -= offNP;
        }
        if (!doneP)
        {
            posP += offNP;
        }
    }
    highp float _2850;
    if (horzSpan)
    {
        _2850 = pos.x - posN.x;
    }
    else
    {
        _2850 = pos.y - posN.y;
    }
    highp float dstN = _2850;
    highp float _2867;
    if (horzSpan)
    {
        _2867 = posP.x - pos.x;
    }
    else
    {
        _2867 = posP.y - pos.y;
    }
    highp float dstP = _2867;
    bool directionN = dstN < dstP;
    lumaEndN = directionN ? lumaEndN : lumaEndP;
    if (((lumaM - lumaN) < 0.0) == ((lumaEndN - lumaN) < 0.0))
    {
        lengthSign = 0.0;
    }
    highp float spanLength = dstP + dstN;
    dstN = directionN ? dstN : dstP;
    highp float subPixelOffset = (0.5 + (dstN * ((-1.0) / spanLength))) * lengthSign;
    subPixelOffset *= 2.0;
    highp vec2 smpco;
    if (horzSpan)
    {
        smpco.x = pos.x + 0.0;
        highp vec2 param_59 = pos;
        highp vec4 param_60 = params.SourceSize;
        smpco.y = coords_NEAREST(param_59, param_60).y + subPixelOffset;
    }
    else
    {
        highp vec2 param_61 = pos;
        highp vec4 param_62 = params.SourceSize;
        smpco.x = coords_NEAREST(param_61, param_62).x + subPixelOffset;
        smpco.y = pos.y + 0.0;
    }
    highp vec2 param_63 = smpco;
    highp float param_64 = 0.0;
    highp vec3 rgbF = textureLod_ovr(tex, param_63, param_64).xyz;
    highp vec3 param_65 = rgbL;
    highp vec3 param_66 = rgbF;
    highp float param_67 = blendL;
    return FxaaLerp3(param_65, param_66, param_67);
}

highp vec4 texture_NEAREST_lod(highp sampler2D tex, highp vec2 co_linear, highp vec4 tex_size, highp float lod)
{
    highp vec2 integerCoords = floor(co_linear * tex_size.xy);
    highp vec2 co_nearest = (integerCoords + vec2(0.5)) * tex_size.zw;
    return textureLod(tex, co_nearest, 0.0);
}

highp vec4 texture_ovr_nearest_lod0(highp sampler2D tex, highp vec2 co)
{
    highp vec2 param = co;
    highp vec4 param_1 = params.SourceSize;
    highp float param_2 = 0.0;
    highp vec4 c = texture_NEAREST_lod(tex, param, param_1, param_2);
    return c;
}

highp float luma(highp vec3 color)
{
    return dot(color, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
}

highp float linearStep(highp float edge0, highp float edge1, highp float t)
{
    return clamp((t - edge0) / (edge1 - edge0), 0.0, 1.0);
}

highp float sharpSmooth(highp float t, highp float sharpness)
{
    highp float param = sharpness;
    highp float param_1 = 1.0 - sharpness;
    highp float param_2 = t;
    return linearStep(param, param_1, param_2);
}

highp vec3 fastBarycentric(highp vec2 p, highp float sharpness)
{
    highp float param = (1.0 - p.x) - p.y;
    highp float param_1 = sharpness;
    highp float l0 = sharpSmooth(param, param_1);
    highp float param_2 = p.x;
    highp float param_3 = sharpness;
    highp float l1 = sharpSmooth(param_2, param_3);
    return vec3(l0, l1, (1.0 - l0) - l1);
}

highp vec3 triangleInterpolate(highp vec3 t1, highp vec3 t2, highp vec3 t3, highp vec3 t4, highp vec2 c, highp float sharpness)
{
    bool altTriangle = (1.0 - c.x) < c.y;
    bvec3 _1819 = bvec3(altTriangle);
    highp vec3 cornerColor = vec3(_1819.x ? t3.x : t1.x, _1819.y ? t3.y : t1.y, _1819.z ? t3.z : t1.z);
    highp vec2 triangleCoords;
    if (altTriangle)
    {
        triangleCoords = vec2(1.0 - c.y, 1.0 - c.x);
    }
    else
    {
        triangleCoords = c;
    }
    highp vec2 param = triangleCoords;
    highp float param_1 = sharpness;
    highp vec3 weights = fastBarycentric(param, param_1);
    return ((cornerColor * weights.x) + (t2 * weights.y)) + (t4 * weights.z);
}

highp vec3 quadBilinear(highp vec3 a, highp vec3 b, highp vec3 c, highp vec3 d, highp vec2 p, highp float sharpness)
{
    highp float param = p.x;
    highp float param_1 = sharpness;
    highp float x = sharpSmooth(param, param_1);
    highp float param_2 = p.y;
    highp float param_3 = sharpness;
    highp float y = sharpSmooth(param_2, param_3);
    return mix(mix(a, b, vec3(x)), mix(c, d, vec3(x)), vec3(y));
}

highp vec3 aa_ddtxbrlv1(highp sampler2D tex, highp vec2 co, highp vec4 pt1)
{
    highp vec2 pos = fract(co * params.SourceSize.xy) - vec2(0.5);
    highp vec2 dir = sign(pos);
    highp float sharpness = 0.25;
    highp vec2 g1 = dir * pt1.xy;
    highp vec2 g2 = dir * pt1.zw;
    highp vec2 param = vTexCoord;
    highp vec3 A = texture_ovr_nearest_lod0(tex, param).xyz;
    highp vec2 param_1 = vTexCoord + g1;
    highp vec3 B = texture_ovr_nearest_lod0(tex, param_1).xyz;
    highp vec2 param_2 = vTexCoord + g2;
    highp vec3 C = texture_ovr_nearest_lod0(tex, param_2).xyz;
    highp vec2 param_3 = (vTexCoord + g1) + g2;
    highp vec3 D = texture_ovr_nearest_lod0(tex, param_3).xyz;
    highp vec2 param_4 = vTexCoord - g2;
    highp vec3 A1 = texture_ovr_nearest_lod0(tex, param_4).xyz;
    highp vec2 param_5 = (vTexCoord + g1) - g2;
    highp vec3 B1 = texture_ovr_nearest_lod0(tex, param_5).xyz;
    highp vec2 param_6 = vTexCoord - g1;
    highp vec3 A0 = texture_ovr_nearest_lod0(tex, param_6).xyz;
    highp vec2 param_7 = (vTexCoord - g1) + g2;
    highp vec3 C0 = texture_ovr_nearest_lod0(tex, param_7).xyz;
    highp vec2 param_8 = vTexCoord + (g1 * 2.0);
    highp vec3 B2 = texture_ovr_nearest_lod0(tex, param_8).xyz;
    highp vec2 param_9 = (vTexCoord + (g1 * 2.0)) + g2;
    highp vec3 D2 = texture_ovr_nearest_lod0(tex, param_9).xyz;
    highp vec2 param_10 = vTexCoord + (g2 * 2.0);
    highp vec3 C3 = texture_ovr_nearest_lod0(tex, param_10).xyz;
    highp vec2 param_11 = (vTexCoord + g1) + (g2 * 2.0);
    highp vec3 D3 = texture_ovr_nearest_lod0(tex, param_11).xyz;
    highp vec3 param_12 = A;
    highp float a = luma(param_12);
    highp vec3 param_13 = B;
    highp float b = luma(param_13);
    highp vec3 param_14 = C;
    highp float c = luma(param_14);
    highp vec3 param_15 = D;
    highp float d = luma(param_15);
    if (true)
    {
        highp float lmax = max(max(a, b), max(c, d));
        highp float lmin = min(min(a, b), min(c, d));
        highp float contrast = (lmax - lmin) / ((lmax + lmin) + 0.0500000007450580596923828125);
        if (true)
        {
            contrast = sqrt(contrast);
        }
        sharpness = mix(0.100000001490116119384765625, 0.25, contrast);
    }
    highp vec3 param_16 = A1;
    highp float a1 = luma(param_16);
    highp vec3 param_17 = B1;
    highp float b1 = luma(param_17);
    highp vec3 param_18 = A0;
    highp float a0 = luma(param_18);
    highp vec3 param_19 = C0;
    highp float c0 = luma(param_19);
    highp vec3 param_20 = B2;
    highp float b2 = luma(param_20);
    highp vec3 param_21 = D2;
    highp float d2 = luma(param_21);
    highp vec3 param_22 = C3;
    highp float c3 = luma(param_22);
    highp vec3 param_23 = D3;
    highp float d3 = luma(param_23);
    highp float p = abs(pos.x);
    highp float q = abs(pos.y);
    highp float wd1 = ((4.0 * abs(a - d)) + (1.0 * (((abs(b - a1) + abs(b - d2)) + abs(c - a0)) + abs(c - d3)))) + ((-1.0) * (abs(a1 - d2) + abs(a0 - d3)));
    highp float wd2 = ((4.0 * abs(b - c)) + (1.0 * (((abs(a - b1) + abs(a - c0)) + abs(d - b2)) + abs(d - c3)))) + ((-1.0) * (abs(b1 - c0) + abs(b2 - c3)));
    highp float irlv1 = ((abs(a - b) + abs(a - c)) + abs(d - c)) + abs(d - b);
    highp vec3 color;
    if ((((wd1 + 0.2599999904632568359375) * 2.599999904632568359375) < wd2) && (irlv1 > 0.0))
    {
        highp vec3 param_24 = B;
        highp vec3 param_25 = D;
        highp vec3 param_26 = C;
        highp vec3 param_27 = A;
        highp vec2 param_28 = vec2(q, 1.0 - p);
        highp float param_29 = sharpness;
        color = triangleInterpolate(param_24, param_25, param_26, param_27, param_28, param_29);
    }
    else
    {
        if ((wd1 > ((wd2 + 0.2599999904632568359375) * 2.599999904632568359375)) && (irlv1 > 0.0))
        {
            highp vec3 param_30 = A;
            highp vec3 param_31 = B;
            highp vec3 param_32 = D;
            highp vec3 param_33 = C;
            highp vec2 param_34 = vec2(p, q);
            highp float param_35 = sharpness;
            color = triangleInterpolate(param_30, param_31, param_32, param_33, param_34, param_35);
        }
        else
        {
            highp vec3 param_36 = A;
            highp vec3 param_37 = B;
            highp vec3 param_38 = C;
            highp vec3 param_39 = D;
            highp vec2 param_40 = vec2(p, q);
            highp float param_41 = sharpness;
            color = quadBilinear(param_36, param_37, param_38, param_39, param_40, param_41);
        }
    }
    return color;
}

highp float reduce(highp vec3 color)
{
    return dot(color, vec3(65536.0, 256.0, 1.0));
}

highp float color_diff(highp vec3 a, highp vec3 b)
{
    highp vec3 d = a - b;
    return dot(d, d);
}

bool IsBlendingNeeded(ivec4 blend)
{
    return any(notEqual(blend, ivec4(0)));
}

bool IsPixEqual(highp vec3 pixA, highp vec3 pixB)
{
    return color_diff(pixA, pixB) < 0.117647059261798858642578125;
}

void ScalePixel(ivec4 blend, highp vec3 k[9], highp float v0, highp float v4, highp float v5, highp float v7, highp float v8, inout highp vec3 dst[4])
{
    highp float dist_01_04 = color_diff(k[1], k[4]);
    highp float dist_03_08 = color_diff(k[3], k[8]);
    bool haveShallowLine = (((2.2000000476837158203125 * dist_01_04) <= dist_03_08) && (v0 != v4)) && (v5 != v4);
    bool haveSteepLine = (((2.2000000476837158203125 * dist_03_08) <= dist_01_04) && (v0 != v8)) && (v7 != v8);
    bool needBlend = blend.z != 0;
    bool _453 = blend.z >= 2;
    bool _513;
    if (!_453)
    {
        bool _459 = blend.y != 0;
        bool _466;
        if (_459)
        {
            _466 = !IsPixEqual(k[0], k[4]);
        }
        else
        {
            _466 = _459;
        }
        bool _479;
        if (!_466)
        {
            bool _471 = blend.w != 0;
            bool _478;
            if (_471)
            {
                _478 = !IsPixEqual(k[0], k[8]);
            }
            else
            {
                _478 = _471;
            }
            _479 = _478;
        }
        else
        {
            _479 = _466;
        }
        bool _511;
        if (!_479)
        {
            bool _485 = IsPixEqual(k[4], k[3]);
            bool _491;
            if (_485)
            {
                _491 = IsPixEqual(k[3], k[2]);
            }
            else
            {
                _491 = _485;
            }
            bool _497;
            if (_491)
            {
                _497 = IsPixEqual(k[2], k[1]);
            }
            else
            {
                _497 = _491;
            }
            bool _503;
            if (_497)
            {
                _503 = IsPixEqual(k[1], k[8]);
            }
            else
            {
                _503 = _497;
            }
            bool _510;
            if (_503)
            {
                _510 = !IsPixEqual(k[0], k[2]);
            }
            else
            {
                _510 = _503;
            }
            _511 = _510;
        }
        else
        {
            _511 = _479;
        }
        _513 = !_511;
    }
    else
    {
        _513 = _453;
    }
    bool doLineBlend = _513;
    highp vec3 _522;
    if (color_diff(k[0], k[1]) <= color_diff(k[0], k[3]))
    {
        _522 = k[1];
    }
    else
    {
        _522 = k[3];
    }
    highp vec3 blendPix = _522;
    dst[1] = mix(dst[1], blendPix, vec3(((needBlend && doLineBlend) && haveSteepLine) ? 0.25 : 0.0));
    highp float _546;
    if (needBlend)
    {
        highp float _550;
        if (doLineBlend)
        {
            highp float _554;
            if (haveShallowLine)
            {
                _554 = haveSteepLine ? 0.833333313465118408203125 : 0.75;
            }
            else
            {
                _554 = haveSteepLine ? 0.75 : 0.5;
            }
            _550 = _554;
        }
        else
        {
            _550 = 0.21460182964801788330078125;
        }
        _546 = _550;
    }
    else
    {
        _546 = 0.0;
    }
    dst[2] = mix(dst[2], blendPix, vec3(_546));
    dst[3] = mix(dst[3], blendPix, vec3(((needBlend && doLineBlend) && haveShallowLine) ? 0.25 : 0.0));
}

highp vec3 aa_2xbrz(highp sampler2D smp, highp vec2 co)
{
    highp vec2 sz = params.SourceSize.xy;
    highp vec2 isz = params.SourceSize.zw;
    highp float sx_l = (floor((co.x * sz.x) - 1.0) + 0.5) * isz.x;
    highp float sx_c = (floor(co.x * sz.x) + 0.5) * isz.x;
    highp float sx_r = (floor((co.x * sz.x) + 1.0) + 0.5) * isz.x;
    highp float sx_ll = (floor((co.x * sz.x) - 2.0) + 0.5) * isz.x;
    highp float sx_rr = (floor((co.x * sz.x) + 2.0) + 0.5) * isz.x;
    highp float sy_t2 = (floor((co.y * sz.y) - 2.0) + 0.5) * isz.y;
    highp float sy_t1 = (floor((co.y * sz.y) - 1.0) + 0.5) * isz.y;
    highp float sy_m = (floor(co.y * sz.y) + 0.5) * isz.y;
    highp float sy_b1 = (floor((co.y * sz.y) + 1.0) + 0.5) * isz.y;
    highp float sy_b2 = (floor((co.y * sz.y) + 2.0) + 0.5) * isz.y;
    highp vec3 src[25];
    src[21] = textureLod(smp, vec2(sx_l, sy_t2), 0.0).xyz;
    src[22] = textureLod(smp, vec2(sx_c, sy_t2), 0.0).xyz;
    src[23] = textureLod(smp, vec2(sx_r, sy_t2), 0.0).xyz;
    src[6] = textureLod(smp, vec2(sx_l, sy_t1), 0.0).xyz;
    src[7] = textureLod(smp, vec2(sx_c, sy_t1), 0.0).xyz;
    src[8] = textureLod(smp, vec2(sx_r, sy_t1), 0.0).xyz;
    src[5] = textureLod(smp, vec2(sx_l, sy_m), 0.0).xyz;
    src[0] = textureLod(smp, vec2(sx_c, sy_m), 0.0).xyz;
    src[1] = textureLod(smp, vec2(sx_r, sy_m), 0.0).xyz;
    src[4] = textureLod(smp, vec2(sx_l, sy_b1), 0.0).xyz;
    src[3] = textureLod(smp, vec2(sx_c, sy_b1), 0.0).xyz;
    src[2] = textureLod(smp, vec2(sx_r, sy_b1), 0.0).xyz;
    src[15] = textureLod(smp, vec2(sx_l, sy_b2), 0.0).xyz;
    src[14] = textureLod(smp, vec2(sx_c, sy_b2), 0.0).xyz;
    src[13] = textureLod(smp, vec2(sx_r, sy_b2), 0.0).xyz;
    src[19] = textureLod(smp, vec2(sx_ll, sy_t1), 0.0).xyz;
    src[18] = textureLod(smp, vec2(sx_ll, sy_m), 0.0).xyz;
    src[17] = textureLod(smp, vec2(sx_ll, sy_b1), 0.0).xyz;
    src[9] = textureLod(smp, vec2(sx_rr, sy_t1), 0.0).xyz;
    src[10] = textureLod(smp, vec2(sx_rr, sy_m), 0.0).xyz;
    src[11] = textureLod(smp, vec2(sx_rr, sy_b1), 0.0).xyz;
    highp float v[9];
    v[0] = reduce(src[0]);
    v[1] = reduce(src[1]);
    v[2] = reduce(src[2]);
    v[3] = reduce(src[3]);
    v[4] = reduce(src[4]);
    v[5] = reduce(src[5]);
    v[6] = reduce(src[6]);
    v[7] = reduce(src[7]);
    v[8] = reduce(src[8]);
    ivec4 blendResult = ivec4(0);
    bool _924 = v[0] == v[1];
    bool _932;
    if (_924)
    {
        _932 = v[3] == v[2];
    }
    else
    {
        _932 = _924;
    }
    bool _949;
    if (!_932)
    {
        bool _940 = v[0] == v[3];
        bool _948;
        if (_940)
        {
            _948 = v[1] == v[2];
        }
        else
        {
            _948 = _940;
        }
        _949 = _948;
    }
    else
    {
        _949 = _932;
    }
    if (_949 == false)
    {
        highp float dist_03_01 = (((color_diff(src[4], src[0]) + color_diff(src[0], src[8])) + color_diff(src[14], src[2])) + color_diff(src[2], src[10])) + (4.0 * color_diff(src[3], src[1]));
        highp float dist_00_02 = (((color_diff(src[5], src[3]) + color_diff(src[3], src[13])) + color_diff(src[7], src[1])) + color_diff(src[1], src[11])) + (4.0 * color_diff(src[0], src[2]));
        bool dominantGradient = (3.599999904632568359375 * dist_03_01) < dist_00_02;
        bool _1024 = dist_03_01 < dist_00_02;
        bool _1032;
        if (_1024)
        {
            _1032 = v[0] != v[1];
        }
        else
        {
            _1032 = _1024;
        }
        bool _1040;
        if (_1032)
        {
            _1040 = v[0] != v[3];
        }
        else
        {
            _1040 = _1032;
        }
        int _1042;
        if (_1040)
        {
            _1042 = dominantGradient ? 2 : 1;
        }
        else
        {
            _1042 = 0;
        }
        blendResult.z = _1042;
    }
    bool _1054 = v[5] == v[0];
    bool _1062;
    if (_1054)
    {
        _1062 = v[4] == v[3];
    }
    else
    {
        _1062 = _1054;
    }
    bool _1079;
    if (!_1062)
    {
        bool _1070 = v[5] == v[4];
        bool _1078;
        if (_1070)
        {
            _1078 = v[0] == v[3];
        }
        else
        {
            _1078 = _1070;
        }
        _1079 = _1078;
    }
    else
    {
        _1079 = _1062;
    }
    if (_1079 == false)
    {
        highp float dist_04_00 = (((color_diff(src[17], src[5]) + color_diff(src[5], src[7])) + color_diff(src[15], src[3])) + color_diff(src[3], src[1])) + (4.0 * color_diff(src[4], src[0]));
        highp float dist_05_03 = (((color_diff(src[18], src[4]) + color_diff(src[4], src[14])) + color_diff(src[6], src[0])) + color_diff(src[0], src[2])) + (4.0 * color_diff(src[5], src[3]));
        bool dominantGradient_1 = (3.599999904632568359375 * dist_05_03) < dist_04_00;
        bool _1152 = dist_04_00 > dist_05_03;
        bool _1160;
        if (_1152)
        {
            _1160 = v[0] != v[5];
        }
        else
        {
            _1160 = _1152;
        }
        bool _1168;
        if (_1160)
        {
            _1168 = v[0] != v[3];
        }
        else
        {
            _1168 = _1160;
        }
        int _1169;
        if (_1168)
        {
            _1169 = dominantGradient_1 ? 2 : 1;
        }
        else
        {
            _1169 = 0;
        }
        blendResult.w = _1169;
    }
    bool _1181 = v[7] == v[8];
    bool _1189;
    if (_1181)
    {
        _1189 = v[0] == v[1];
    }
    else
    {
        _1189 = _1181;
    }
    bool _1206;
    if (!_1189)
    {
        bool _1197 = v[7] == v[0];
        bool _1205;
        if (_1197)
        {
            _1205 = v[8] == v[1];
        }
        else
        {
            _1205 = _1197;
        }
        _1206 = _1205;
    }
    else
    {
        _1206 = _1189;
    }
    if (_1206 == false)
    {
        highp float dist_00_08 = (((color_diff(src[5], src[7]) + color_diff(src[7], src[23])) + color_diff(src[3], src[1])) + color_diff(src[1], src[9])) + (4.0 * color_diff(src[0], src[8]));
        highp float dist_07_01 = (((color_diff(src[6], src[0]) + color_diff(src[0], src[2])) + color_diff(src[22], src[8])) + color_diff(src[8], src[10])) + (4.0 * color_diff(src[7], src[1]));
        bool dominantGradient_2 = (3.599999904632568359375 * dist_07_01) < dist_00_08;
        bool _1279 = dist_00_08 > dist_07_01;
        bool _1287;
        if (_1279)
        {
            _1287 = v[0] != v[7];
        }
        else
        {
            _1287 = _1279;
        }
        bool _1295;
        if (_1287)
        {
            _1295 = v[0] != v[1];
        }
        else
        {
            _1295 = _1287;
        }
        int _1296;
        if (_1295)
        {
            _1296 = dominantGradient_2 ? 2 : 1;
        }
        else
        {
            _1296 = 0;
        }
        blendResult.y = _1296;
    }
    bool _1308 = v[6] == v[7];
    bool _1316;
    if (_1308)
    {
        _1316 = v[5] == v[0];
    }
    else
    {
        _1316 = _1308;
    }
    bool _1333;
    if (!_1316)
    {
        bool _1324 = v[6] == v[5];
        bool _1332;
        if (_1324)
        {
            _1332 = v[7] == v[0];
        }
        else
        {
            _1332 = _1324;
        }
        _1333 = _1332;
    }
    else
    {
        _1333 = _1316;
    }
    if (_1333 == false)
    {
        highp float dist_05_07 = (((color_diff(src[18], src[6]) + color_diff(src[6], src[22])) + color_diff(src[4], src[0])) + color_diff(src[0], src[8])) + (4.0 * color_diff(src[5], src[7]));
        highp float dist_06_00 = (((color_diff(src[19], src[5]) + color_diff(src[5], src[3])) + color_diff(src[21], src[7])) + color_diff(src[7], src[1])) + (4.0 * color_diff(src[6], src[0]));
        bool dominantGradient_3 = (3.599999904632568359375 * dist_05_07) < dist_06_00;
        bool _1406 = dist_05_07 < dist_06_00;
        bool _1414;
        if (_1406)
        {
            _1414 = v[0] != v[5];
        }
        else
        {
            _1414 = _1406;
        }
        bool _1422;
        if (_1414)
        {
            _1422 = v[0] != v[7];
        }
        else
        {
            _1422 = _1414;
        }
        int _1423;
        if (_1422)
        {
            _1423 = dominantGradient_3 ? 2 : 1;
        }
        else
        {
            _1423 = 0;
        }
        blendResult.x = _1423;
    }
    highp vec3 dst[4];
    dst[0] = src[0];
    dst[1] = src[0];
    dst[2] = src[0];
    dst[3] = src[0];
    if (IsBlendingNeeded(blendResult) == true)
    {
        highp vec3 k[9];
        k[0] = src[0];
        k[1] = src[1];
        k[2] = src[2];
        k[3] = src[3];
        k[4] = src[4];
        k[5] = src[5];
        k[6] = src[6];
        k[7] = src[7];
        k[8] = src[8];
        highp float param = v[0];
        highp float param_1 = v[4];
        highp float param_2 = v[5];
        highp float param_3 = v[7];
        highp float param_4 = v[8];
        highp vec3 param_5[4] = dst;
        ScalePixel(blendResult, k, param, param_1, param_2, param_3, param_4, param_5);
        dst = param_5;
        k[1] = src[7];
        k[2] = src[8];
        k[3] = src[1];
        k[4] = src[2];
        k[5] = src[3];
        k[6] = src[4];
        k[7] = src[5];
        k[8] = src[6];
        highp vec3 tempDst3 = dst[3];
        dst[3] = dst[2];
        dst[2] = dst[1];
        dst[1] = dst[0];
        dst[0] = tempDst3;
        highp float param_6 = v[0];
        highp float param_7 = v[2];
        highp float param_8 = v[3];
        highp float param_9 = v[5];
        highp float param_10 = v[6];
        highp vec3 param_11[4] = dst;
        ScalePixel(blendResult.wxyz, k, param_6, param_7, param_8, param_9, param_10, param_11);
        dst = param_11;
        k[1] = src[5];
        k[2] = src[6];
        k[3] = src[7];
        k[4] = src[8];
        k[5] = src[1];
        k[6] = src[2];
        k[7] = src[3];
        k[8] = src[4];
        tempDst3 = dst[3];
        dst[3] = dst[2];
        dst[2] = dst[1];
        dst[1] = dst[0];
        dst[0] = tempDst3;
        highp float param_12 = v[0];
        highp float param_13 = v[8];
        highp float param_14 = v[1];
        highp float param_15 = v[3];
        highp float param_16 = v[4];
        highp vec3 param_17[4] = dst;
        ScalePixel(blendResult.zwxy, k, param_12, param_13, param_14, param_15, param_16, param_17);
        dst = param_17;
        k[1] = src[3];
        k[2] = src[4];
        k[3] = src[5];
        k[4] = src[6];
        k[5] = src[7];
        k[6] = src[8];
        k[7] = src[1];
        k[8] = src[2];
        tempDst3 = dst[3];
        dst[3] = dst[2];
        dst[2] = dst[1];
        dst[1] = dst[0];
        dst[0] = tempDst3;
        highp float param_18 = v[0];
        highp float param_19 = v[6];
        highp float param_20 = v[7];
        highp float param_21 = v[1];
        highp float param_22 = v[2];
        highp vec3 param_23[4] = dst;
        ScalePixel(blendResult.yzwx, k, param_18, param_19, param_20, param_21, param_22, param_23);
        dst = param_23;
        tempDst3 = dst[3];
        dst[3] = dst[2];
        dst[2] = dst[1];
        dst[1] = dst[0];
        dst[0] = tempDst3;
    }
    highp vec2 f = step(vec2(0.5), fract(co * params.SourceSize.xy));
    highp vec3 res = mix(mix(dst[0], dst[1], vec3(f.x)), mix(dst[3], dst[2], vec3(f.x)), vec3(f.y));
    return res;
}

bool bdelta_render_enabled()
{
    return false;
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

highp vec3 pixel_flickering(highp vec3 pixel_cur)
{
    highp vec3 flickline = texture(colortools_and_ntsc_pass, vFlickerCoords).xyz;
    highp float lumdiff = abs(dot(flickline, vec3(1.0)) - dot(pixel_cur, vec3(1.0)));
    if (low_fps(halo_pre_gamma_passFeedback))
    {
        lumdiff = 0.0;
    }
    lumdiff = min(lumdiff * global.PIXELGRID_INTR_FLICK_POWR, 1.0);
    return mix(pixel_cur, flickline, vec3(lumdiff));
}

highp float random_fast(highp vec2 seed)
{
    highp float noise_out = fract(sin(dot(seed, vec2(12.98980045318603515625, 78.233001708984375))) * 43758.546875);
    return noise_out;
}

highp float scale_to_range(highp float x, highp float dmin, highp float dmax)
{
    return ((dmax - dmin) * x) + dmin;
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

void main()
{
    if (is_skipped_frame())
    {
        return;
    }
    highp vec2 param = vTexCoord;
    highp vec4 param_1 = params.SourceSize;
    highp vec3 _2978 = texture_NEAREST(colortools_and_ntsc_pass, param, param_1).xyz;
    highp vec4 pixel_out;
    pixel_out.x = _2978.x;
    pixel_out.y = _2978.y;
    pixel_out.z = _2978.z;
    pixel_out.w = texture(colortools_and_ntsc_pass, vTexCoord).w;
    pixel_out.w = 0.0;
    if (global.DO_WTFL > 0.5)
    {
        pixel_out.w = texture(colortools_and_ntsc_pass, vTexCoord).w;
    }
    highp float border = 0.0;
    if (global.DO_FXAA > 0.0)
    {
        highp vec3 pix = texture(colortools_and_ntsc_pass, vTexCoord).xyz;
        border = dot(fwidth(pix), vec3(1.0));
        border = clamp(border, 0.0, 3.0);
    }
    if (border >= 0.0500000007450580596923828125)
    {
        if (global.DO_FXAA == 1.0)
        {
            highp vec2 param_2 = vTexCoord;
            highp vec4 param_3 = params.SourceSize;
            highp vec4 param_4 = params.OutputSize;
            highp vec3 _3037 = FxaaPixelShader(param_2, colortools_and_ntsc_pass, param_3, param_4);
            pixel_out.x = _3037.x;
            pixel_out.y = _3037.y;
            pixel_out.z = _3037.z;
        }
        else
        {
            if (global.DO_FXAA == 2.0)
            {
                highp vec2 param_5 = vTexCoord;
                highp vec4 param_6 = vxt1;
                highp vec3 _3056 = aa_ddtxbrlv1(colortools_and_ntsc_pass, param_5, param_6);
                pixel_out.x = _3056.x;
                pixel_out.y = _3056.y;
                pixel_out.z = _3056.z;
            }
            else
            {
                if (global.DO_FXAA == 3.0)
                {
                    highp vec2 param_7 = vTexCoord;
                    highp vec3 _3071 = aa_2xbrz(colortools_and_ntsc_pass, param_7);
                    pixel_out.x = _3071.x;
                    pixel_out.y = _3071.y;
                    pixel_out.z = _3071.z;
                }
            }
        }
    }
    if (!bdelta_render_enabled())
    {
        if (vDo_flickering == 1.0)
        {
            highp vec3 param_8 = pixel_out.xyz;
            highp vec3 _3091 = pixel_flickering(param_8);
            pixel_out.x = _3091.x;
            pixel_out.y = _3091.y;
            pixel_out.z = _3091.z;
        }
        if (global.DO_RF_NOISE > 0.00999999977648258209228515625)
        {
            highp vec2 param_9 = vDynamicSeed_noise;
            highp float rfnoise = get_rf_noise(param_9);
            highp vec4 _3111 = pixel_out;
            highp vec3 _3114 = _3111.xyz + vec3(rfnoise);
            pixel_out.x = _3114.x;
            pixel_out.y = _3114.y;
            pixel_out.z = _3114.z;
            highp vec4 _3121 = pixel_out;
            highp vec3 _3124 = max(_3121.xyz, vec3(0.0));
            pixel_out.x = _3124.x;
            pixel_out.y = _3124.y;
            pixel_out.z = _3124.z;
        }
    }
    FragColor = pixel_out;
}

