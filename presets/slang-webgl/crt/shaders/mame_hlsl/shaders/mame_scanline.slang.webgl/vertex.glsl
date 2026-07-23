#version 300 es

struct UBO
{
    mat4 MVP;
    float ntscsignal;
    float scanlinetoggle;
    float chromatoggle;
    float distortiontoggle;
    float screenscale_x;
    float screenscale_y;
    float screenoffset_x;
    float screenoffset_y;
    float swapxy;
    float bloomblendmode;
    float mask_width;
    float mask_height;
    float mask_offset_x;
    float mask_offset_y;
    float preparebloom;
    float shadowtilemode;
    float power_r;
    float power_g;
    float power_b;
    float floor_r;
    float floor_g;
    float floor_b;
    float chromamode;
    float conversiongain_x;
    float conversiongain_y;
    float conversiongain_z;
    float humbaralpha;
    float backcolor_r;
    float backcolor_g;
    float backcolor_b;
    float shadowalpha;
    float shadowcount_x;
    float shadowcount_y;
    float shadowuv_x;
    float shadowuv_y;
    float avalue;
    float bvalue;
    float ccvalue;
    float ovalue;
    float pvalue;
    float scantime;
    float notch_width;
    float yfreqresponse;
    float ifreqresponse;
    float qfreqresponse;
    float jitter_offset;
    float col_rr;
    float col_rg;
    float col_rb;
    float col_gr;
    float col_gg;
    float col_gb;
    float col_br;
    float col_bg;
    float col_bb;
    float col_offset_x;
    float col_offset_y;
    float col_offset_z;
    float col_scale_x;
    float col_scale_y;
    float col_scale_z;
    float col_saturation;
    float converge_x_r;
    float converge_x_g;
    float converge_x_b;
    float converge_y_r;
    float converge_y_g;
    float converge_y_b;
    float radial_conv_x_r;
    float radial_conv_x_g;
    float radial_conv_x_b;
    float radial_conv_y_r;
    float radial_conv_y_g;
    float radial_conv_y_b;
    float scanlinealpha;
    float scanlinescale;
    float scanlineheight;
    float scanlinevariation;
    float scanlineoffset;
    float scanlinebrightscale;
    float scanlinebrightoffset;
    float scanline_jitter_amount;
    float defocus_x;
    float defocus_y;
    float time;
    float phosphor_r;
    float phosphor_g;
    float phosphor_b;
    float phosphortoggle;
    float ygain_r;
    float ygain_g;
    float ygain_b;
    float chromaa_x;
    float chromaa_y;
    float chromab_x;
    float chromab_y;
    float chromac_x;
    float chromac_y;
    float distortion_amount;
    float cubic_distortion_amount;
    float distort_corner_amount;
    float round_corner_amount;
    float smooth_border_amount;
    float vignette_amount;
    float reflection_amount;
    float jitter;
    float humbar_hertz_rate;
    float prescale;
    float scanline_crawl;
    float noise_amt;
    float TATE_toggle;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    vec4 FinalViewportSize;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 v_texcoord0;
layout(location = 1) in vec2 TexCoord;
bool NTSCSignal;
bool ScanlineToggle;
bool TATE;
bool Chromaticity;
bool Distortion;
bool Passthrough;
vec2 ScreenScale;
bool VectorScreen;
vec2 ScreenOffset;
bool SwapXY;
vec4 u_swap_xy;
vec4 u_source_dims;
vec4 u_target_dims;
vec4 u_target_scale;
vec4 u_screen_scale;
vec4 u_screen_offset;
vec4 u_screen_count;
vec4 u_screen_dims;
vec4 u_quad_dims;
vec4 u_time;
vec4 u_scanline_alpha;
vec4 u_scanline_scale;
vec4 u_scanline_bright_scale;
vec4 u_scanline_bright_offset;
vec4 u_scanline_jitter;
vec4 u_scanline_height;
vec4 u_scanline_variation;
vec4 u_jitter_amount;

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
    float _151;
    if (global.jitter != 0.0)
    {
        bool _159 = params.OriginalSize.y > 400.0;
        bool _166;
        if (!_159)
        {
            _166 = global.jitter == 1.0;
        }
        else
        {
            _166 = _159;
        }
        float _167;
        if (_166)
        {
            _167 = mod(float(params.FrameCount), 2.0);
        }
        else
        {
            _167 = 0.0;
        }
        _151 = _167;
    }
    else
    {
        _151 = 0.0;
    }
    u_scanline_jitter = vec4(_151);
    u_scanline_height = vec4(global.scanlineheight);
    u_scanline_variation = vec4(global.scanlinevariation);
    u_jitter_amount = vec4(global.scanline_jitter_amount);
    gl_Position = global.MVP * Position;
    v_texcoord0 = TexCoord;
}

