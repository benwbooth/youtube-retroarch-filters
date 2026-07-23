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

uniform highp sampler2D upscale_pass;

flat in highp float vDotCrawlShift;
in highp vec4 vDotCrawlCoords_and_period;
flat in highp vec3 vCVBS_blur_weights;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

bool fps_halver_is_skipped_frame()
{
    return false;
}

highp float CVBS_get_bleed_size()
{
    return min(20.0, global.CVBS_BLEED_SAMPLES);
}

highp vec3 pixel_bleed(highp vec3 pixel_in, highp vec2 co, highp sampler2D in_texture, highp float sourcesize_z)
{
    if (sourcesize_z > 1.0)
    {
        return pixel_in;
    }
    highp mat3 colorspace_out;
    highp mat3 colorspace_rgb;
    if (global.CVBS_BLEED_PAL > 0.5)
    {
        colorspace_out = mat3(vec3(0.2989999949932098388671875, -0.14712999761104583740234375, 0.6150000095367431640625), vec3(0.58700001239776611328125, -0.2888599932193756103515625, -0.51498997211456298828125), vec3(0.114000000059604644775390625, 0.43599998950958251953125, -0.100010000169277191162109375));
        colorspace_rgb = mat3(vec3(1.0), vec3(0.0, -0.3946500122547149658203125, 2.0321099758148193359375), vec3(1.13982999324798583984375, -0.5806000232696533203125, 0.0));
    }
    else
    {
        colorspace_out = mat3(vec3(0.29890000820159912109375, 0.595899999141693115234375, 0.21150000393390655517578125), vec3(0.58700001239776611328125, -0.2743999958038330078125, -0.52289998531341552734375), vec3(0.114000000059604644775390625, -0.3215999901294708251953125, 0.311399996280670166015625));
        colorspace_rgb = mat3(vec3(1.0), vec3(0.95599997043609619140625, -0.272000014781951904296875, -1.10599994659423828125), vec3(0.620999991893768310546875, -0.64740002155303955078125, 1.70459997653961181640625));
    }
    highp vec3 pixel_YIQ = colorspace_out * pixel_in;
    highp float size = CVBS_get_bleed_size();
    highp vec3 sum_color = pixel_YIQ * vCVBS_blur_weights;
    highp vec3 total_weight = vCVBS_blur_weights;
    for (highp float i = 1.0; i <= size; i += 1.0)
    {
        highp float offset = sourcesize_z * (i + ((i * i) * global.CVBS_BLEED_COARSE));
        highp vec3 smp_RGB = (texture(in_texture, vTexCoord + vec2(offset, 0.0)).xyz + texture(in_texture, vTexCoord - vec2(offset, 0.0)).xyz) * 0.5;
        highp vec3 smp_YIQ = colorspace_out * smp_RGB;
        highp vec3 current_weight = max((vCVBS_blur_weights - vec3(i)) * 2.0, vec3(0.0));
        sum_color += (smp_YIQ * current_weight);
        total_weight += current_weight;
    }
    pixel_YIQ = sum_color / total_weight;
    highp vec3 pixel_RGB = colorspace_rgb * pixel_YIQ;
    return pixel_RGB;
}

highp vec3 rgb2yiq(highp vec3 rgb)
{
    return mat3(vec3(0.29890000820159912109375, 0.595899999141693115234375, 0.21150000393390655517578125), vec3(0.58700001239776611328125, -0.2743999958038330078125, -0.52289998531341552734375), vec3(0.114000000059604644775390625, -0.3215999901294708251953125, 0.311399996280670166015625)) * rgb;
}

highp float distance_approx(highp vec2 a, highp vec2 b, highp float p)
{
    highp float d = dot(a - b, a - b);
    return pow(d, p);
}

highp float dotc_carrier(highp vec2 co, highp vec2 OriginalSize)
{
    highp float sin_crawl = sin(((co.x * OriginalSize.x) * 3.1415927410125732421875) - vDotCrawlShift) * sin((co.y * OriginalSize.y) * 3.1415927410125732421875);
    sin_crawl = step(0.0, sin_crawl);
    sin_crawl *= global.DOT_C;
    return sin_crawl;
}

