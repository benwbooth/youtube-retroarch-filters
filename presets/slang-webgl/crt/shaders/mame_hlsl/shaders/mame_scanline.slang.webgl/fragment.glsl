#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp float ntscsignal;
    highp float scanlinetoggle;
    highp float chromatoggle;
    highp float distortiontoggle;
    highp float screenscale_x;
    highp float screenscale_y;
    highp float screenoffset_x;
    highp float screenoffset_y;
    highp float swapxy;
    highp float bloomblendmode;
    highp float mask_width;
    highp float mask_height;
    highp float mask_offset_x;
    highp float mask_offset_y;
    highp float preparebloom;
    highp float shadowtilemode;
    highp float power_r;
    highp float power_g;
    highp float power_b;
    highp float floor_r;
    highp float floor_g;
    highp float floor_b;
    highp float chromamode;
    highp float conversiongain_x;
    highp float conversiongain_y;
    highp float conversiongain_z;
    highp float humbaralpha;
    highp float backcolor_r;
    highp float backcolor_g;
    highp float backcolor_b;
    highp float shadowalpha;
    highp float shadowcount_x;
    highp float shadowcount_y;
    highp float shadowuv_x;
    highp float shadowuv_y;
    highp float avalue;
    highp float bvalue;
    highp float ccvalue;
    highp float ovalue;
    highp float pvalue;
    highp float scantime;
    highp float notch_width;
    highp float yfreqresponse;
    highp float ifreqresponse;
    highp float qfreqresponse;
    highp float jitter_offset;
    highp float col_rr;
    highp float col_rg;
    highp float col_rb;
    highp float col_gr;
    highp float col_gg;
    highp float col_gb;
    highp float col_br;
    highp float col_bg;
    highp float col_bb;
    highp float col_offset_x;
    highp float col_offset_y;
    highp float col_offset_z;
    highp float col_scale_x;
    highp float col_scale_y;
    highp float col_scale_z;
    highp float col_saturation;
    highp float converge_x_r;
    highp float converge_x_g;
    highp float converge_x_b;
    highp float converge_y_r;
    highp float converge_y_g;
    highp float converge_y_b;
    highp float radial_conv_x_r;
    highp float radial_conv_x_g;
    highp float radial_conv_x_b;
    highp float radial_conv_y_r;
    highp float radial_conv_y_g;
    highp float radial_conv_y_b;
    highp float scanlinealpha;
    highp float scanlinescale;
    highp float scanlineheight;
    highp float scanlinevariation;
    highp float scanlineoffset;
    highp float scanlinebrightscale;
    highp float scanlinebrightoffset;
    highp float scanline_jitter_amount;
    highp float defocus_x;
    highp float defocus_y;
    highp float time;
    highp float phosphor_r;
    highp float phosphor_g;
    highp float phosphor_b;
    highp float phosphortoggle;
    highp float ygain_r;
    highp float ygain_g;
    highp float ygain_b;
    highp float chromaa_x;
    highp float chromaa_y;
    highp float chromab_x;
    highp float chromab_y;
    highp float chromac_x;
    highp float chromac_y;
    highp float distortion_amount;
    highp float cubic_distortion_amount;
    highp float distort_corner_amount;
    highp float round_corner_amount;
    highp float smooth_border_amount;
    highp float vignette_amount;
    highp float reflection_amount;
    highp float jitter;
    highp float humbar_hertz_rate;
    highp float prescale;
    highp float scanline_crawl;
    highp float noise_amt;
    highp float TATE_toggle;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp vec4 FinalViewportSize;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D MaskTexture;

in highp vec2 v_texcoord0;
layout(location = 0) out highp vec4 FragColor;
bool NTSCSignal;
bool ScanlineToggle;
bool TATE;
bool Chromaticity;
bool Distortion;
bool Passthrough;
highp vec2 ScreenScale;
bool VectorScreen;
highp vec2 ScreenOffset;
bool SwapXY;
highp vec4 u_swap_xy;
highp vec4 u_source_dims;
highp vec4 u_target_dims;
highp vec4 u_target_scale;
highp vec4 u_screen_scale;
highp vec4 u_screen_offset;
highp vec4 u_screen_count;
highp vec4 u_screen_dims;
highp vec4 u_quad_dims;
highp vec4 u_time;
highp vec4 u_scanline_alpha;
highp vec4 u_scanline_scale;
highp vec4 u_scanline_bright_scale;
highp vec4 u_scanline_bright_offset;
highp vec4 u_scanline_jitter;
highp vec4 u_scanline_height;
highp vec4 u_scanline_variation;
highp vec4 u_jitter_amount;

highp vec2 GetAdjustedCoords(inout highp vec2 coord)
{
    coord -= vec2(0.5);
    coord *= u_screen_scale.xy;
    coord += vec2(0.5);
    coord += u_screen_offset.xy;
    return coord;
}

