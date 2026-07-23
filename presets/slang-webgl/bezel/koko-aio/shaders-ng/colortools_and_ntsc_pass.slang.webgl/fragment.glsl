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
uniform highp sampler2D avglum_passFeedback;
uniform highp sampler2D colortools_and_ntsc_passFeedback;
uniform highp sampler2D halo_pre_gamma_passFeedback;

flat in highp float vNTSC_weights[21];
in highp vec2 vTexCoord;
in highp float vShake_sin_arg;
layout(location = 0) out highp vec4 FragColor;
in highp vec3 vDebug;
flat in highp vec3 vTemperature_rgb;
in highp vec2 vTexCoord_unshifted;
flat in highp float vPixelgrid_intr_gamma_adj;
flat in highp float vNTSC_FILTER_FC;

bool need_NO_integer_scale()
{
    return (global.DO_GAME_GEOM_OVERRIDE * global.GAME_GEOM_INT_SCALE) == 0.0;
}

bool is_first_outside_rect(highp vec2 point, highp vec4 rect)
{
    highp vec2 bounded = clamp(point, rect.xy, rect.zw);
    return any(notEqual(point, bounded));
}

highp vec3 rgb2yiq(highp vec3 rgb)
{
    return mat3(vec3(0.29890000820159912109375, 0.595899999141693115234375, 0.21150000393390655517578125), vec3(0.58700001239776611328125, -0.2743999958038330078125, -0.52289998531341552734375), vec3(0.114000000059604644775390625, -0.3215999901294708251953125, 0.311399996280670166015625)) * rgb;
}

highp vec4 texture_NEAREST(highp sampler2D tex, highp vec2 co_linear, highp vec4 tex_size)
{
    highp vec2 integerCoords = floor(co_linear * tex_size.xy);
    highp vec2 co_nearest = (integerCoords + vec2(0.5)) * tex_size.zw;
    return texture(tex, co_nearest);
}

highp vec3 yiq2rgb(highp vec3 yiq)
{
    return mat3(vec3(1.0), vec3(0.95599997043609619140625, -0.272000014781951904296875, -1.10599994659423828125), vec3(0.620999991893768310546875, -0.64740002155303955078125, 1.70459997653961181640625)) * yiq;
}

highp vec4 ntscdec(highp vec2 uv, highp vec3 RGB_ori)
{
    highp vec3 param = RGB_ori;
    highp vec3 YIQ_ori = rgb2yiq(param);
    highp vec2 YIQ_processed = vec2(0.0);
    int N = int(global.NTSC_FILTER_WIDTH);
    for (int n = 0; n < N; n++)
    {
        highp vec2 pos = uv + vec2((float(n) - (global.NTSC_FILTER_WIDTH / 2.0)) * params.SourceSize.z, 0.0);
        highp vec2 param_1 = pos;
        highp vec4 param_2 = params.SourceSize;
        highp vec3 param_3 = texture_NEAREST(Source, param_1, param_2).xyz;
        highp vec3 smp_mul_weight = vec3(rgb2yiq(param_3).x) * vNTSC_weights[n];
        highp float shift = 0.0;
        highp float carrier = (((pos.x - shift) * params.SourceSize.x) * global.NTSC_FILTER_SCF) - ((pos.y * params.SourceSize.y) * global.NTSC_PHASE_SHIFT);
        highp float phase = carrier * 2.094395160675048828125;
        highp float phase_shift_for_blur = phase + 1.0471975803375244140625;
        phase += (((pos.y * (-3.1415927410125732421875)) * 10.0) * global.NTSC_PHASE_SHIFT);
        YIQ_processed += (vec2(cos(phase), sin(phase)) * smp_mul_weight.yz);
    }
    highp vec3 param_4 = vec3(YIQ_ori.x, YIQ_ori.yz + (YIQ_processed * global.NTSC_MIX));
    highp vec3 YIQ_result_to_RGB = yiq2rgb(param_4);
    YIQ_processed = abs(YIQ_processed);
    highp float artifacts_mask = (YIQ_processed.x + YIQ_processed.y) * 2.0;
    return vec4(YIQ_result_to_RGB, artifacts_mask);
}