highp vec3 yiq2rgb(highp vec3 yiq)
{
    return mat3(vec3(1.0), vec3(0.95599997043609619140625, -0.272000014781951904296875, -1.10599994659423828125), vec3(0.620999991893768310546875, -0.64740002155303955078125, 1.70459997653961181640625)) * yiq;
}

highp vec3 dotc(highp sampler2D in_texture, inout highp vec3 pixel_in, highp vec2 co, highp vec4 tex_size)
{
    highp vec3 param = texture(in_texture, co).xyz;
    highp vec3 cm = rgb2yiq(param);
    highp vec3 param_1 = texture(in_texture, co + vec2(tex_size.z * 1.0, 0.0)).xyz;
    highp vec3 cr = rgb2yiq(param_1);
    highp vec3 param_2 = texture(in_texture, co - vec2(tex_size.z * 1.0, 0.0)).xyz;
    highp vec3 cl = rgb2yiq(param_2);
    highp vec2 param_3 = cm.yz;
    highp vec2 param_4 = cr.yz;
    highp float param_5 = 0.75;
    highp vec2 param_6 = cm.yz;
    highp vec2 param_7 = cl.yz;
    highp float param_8 = 0.75;
    highp float d = max(distance_approx(param_3, param_4, param_5), distance_approx(param_6, param_7, param_8));
    d = pow(d, 0.5);
    highp vec2 param_9 = vDotCrawlCoords_and_period.xy;
    highp vec2 param_10 = vDotCrawlCoords_and_period.zw;
    highp float crosstalk = d * dotc_carrier(param_9, param_10);
    highp vec3 param_11 = pixel_in;
    pixel_in = rgb2yiq(param_11);
    pixel_in.x -= ((abs(pixel_in.y) + abs(pixel_in.z)) * crosstalk);
    highp vec3 param_12 = pixel_in;
    return yiq2rgb(param_12);
}

highp vec3 shadow(highp vec2 coords, highp sampler2D in_texture, highp vec3 source_pixel)
{
    highp vec2 off = (-vec2(global.DOT_M_SHADOW_OFF, abs(global.DOT_M_SHADOW_OFF))) / vec2(640.0, 567.0);
    highp vec3 pixel_shadow = texture(in_texture, coords + off).xyz;
    return source_pixel - (max(source_pixel - pixel_shadow, vec3(0.0)) * global.DOT_M_SHADOW_STR);
}

void main()
{
    if (fps_halver_is_skipped_frame())
    {
        return;
    }
    highp vec4 pixel_out = texture(upscale_pass, vTexCoord);
    if (global.DO_CVBS_BLEED > 0.5)
    {
        highp vec3 param = pixel_out.xyz;
        highp vec2 param_1 = vTexCoord;
        highp float param_2 = params.OriginalSize.z * 0.5;
        highp vec3 _428 = pixel_bleed(param, param_1, upscale_pass, param_2);
        pixel_out.x = _428.x;
        pixel_out.y = _428.y;
        pixel_out.z = _428.z;
    }
    if (global.DOT_C > 0.0)
    {
        highp vec3 param_3 = pixel_out.xyz;
        highp vec2 param_4 = vTexCoord;
        highp vec4 param_5 = params.OriginalSize;
        highp vec3 _449 = dotc(upscale_pass, param_3, param_4, param_5);
        pixel_out.x = _449.x;
        pixel_out.y = _449.y;
        pixel_out.z = _449.z;
    }
    if (global.DO_DOT_MATRIX == 1.0)
    {
        highp vec2 param_6 = vTexCoord;
        highp vec3 param_7 = pixel_out.xyz;
        highp vec3 _467 = shadow(param_6, upscale_pass, param_7);
        pixel_out.x = _467.x;
        pixel_out.y = _467.y;
        pixel_out.z = _467.z;
    }
    highp vec4 _474 = pixel_out;
    highp vec3 _476 = max(vec3(0.0), _474.xyz);
    pixel_out.x = _476.x;
    pixel_out.y = _476.y;
    pixel_out.z = _476.z;
    highp vec4 _483 = pixel_out;
    highp vec3 _489 = pow(_483.xyz, vec3(global.IN_GLOW_GAMMA));
    pixel_out.x = _489.x;
    pixel_out.y = _489.y;
    pixel_out.z = _489.z;
    FragColor = pixel_out;
}