void main()
{
    NTSCSignal = global.ntscsignal != 0.0;
    ScanlineToggle = global.scanlinetoggle != 0.0;
    TATE = global.TATE_toggle != 0.0;
    Chromaticity = global.chromatoggle != 0.0;
    Distortion = global.distortiontoggle != 0.0;
    Passthrough = !(global.phosphortoggle != 0.0);
    ScreenScale = vec2(global.screenscale_x, global.screenscale_y);
    VectorScreen = false;
    ScreenOffset = vec2(global.screenoffset_x, global.screenoffset_y);
    SwapXY = global.swapxy != 0.0;
    u_swap_xy = vec4(global.swapxy);
    u_source_dims = params.OriginalSize;
    u_target_dims = params.OutputSize;
    u_target_scale = params.OutputSize / params.SourceSize;
    u_screen_scale = vec4(1.0 - global.screenscale_x, 1.0 - global.screenscale_y, 1.0, 1.0);
    u_screen_offset = vec4(global.screenoffset_x, global.screenoffset_y, 0.0, 0.0);
    u_screen_count = vec4(1.0);
    u_screen_dims = params.OutputSize;
    u_quad_dims = params.FinalViewportSize;
    u_time = vec4(float(params.FrameCount));
    u_scanline_alpha = vec4(global.scanlinealpha);
    u_scanline_scale = vec4(global.scanlinescale);
    u_scanline_bright_scale = vec4(global.scanlinebrightscale);
    u_scanline_bright_offset = vec4(global.scanlinebrightoffset);
    highp float _156;
    if (global.jitter != 0.0)
    {
        bool _164 = params.OriginalSize.y > 400.0;
        bool _171;
        if (!_164)
        {
            _171 = global.jitter == 1.0;
        }
        else
        {
            _171 = _164;
        }
        highp float _172;
        if (_171)
        {
            _172 = mod(float(params.FrameCount), 2.0);
        }
        else
        {
            _172 = 0.0;
        }
        _156 = _172;
    }
    else
    {
        _156 = 0.0;
    }
    u_scanline_jitter = vec4(_156);
    u_scanline_height = vec4(global.scanlineheight);
    u_scanline_variation = vec4(global.scanlinevariation);
    u_jitter_amount = vec4(global.scanline_jitter_amount);
    highp vec2 param = v_texcoord0;
    highp vec2 _223 = GetAdjustedCoords(param);
    highp vec2 BaseCoord = _223;
    highp vec4 BaseColor = texture(Source, BaseCoord);
    bool _236 = BaseCoord.x < 0.0;
    bool _243;
    if (!_236)
    {
        _243 = BaseCoord.y < 0.0;
    }
    else
    {
        _243 = _236;
    }
    bool _250;
    if (!_243)
    {
        _250 = BaseCoord.x > 1.0;
    }
    else
    {
        _250 = _243;
    }
    bool _257;
    if (!_250)
    {
        _257 = BaseCoord.y > 1.0;
    }
    else
    {
        _257 = _250;
    }
    if (_257)
    {
        FragColor = vec4(0.0);
    }
    else
    {
        if (ScanlineToggle)
        {
            highp float BrightnessOffset = u_scanline_bright_offset.x * u_scanline_alpha.x;
            highp float BrightnessScale = (u_scanline_bright_scale.x * u_scanline_alpha.x) + (1.0 - u_scanline_alpha.x);
            highp float ColorBrightness = ((0.2989999949932098388671875 * BaseColor.x) + (0.58700001239776611328125 * BaseColor.y)) + (0.114000000059604644775390625 * BaseColor.z);
            highp float _303;
            if (!TATE)
            {
                _303 = BaseCoord.y;
            }
            else
            {
                _303 = BaseCoord.x;
            }
            highp float ScanCoord = _303;
            highp float _316;
            if (global.scanline_crawl > 0.0)
            {
                _316 = (((-1.0) * u_time.x) * params.OutputSize.w) * u_jitter_amount.x;
            }
            else
            {
                _316 = 0.0;
            }
            ScanCoord += _316;
            highp float _337;
            if (u_swap_xy.x > 0.0)
            {
                highp float _346;
                if (u_quad_dims.x <= (u_source_dims.x * 2.0))
                {
                    _346 = 0.5 / u_quad_dims.x;
                }
                else
                {
                    _346 = 0.0;
                }
                _337 = _346;
            }
            else
            {
                highp float _361;
                if (u_quad_dims.y <= (u_source_dims.y * 2.0))
                {
                    _361 = 0.5 / u_quad_dims.y;
                }
                else
                {
                    _361 = 0.0;
                }
                _337 = _361;
            }
            ScanCoord += _337;
            ScanCoord *= ((u_source_dims.y * u_scanline_scale.x) * 3.1415927410125732421875);
            highp float ScanCoordJitter = u_scanline_jitter.x * 1.5707962512969970703125;
            highp float ScanSine = sin(ScanCoord + ScanCoordJitter);
            highp float ScanlineWide = u_scanline_height.x + ((u_scanline_variation.x * max(1.0, u_scanline_height.x)) * (1.0 - ColorBrightness));
            highp float ScanSineScaled = pow(ScanSine * ScanSine, ScanlineWide);
            highp float ScanBrightness = (ScanSineScaled * BrightnessScale) + (BrightnessOffset * BrightnessScale);
            highp vec4 _425 = BaseColor;
            highp vec3 _427 = _425.xyz * mix(vec3(1.0), vec3(ScanBrightness), u_scanline_alpha.xxx);
            BaseColor.x = _427.x;
            BaseColor.y = _427.y;
            BaseColor.z = _427.z;
        }
        FragColor = vec4(BaseColor.xyz * vec3(1.0), BaseColor.w);
    }
}

