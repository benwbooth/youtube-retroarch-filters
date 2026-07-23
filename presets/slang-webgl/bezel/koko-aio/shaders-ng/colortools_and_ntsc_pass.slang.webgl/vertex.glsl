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
out vec2 vTexCoord_unshifted;
flat out float vNTSC_FILTER_FC;
flat out float vNTSC_weights[21];
flat out vec3 vTemperature_rgb;
flat out float vPixelgrid_intr_gamma_adj;
out float vShake_sin_arg;
out vec3 vDebug;

bool is_rotated_new()
{
    bool _68 = float(params.Rotation) == 1.0;
    bool _77;
    if (!_68)
    {
        _77 = float(params.Rotation) == 3.0;
    }
    else
    {
        _77 = _68;
    }
    return _77;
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

vec2 round_step(vec2 x, vec2 p)
{
    return round(x * p) / p;
}

vec2 content_geom_override_shift(inout vec2 co, float aspect, float in_aspect, float vshift, float hshift, float out_zoom)
{
    vec2 param = vec2(hshift, vshift) * 0.100000001490116119384765625;
    vec2 param_1 = params.OriginalSize.xy;
    vec2 shift = round_step(param, param_1);
    co -= shift;
    return co;
}

float hann(float n, float N)
{
    return 0.5 * (1.0 - cos((6.283185482025146484375 * n) / (N - 1.0)));
}

float sinc(inout float x)
{
    x += 9.9999997473787516355514526367188e-06;
    return sin(3.1415927410125732421875 * x) / (3.1415927410125732421875 * x);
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

bool is_interlaced()
{
    bool _92 = global.MIN_LINES_INTERLACED != 0.0;
    bool _103;
    if (_92)
    {
        _103 = params.OriginalSize.y > global.MIN_LINES_INTERLACED;
    }
    else
    {
        _103 = _92;
    }
    return _103;
}

bool pixelgrid_h_needed()
{
    bool _120 = global.DO_PIXELGRID > 0.0;
    bool _127;
    if (_120)
    {
        _127 = global.DO_PIXELGRID_H > 0.0;
    }
    else
    {
        _127 = _120;
    }
    bool _138;
    if (_127)
    {
        bool _132 = global.PIXELGRID_INTR_DISABLE_Y == 1.0;
        bool _136;
        if (_132)
        {
            _136 = is_interlaced();
        }
        else
        {
            _136 = _132;
        }
        _138 = !_136;
    }
    else
    {
        _138 = _127;
    }
    return _138;
}

bool scanlines_will_alternate(bool is_interlaced_1)
{
    bool _114;
    if (is_interlaced_1)
    {
        _114 = global.PIXELGRID_INTR_DISABLE_Y != 2.0;
    }
    else
    {
        _114 = is_interlaced_1;
    }
    return _114;
}

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    vTexCoord_unshifted = TexCoord;
    if (global.DO_GAME_GEOM_OVERRIDE > 0.5)
    {
        vec2 shift = vec2(global.GAME_GEOM_HSHIFT, global.GAME_GEOM_VSHIFT);
        vec2 param = vTexCoord;
        float param_1 = global.GAME_GEOM_ASPECT;
        float param_2 = get_in_aspect();
        float param_3 = shift.y;
        float param_4 = shift.x;
        float param_5 = global.GAME_GEOM_ZOOM;
        vec2 _429 = content_geom_override_shift(param, param_1, param_2, param_3, param_4, param_5);
        vTexCoord = _429;
    }
    if (global.DO_NTSC_ARTIFACTS > 0.0)
    {
        vNTSC_FILTER_FC = global.NTSC_FILTER_FC * 0.100000001490116119384765625;
        float sum = 0.0;
        float N = global.NTSC_FILTER_WIDTH;
        int i = 0;
        for (float n = 0.0; n < N; n += 1.0)
        {
            int i_1 = int(n);
            float param_6 = n;
            float param_7 = N;
            float param_8 = vNTSC_FILTER_FC * (n - (global.NTSC_FILTER_WIDTH / 2.0));
            float _479 = sinc(param_8);
            vNTSC_weights[i_1] = hann(param_6, param_7) * _479;
            sum += vNTSC_weights[i_1];
        }
        for (int n_1 = 0; float(n_1) < N; n_1++)
        {
            vNTSC_weights[n_1] /= sum;
        }
    }
    vTemperature_rgb = vec3(1.0);
    if (global.TEMPERATURE != 6500.0)
    {
        float param_9 = global.TEMPERATURE;
        vec3 _520 = kelvin2rgb(param_9);
        vTemperature_rgb = _520;
    }
    vPixelgrid_intr_gamma_adj = 1.0;
    bool _522 = pixelgrid_h_needed();
    bool _528;
    if (_522)
    {
        bool param_10 = is_interlaced();
        _528 = scanlines_will_alternate(param_10);
    }
    else
    {
        _528 = _522;
    }
    if (_528)
    {
        vPixelgrid_intr_gamma_adj = global.PIXELGRID_INTR_GAMMA_ADJ;
    }
    float wobbly_freq = mod(float(params.FrameCount), 314.159271240234375);
    vShake_sin_arg = (vTexCoord.y * 1.0) + wobbly_freq;
    if (float(params.FrameCount) == 0.0)
    {
        vShake_sin_arg = 3.1415927410125732421875;
    }
    vDebug = vec3(0.0);
    if (global.DO_TEST == 1.0)
    {
        vDebug = vec3(0.0);
    }
    else
    {
        if (global.DO_TEST == 2.0)
        {
            vDebug = vec3(0.5);
        }
        else
        {
            if (global.DO_TEST == 3.0)
            {
                vDebug = vec3(1.0);
            }
            else
            {
                if (global.DO_TEST == 4.0)
                {
                    vDebug = vec3(vTexCoord.x);
                }
                else
                {
                    if (global.DO_TEST == 5.0)
                    {
                        float cycle = mod(float(params.FrameCount / 50u), 4.0);
                        if (cycle <= 0.0)
                        {
                            vDebug = vec3(vTexCoord.x);
                        }
                        else
                        {
                            if (cycle <= 1.0)
                            {
                                vDebug = vec3(vTexCoord.x, 0.0, 0.0);
                            }
                            else
                            {
                                if (cycle <= 2.0)
                                {
                                    vDebug = vec3(0.0, vTexCoord.x, 0.0);
                                }
                                else
                                {
                                    if (cycle <= 3.0)
                                    {
                                        vDebug = vec3(0.0, 0.0, vTexCoord.x);
                                    }
                                }
                            }
                        }
                    }
                    else
                    {
                        if (global.DO_TEST == 6.0)
                        {
                            float cycle_1 = mod(float(params.FrameCount / 50u), 4.0);
                            if (cycle_1 <= 0.0)
                            {
                                vDebug = vec3(vTexCoord.y);
                            }
                            else
                            {
                                if (cycle_1 <= 1.0)
                                {
                                    vDebug = vec3(vTexCoord.y, 0.0, 0.0);
                                }
                                else
                                {
                                    if (cycle_1 <= 2.0)
                                    {
                                        vDebug = vec3(0.0, vTexCoord.y, 0.0);
                                    }
                                    else
                                    {
                                        if (cycle_1 <= 3.0)
                                        {
                                            vDebug = vec3(0.0, 0.0, vTexCoord.y);
                                        }
                                    }
                                }
                            }
                        }
                        else
                        {
                            if (global.DO_TEST == 7.0)
                            {
                                float cycle_2 = mod(float(params.FrameCount / 50u), 6.0);
                                if (cycle_2 <= 0.0)
                                {
                                    vDebug = vec3(vTexCoord.x, vTexCoord.y, 0.0);
                                }
                                else
                                {
                                    if (cycle_2 <= 1.0)
                                    {
                                        vDebug = vec3(vTexCoord.x, 0.0, vTexCoord.y);
                                    }
                                    else
                                    {
                                        if (cycle_2 <= 2.0)
                                        {
                                            vDebug = vec3(vTexCoord.y, vTexCoord.x, 0.0);
                                        }
                                        else
                                        {
                                            if (cycle_2 <= 3.0)
                                            {
                                                vDebug = vec3(vTexCoord.y, 0.0, vTexCoord.x);
                                            }
                                            else
                                            {
                                                if (cycle_2 <= 4.0)
                                                {
                                                    vDebug = vec3(0.0, vTexCoord.x, vTexCoord.y);
                                                }
                                                else
                                                {
                                                    if (cycle_2 <= 5.0)
                                                    {
                                                        vDebug = vec3(0.0, vTexCoord.y, vTexCoord.x);
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            else
                            {
                                if (global.DO_TEST == 8.0)
                                {
                                    if (mod(float(params.FrameCount), 100.0) < 50.0)
                                    {
                                        vDebug = vec3(0.0);
                                    }
                                    else
                                    {
                                        vDebug = vec3(1.0);
                                    }
                                }
                                else
                                {
                                    if (global.DO_TEST == 9.0)
                                    {
                                        float time_fade = abs(sin((float(params.FrameCount) / 3.1400001049041748046875) / 20.0));
                                        vec3 color_fade = vec3(1.0) * time_fade;
                                        vDebug = color_fade;
                                    }
                                    else
                                    {
                                        if (global.DO_TEST == 10.0)
                                        {
                                            float time_fade_1 = abs(sin((float(params.FrameCount) / 3.1400001049041748046875) / 20.0));
                                            vec3 color_fade_1 = vec3(1.0, 0.0, 0.0) * time_fade_1;
                                            vDebug = color_fade_1;
                                        }
                                        else
                                        {
                                            if (global.DO_TEST == 11.0)
                                            {
                                                float time_fade_2 = abs(sin((float(params.FrameCount) / 3.1400001049041748046875) / 20.0));
                                                vec3 color_fade_2 = vec3(0.0, 1.0, 0.0) * time_fade_2;
                                                vDebug = color_fade_2;
                                            }
                                            else
                                            {
                                                if (global.DO_TEST == 12.0)
                                                {
                                                    float time_fade_3 = abs(sin((float(params.FrameCount) / 3.1400001049041748046875) / 20.0));
                                                    vec3 color_fade_3 = vec3(0.0, 0.0, 1.0) * time_fade_3;
                                                    vDebug = color_fade_3;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