highp float smoothstep_fast(highp float edge0, highp float edge1, highp float x)
{
    return clamp((x - edge0) / (edge1 - edge0), 0.0, 1.0);
}

bool first_in_range_strict(highp float a, highp float lo, highp float hi)
{
    highp float bounded = clamp(a, lo + 9.9999997473787516355514526367188e-06, hi - 9.9999997473787516355514526367188e-06);
    return a == bounded;
}

highp vec3 pixel_dedither(highp sampler2D tex, highp vec2 coords, highp vec4 sourcesize, highp float tmin, highp float tmax, highp float strength1, highp float strength2)
{
    highp float accum_div1 = 0.0;
    highp float accum_div2 = 0.0;
    highp vec3 p0 = texture(tex, coords).xyz;
    highp vec3 avg_x = vec3(0.0);
    highp vec3 pxb = p0;
    highp vec3 pxa = texture(tex, coords + vec2(-sourcesize.z, 0.0)).xyz;
    highp vec3 pxc = texture(tex, coords + vec2(sourcesize.z, 0.0)).xyz;
    highp vec3 pxd = texture(tex, coords + vec2((-sourcesize.z) * 2.0, 0.0)).xyz;
    highp vec3 pxe = texture(tex, coords + vec2(sourcesize.z * 2.0, 0.0)).xyz;
    highp float dx1 = dot(abs(pxb - pxa), vec3(1.0));
    highp float param = dx1;
    highp float param_1 = tmin;
    highp float param_2 = tmax;
    bool _1194 = first_in_range_strict(param, param_1, param_2) && all(equal(pxa, pxc));
    bool _1206;
    if (_1194)
    {
        _1206 = all(equal(pxb, pxd)) || all(equal(pxb, pxe));
    }
    else
    {
        _1206 = _1194;
    }
    if (_1206)
    {
        avg_x = (pxa + pxb) / vec3(2.0);
        accum_div1 += 1.0;
    }
    highp vec3 avg_y = vec3(0.0);
    highp vec3 pyb = p0;
    highp vec3 pya = texture(tex, coords + vec2(0.0, -sourcesize.w)).xyz;
    highp vec3 pyc = texture(tex, coords + vec2(0.0, sourcesize.w)).xyz;
    highp vec3 pyd = texture(tex, coords + vec2(0.0, (-sourcesize.w) * 2.0)).xyz;
    highp vec3 pye = texture(tex, coords + vec2(0.0, sourcesize.w * 2.0)).xyz;
    highp float dy1 = dot(abs(pya - pyb), vec3(1.0));
    highp float param_3 = dy1;
    highp float param_4 = tmin;
    highp float param_5 = tmax;
    bool _1276 = first_in_range_strict(param_3, param_4, param_5) && all(equal(pya, pyc));
    bool _1288;
    if (_1276)
    {
        _1288 = all(equal(pyb, pyd)) || all(equal(pyb, pye));
    }
    else
    {
        _1288 = _1276;
    }
    if (_1288)
    {
        avg_y = (pya + pyb) / vec3(2.0);
        accum_div1 += 1.0;
    }
    highp vec3 avg_xy = vec3(0.0);
    highp vec3 avg_yx = vec3(0.0);
    if (global.DEDITHER_STRENGTH2 > 0.0)
    {
        highp vec3 pxyb = p0;
        highp vec3 pxya = texture(tex, coords + vec2(-sourcesize.z, -sourcesize.w)).xyz;
        highp vec3 pxyc = texture(tex, coords + vec2(sourcesize.z, sourcesize.w)).xyz;
        highp vec3 pxyd = texture(tex, coords + vec2(sourcesize.z * 2.0, sourcesize.w * 2.0)).xyz;
        highp vec3 pxye = texture(tex, coords + vec2((-sourcesize.z) * 2.0, (-sourcesize.w) * 2.0)).xyz;
        highp float dxy1 = dot(abs(pxyb - pxya), vec3(1.0));
        highp float param_6 = dxy1;
        highp float param_7 = tmin;
        highp float param_8 = tmax;
        bool _1377 = first_in_range_strict(param_6, param_7, param_8) && all(equal(pxya, pxyc));
        bool _1389;
        if (_1377)
        {
            _1389 = all(equal(pxyb, pxyd)) || all(equal(pxyb, pxye));
        }
        else
        {
            _1389 = _1377;
        }
        if (_1389)
        {
            avg_xy = pxya * vec3(0.5) + (pxyb * vec3(0.5));
            accum_div2 += 1.0;
        }
        highp vec3 pxyb2 = p0;
        highp vec3 pxya2 = texture(tex, coords + vec2(sourcesize.z, -sourcesize.w)).xyz;
        highp vec3 pxyc2 = texture(tex, coords + vec2(-sourcesize.z, sourcesize.w)).xyz;
        highp vec3 pxyd2 = texture(tex, coords + vec2((-sourcesize.z) * 2.0, sourcesize.w * 2.0)).xyz;
        highp vec3 pxye2 = texture(tex, coords + vec2(sourcesize.z * 2.0, (-sourcesize.w) * 2.0)).xyz;
        highp float dxy12 = dot(abs(pxyb2 - pxya2), vec3(1.0));
        highp float param_9 = dxy12;
        highp float param_10 = tmin;
        highp float param_11 = tmax;
        bool _1470 = first_in_range_strict(param_9, param_10, param_11) && all(equal(pxya2, pxyc2));
        bool _1482;
        if (_1470)
        {
            _1482 = all(equal(pxyb2, pxyd2)) || all(equal(pxyb2, pxye));
        }
        else
        {
            _1482 = _1470;
        }
        if (_1482)
        {
            avg_yx = pxya2 * vec3(0.5) + (pxyb2 * vec3(0.5));
            accum_div2 += 1.0;
        }
    }
    highp vec3 pixel_out = p0;
    if (accum_div1 > 0.0)
    {
        pixel_out = mix(pixel_out, avg_x * (vec3(1.0) / vec3(accum_div1)) + (avg_y / vec3(accum_div1)), vec3(strength1));
    }
    if (accum_div2 > 0.0)
    {
        pixel_out = mix(pixel_out, avg_xy * (vec3(1.0) / vec3(accum_div2)) + (avg_yx / vec3(accum_div2)), vec3(strength2));
    }
    return pixel_out;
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

highp vec3 scale_to_range_vec3(highp vec3 x, highp float dmin, highp float dmax)
{
    return (x * (dmax - dmin)) + vec3(dmin);
}

highp vec3 apply_contrast_brightness(highp vec3 c, highp float contrast, highp float brightness)
{
    highp vec3 param = c;
    highp float param_1 = -contrast;
    highp float param_2 = 1.0 + contrast;
    return scale_to_range_vec3(param, param_1, param_2) + vec3(brightness);
}

highp vec3 rgb2hsv(highp vec3 c)
{
    highp vec4 K = vec4(0.0, -0.3333333432674407958984375, 0.666666686534881591796875, -1.0);
    highp vec4 p = mix(vec4(c.zy, K.wz), vec4(c.yz, K.xy), vec4(step(c.z, c.y)));
    highp vec4 q = mix(vec4(p.xyw, c.x), vec4(c.x, p.yzx), vec4(step(p.x, c.x)));
    highp float d = q.x - min(q.w, q.y);
    return vec3(abs(q.z + ((q.w - q.y) / ((6.0 * d) + 1.0000000133514319600180897396058e-10))), d / (q.x + 1.0000000133514319600180897396058e-10), q.x);
}

highp float scale_to_range(highp float x, highp float dmin, highp float dmax)
{
    return ((dmax - dmin) * x) + dmin;
}

highp vec3 hsv2rgb(highp vec3 c)
{
    highp vec4 K = vec4(1.0, 0.666666686534881591796875, 0.3333333432674407958984375, 3.0);
    highp vec3 p = abs((fract(c.xxx + K.xyz) * 6.0) - K.www);
    return mix(K.xxx, clamp(p - K.xxx, vec3(0.0), vec3(1.0)), vec3(c.y)) * c.z;
}

highp float saturation_get(highp vec3 rgb)
{
    highp float Cmax = max(max(rgb.x, rgb.y), rgb.z);
    highp float Cmin = min(min(rgb.x, rgb.y), rgb.z);
    return (Cmax - Cmin) / (Cmax + 9.9999997473787516355514526367188e-06);
}

highp vec3 saturation_set_gain(highp vec3 c, highp float s)
{
    highp float gray = dot(c, vec3(0.2125000059604644775390625, 0.7153999805450439453125, 0.07209999859333038330078125));
    return mix(vec3(gray), c, vec3(s));
}

highp vec3 vibrance_set(highp vec3 c, highp float v)
{
    highp vec3 param = c;
    highp float start_saturation = saturation_get(param);
    highp float saturation_compressed = pow(start_saturation, v + 9.9999997473787516355514526367188e-06);
    highp float saturation_gain = 2.0 - saturation_compressed;
    highp vec3 param_1 = c;
    highp float param_2 = saturation_gain;
    return saturation_set_gain(param_1, param_2);
}

highp vec3 color_tools(inout highp vec3 pixel_out, highp vec3 Temperature_rgb)
{
    highp vec3 param = pixel_out;
    highp float param_1 = global.LUMINANCE;
    pixel_out = pixel_push_luminance(param, param_1);
    if ((abs(global.CONTRAST) + abs(global.BRIGHTNESS)) > 0.0)
    {
        highp vec3 param_2 = pixel_out;
        highp float param_3 = global.CONTRAST;
        highp float param_4 = global.BRIGHTNESS;
        pixel_out = apply_contrast_brightness(param_2, param_3, param_4);
    }
    if (global.TEMPERATURE != 6500.0)
    {
        pixel_out *= Temperature_rgb;
    }
    if (global.COLOR_MONO_COLORIZE > 0.00999999977648258209228515625)
    {
        highp vec3 pixel_grayscale = vec3(dot(pixel_out, vec3(0.2125000059604644775390625, 0.7153999805450439453125, 0.07209999859333038330078125)));
        highp vec3 param_5 = pixel_grayscale;
        highp vec3 pixel_in_hsv = rgb2hsv(param_5);
        highp float lum = pixel_in_hsv.z * pixel_in_hsv.z;
        highp vec2 bias;
        if (global.COLOR_MONO_HUE_BIAS > 0.0)
        {
            bias = vec2(abs(global.COLOR_MONO_HUE_BIAS), 0.0);
        }
        else
        {
            bias = vec2(0.0, abs(global.COLOR_MONO_HUE_BIAS));
        }
        highp float param_6 = lum;
        highp float param_7 = 0.0 - bias.x;
        highp float param_8 = 1.0 + bias.y;
        lum = scale_to_range(param_6, param_7, param_8);
        pixel_in_hsv.y = 1.0;
        highp vec3 param_9 = vec3(global.COLOR_MONO_HUE1, 1.0, pixel_in_hsv.z);
        highp vec3 pixel_rgb_hue1 = hsv2rgb(param_9);
        highp vec3 param_10 = vec3(global.COLOR_MONO_HUE2, 1.0, pixel_in_hsv.z);
        highp vec3 pixel_rgb_hue2 = hsv2rgb(param_10);
        highp vec3 pixel_rgb_hue12 = mix(pixel_rgb_hue2, pixel_rgb_hue1, vec3(lum));
        pixel_out = mix(pixel_out, pixel_rgb_hue12, vec3(global.COLOR_MONO_COLORIZE));
    }
    if (global.VIBRANCE > 0.0)
    {
        highp vec3 param_11 = pixel_out;
        highp float param_12 = global.VIBRANCE;
        pixel_out = vibrance_set(param_11, param_12);
    }
    if (global.SATURATION != 1.0)
    {
        highp vec3 intensity = vec3(dot(pixel_out, vec3(0.2125000059604644775390625, 0.7153999805450439453125, 0.07209999859333038330078125)));
        pixel_out = mix(intensity, pixel_out, vec3(global.SATURATION));
    }
    return pixel_out;
}

highp vec3 adaptive_black(highp vec3 c, highp float lum_in, highp float range, bool dark_crush)
{
    highp vec3 param = c;
    highp float param_1 = (-lum_in) * range;
    highp float param_2 = 1.0;
    return scale_to_range_vec3(param, param_1, param_2);
}

highp vec3 mix_step(highp vec3 a, highp vec3 b, highp float m)
{
    return mix(a, b, vec3(m));
}

bool is_interlaced()
{
    bool _307 = global.MIN_LINES_INTERLACED != 0.0;
    bool _316;
    if (_307)
    {
        _316 = params.OriginalSize.y > global.MIN_LINES_INTERLACED;
    }
    else
    {
        _316 = _307;
    }
    return _316;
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

bool line_is_even(highp float co_y, highp float size_y)
{
    highp float line = floor(co_y * size_y);
    return (int(line) & 1) == 0;
}

bool frame_is_even()
{
    return (int(params.FrameCount) & 1) == 0;
}

highp vec3 persistence(highp vec3 feedback, highp vec3 pixel_now, highp vec3 start_decay, highp vec3 late_persistence, highp float motion_blur_cancel, highp float fps)
{
    highp vec3 diff = feedback - pixel_now;
    highp vec3 speed_fast = diff * start_decay;
    highp vec3 speed_slow = diff / (late_persistence + vec3(9.9999997473787516355514526367188e-06));
    highp vec3 fade_speed = mix(speed_slow, speed_fast, diff);
    fade_speed += (pixel_now * motion_blur_cancel);
    highp float min_speed = 0.0500000007450580596923828125;
    fade_speed = clamp(fade_speed, vec3(min_speed), vec3(1.0));
    fade_speed *= (60.0 / fps);
    highp vec3 pixel_persistent = mix(feedback, pixel_now, fade_speed);
    highp vec3 light_fading_out = vec3(greaterThan(feedback, pixel_now));
    return mix(pixel_now, pixel_persistent, light_fading_out);
}

highp float rgb_to_gray(highp vec3 rgb)
{
    return dot(rgb, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
}

highp float pack_21(inout highp vec2 color)
{
    color = clamp(color, vec2(0.0), vec2(0.9375));
    color = floor(color * 32.0) / vec2(32.0);
    return (color.y * 1024.0) + (color.x * 32768.0);
}

highp float get_waterfall()
{
    highp vec2 d = params.OriginalSize.zw;
    highp vec3 me_center = texture(Source, vTexCoord).xyz;
    highp vec3 param = me_center;
    highp float lc = rgb_to_gray(param);
    highp float xblur = 0.0;
    if (global.WTFL_SHARPNESS_X < 3.0)
    {
        highp vec3 me_est = texture(Source, vTexCoord + vec2(d.x, 0.0)).xyz;
        highp vec3 me_west = texture(Source, vTexCoord + vec2(-d.x, 0.0)).xyz;
        highp vec3 param_1 = me_west;
        highp float lw = rgb_to_gray(param_1);
        highp vec3 param_2 = me_est;
        highp float le = rgb_to_gray(param_2);
        bool _970 = (lc < lw) && (lc < le);
        bool _981;
        if (!_970)
        {
            _981 = (lc > lw) && (lc > le);
        }
        else
        {
            _981 = _970;
        }
        bool m = _981;
        if (m)
        {
            xblur = 1.0;
            xblur -= abs(lw - le);
            xblur = max(xblur, 0.0);
        }
    }
    highp float yblur = 0.0;
    if (global.WTFL_SHARPNESS_Y < 3.0)
    {
        highp vec3 me_nord = texture(Source, vTexCoord + vec2(0.0, d.y)).xyz;
        highp vec3 me_nord2 = texture(Source, vTexCoord + vec2(0.0, 2.0 * d.y)).xyz;
        highp vec3 me_sud = texture(Source, vTexCoord + vec2(0.0, -d.y)).xyz;
        highp vec3 me_sud2 = texture(Source, vTexCoord + vec2(0.0, 2.0 * (-d.y))).xyz;
        highp vec3 param_3 = me_nord;
        highp float ln = rgb_to_gray(param_3);
        highp vec3 param_4 = me_sud;
        highp float ls = rgb_to_gray(param_4);
        highp vec3 param_5 = me_nord2;
        highp float ln2 = rgb_to_gray(param_5);
        highp vec3 param_6 = me_sud2;
        highp float ls2 = rgb_to_gray(param_6);
        bool _1063 = (lc < ls) && (lc < ln);
        bool _1073;
        if (_1063)
        {
            _1073 = (ls > ls2) || (ln > ln2);
        }
        else
        {
            _1073 = _1063;
        }
        bool _1094;
        if (!_1073)
        {
            bool _1083 = (lc > ls) && (lc > ln);
            bool _1093;
            if (_1083)
            {
                _1093 = (ls < ls2) || (ln < ln2);
            }
            else
            {
                _1093 = _1083;
            }
            _1094 = _1093;
        }
        else
        {
            _1094 = _1073;
        }
        bool n = _1094;
        if (n)
        {
            yblur = 1.0;
            yblur -= abs(ls - ln);
            yblur -= abs(lc - ln2);
            yblur -= abs(lc - ls2);
            yblur = max(yblur, 0.0);
        }
    }
    highp vec2 param_7 = vec2(xblur, yblur);
    highp float _1122 = pack_21(param_7);
    return _1122;
}

void main()
{
    highp vec2 co = vTexCoord;
    bool _1586 = global.AUTOCROP_MAX > 0.0;
    bool _1590;
    if (_1586)
    {
        _1590 = need_NO_integer_scale();
    }
    else
    {
        _1590 = _1586;
    }
    if (_1590)
    {
        co = clamp(co, params.OriginalSize.zw * global.AUTOCROP_MIN, vec2(1.0) - (params.OriginalSize.zw * global.AUTOCROP_MIN));
    }
    if (global.RESSWITCH_SYNC_SPEED < 1.0)
    {
        highp float fadeout = texture(avglum_passFeedback, vec2(0.89999997615814208984375)).w;
        highp float shake = sin(vShake_sin_arg);
        co.y += (shake * fadeout);
    }
    highp vec3 pixel = texture(Source, co).xyz;
    highp vec2 param = co;
    highp vec4 param_1 = vec4(-0.001000000047497451305389404296875, -0.001000000047497451305389404296875, 1.00100004673004150390625, 1.00100004673004150390625);
    if (is_first_outside_rect(param, param_1))
    {
        pixel = vec3(0.0);
    }
    highp vec3 pixel_out = pixel;
    if (global.DO_NTSC_ARTIFACTS > 0.5)
    {
        highp vec2 param_2 = co * 1.00010001659393310546875;
        highp vec3 param_3 = pixel;
        highp vec4 ntsc_decoded = ntscdec(param_2, param_3);
        ntsc_decoded = clamp(ntsc_decoded, vec4(0.0), vec4(1.0));
        highp float param_4 = global.NTSC_ARTF_TRSH;
        highp float param_5 = 1.0;
        highp float param_6 = ntsc_decoded.w;
        highp float artifact_mask = smoothstep_fast(param_4, param_5, param_6);
        ntsc_decoded = mix(ntsc_decoded, vec4(pixel, 0.0), vec4((1.0 - artifact_mask) * global.NTSC_ARTF_ZAP));
        artifact_mask = min(artifact_mask, ntsc_decoded.w);
        artifact_mask *= 2.0;
        artifact_mask = clamp(artifact_mask * 1.0, 0.0, 1.0);
        if (global.NTSC_SHOW_ARTF_MASK == 1.0)
        {
            FragColor = vec4(artifact_mask);
            return;
        }
        else
        {
            pixel_out = ntsc_decoded.xyz;
        }
    }
    else
    {
        if (global.DO_DEDITHER > 0.5)
        {
            highp float tmin = 0.0;
            highp vec2 param_7 = co;
            highp vec4 param_8 = params.SourceSize;
            highp float param_9 = tmin;
            highp float param_10 = global.DEDITHER_TRESHMAX;
            highp float param_11 = global.DEDITHER_STRENGTH;
            highp float param_12 = global.DEDITHER_STRENGTH2;
            pixel_out = pixel_dedither(Source, param_7, param_8, param_9, param_10, param_11, param_12);
        }
    }
    pixel_out = mix(pixel_out, vDebug, vec3(min(global.DO_TEST, 1.0)));
    if (global.DO_CCORRECTION == 1.0)
    {
        highp vec3 param_13 = pixel_out;
        highp vec3 param_14 = vTemperature_rgb;
        highp vec3 _1763 = color_tools(param_13, param_14);
        pixel_out = _1763;
        if (global.ADAPTIVE_BLACK != 0.0)
        {
            highp float avglum = texture(avglum_passFeedback, vec2(0.5)).w;
            highp vec3 param_15 = pixel_out;
            highp float param_16 = avglum;
            highp float param_17 = abs(global.ADAPTIVE_BLACK);
            bool param_18 = global.ADAPTIVE_BLACK > 0.0;
            pixel_out = adaptive_black(param_15, param_16, param_17, param_18);
        }
    }
    if ((global.DO_DOT_MATRIX + global.DOT_M_MBLUR_STR) > 1.0)
    {
        highp vec3 feedback = texture(colortools_and_ntsc_passFeedback, vTexCoord_unshifted).xyz;
        highp vec3 param_19 = pixel_out - feedback;
        highp vec3 param_20 = feedback - pixel_out;
        highp float param_21 = global.DOT_M_MBLUR_MODE - 1.0;
        highp vec3 adaption = mix_step(param_19, param_20, param_21);
        highp vec3 m_blur_adapted = vec3(global.DOT_M_MBLUR_STR) * step(vec3(0.00390625), abs(adaption));
        if (global.DOT_M_MBLUR_MODE > 0.0)
        {
            m_blur_adapted *= clamp(adaption, vec3(0.0), vec3(1.0));
            m_blur_adapted = pow(m_blur_adapted, vec3(0.25));
        }
        highp vec3 diff = abs(pixel_out - feedback);
        m_blur_adapted *= step(vec3(0.0078125), m_blur_adapted);
        pixel_out = mix(pixel_out, feedback, m_blur_adapted);
    }
    if (is_interlaced())
    {
        if (!low_fps(halo_pre_gamma_passFeedback))
        {
            highp float param_22 = vTexCoord.y;
            highp float param_23 = params.OriginalSize.y;
            bool even_line = line_is_even(param_22, param_23);
            highp vec3 past = texture(colortools_and_ntsc_passFeedback, vTexCoord).xyz;
            highp vec3 mymix = mix(pixel_out, past, vec3(global.PIXELGRID_INTR_PAST_FIELD));
            if (frame_is_even())
            {
                if (!even_line)
                {
                    pixel_out = mymix;
                }
            }
            else
            {
                if (even_line)
                {
                    pixel_out = mymix;
                }
            }
        }
    }
    pixel_out = max(pixel_out, vec3(0.0));
    pixel_out = pow(pixel_out, vec3(vPixelgrid_intr_gamma_adj));
    if (global.DO_PPERSISTENCE == 1.0)
    {
        if (all(equal(params.OutputSize.xy, global.colortools_and_ntsc_passFeedbackSize.xy)))
        {
            highp vec3 feedback_1 = texture(colortools_and_ntsc_passFeedback, vTexCoord_unshifted).xyz;
            highp float motion_blur_cancel = 2.5;
            highp vec3 early_decay = vec3(global.PPERSISTENCE_START) / vec3(global.PPERSISTENCE_MUL_R, global.PPERSISTENCE_MUL_G, 1.0);
            highp vec3 late_persistance = vec3(global.PPERSISTENCE_END) * vec3(global.PPERSISTENCE_MUL_R, global.PPERSISTENCE_MUL_G, 1.0);
            highp float fps = get_fps(halo_pre_gamma_passFeedback);
            highp vec3 param_24 = feedback_1;
            highp vec3 param_25 = pixel_out;
            highp vec3 param_26 = early_decay;
            highp vec3 param_27 = late_persistance;
            highp float param_28 = motion_blur_cancel;
            highp float param_29 = fps;
            pixel_out = persistence(param_24, param_25, param_26, param_27, param_28, param_29);
        }
    }
    highp float waterfall = 0.0;
    if (global.DO_WTFL == 1.0)
    {
        waterfall = get_waterfall();
    }
    FragColor = vec4(pixel_out, waterfall);
}

