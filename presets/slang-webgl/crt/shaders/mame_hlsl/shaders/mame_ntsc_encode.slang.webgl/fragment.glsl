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

layout(location = 0) out highp vec4 FragColor;
in highp vec2 v_texcoord0;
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
highp vec4 u_a_value;
highp vec4 u_b_value;
highp vec4 u_cc_value;
highp vec4 u_p_value;
highp vec4 u_scan_time;
highp vec4 u_jitter_offset;
highp vec4 u_jitter_amount;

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
    u_a_value = vec4(global.avalue);
    u_b_value = vec4(global.bvalue);
    u_cc_value = vec4(global.ccvalue);
    u_p_value = vec4(global.pvalue);
    u_scan_time = vec4(global.scantime);
    u_jitter_offset = vec4(global.jitter_offset);
    u_jitter_amount = vec4(global.jitter);
    if (!NTSCSignal)
    {
        FragColor = texture(Source, v_texcoord0);
        return;
    }
    else
    {
        highp vec2 PValueSourceTexel = vec2(u_p_value.x, 0.0) / u_source_dims.xy;
        highp vec2 C0 = v_texcoord0 + (PValueSourceTexel * vec2(0.0));
        highp vec2 C1 = v_texcoord0 + (PValueSourceTexel * vec2(0.25, 0.0));
        highp vec2 C2 = v_texcoord0 + (PValueSourceTexel * vec2(0.5, 0.0));
        highp vec2 C3 = v_texcoord0 + (PValueSourceTexel * vec2(0.75, 0.0));
        highp vec4 Cx = vec4(C0.x, C1.x, C2.x, C3.x);
        highp vec4 Cy = vec4(C0.y, C1.y, C2.y, C3.y);
        highp vec4 Texel0 = texture(Source, C0);
        highp vec4 Texel1 = texture(Source, C1);
        highp vec4 Texel2 = texture(Source, C2);
        highp vec4 Texel3 = texture(Source, C3);
        highp vec4 HPosition = Cx;
        highp vec4 VPosition = Cy;
        highp vec4 Y = vec4(dot(Texel0, vec4(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625, 0.0)), dot(Texel1, vec4(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625, 0.0)), dot(Texel2, vec4(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625, 0.0)), dot(Texel3, vec4(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625, 0.0)));
        highp vec4 I = vec4(dot(Texel0, vec4(0.595715999603271484375, -0.2744530141353607177734375, -0.3212629854679107666015625, 0.0)), dot(Texel1, vec4(0.595715999603271484375, -0.2744530141353607177734375, -0.3212629854679107666015625, 0.0)), dot(Texel2, vec4(0.595715999603271484375, -0.2744530141353607177734375, -0.3212629854679107666015625, 0.0)), dot(Texel3, vec4(0.595715999603271484375, -0.2744530141353607177734375, -0.3212629854679107666015625, 0.0)));
        highp vec4 Q = vec4(dot(Texel0, vec4(0.211456000804901123046875, -0.52259099483489990234375, 0.311134994029998779296875, 0.0)), dot(Texel1, vec4(0.211456000804901123046875, -0.52259099483489990234375, 0.311134994029998779296875, 0.0)), dot(Texel2, vec4(0.211456000804901123046875, -0.52259099483489990234375, 0.311134994029998779296875, 0.0)), dot(Texel3, vec4(0.211456000804901123046875, -0.52259099483489990234375, 0.311134994029998779296875, 0.0)));
        highp float W = (6.283185482025146484375 * u_cc_value.x) * u_scan_time.x;
        highp float WoPI = W / 3.1415927410125732421875;
        highp float HOffset = (u_a_value.x + (u_jitter_amount.x * u_jitter_offset.x)) / WoPI;
        highp float VScale = (u_b_value.x * u_source_dims.y) / WoPI;
        highp vec4 T = (HPosition + vec4(HOffset)) + (VPosition * vec4(VScale));
        highp vec4 TW = T * W;
        FragColor = (Y + (I * cos(TW))) + (Q * sin(TW));
    }
}

