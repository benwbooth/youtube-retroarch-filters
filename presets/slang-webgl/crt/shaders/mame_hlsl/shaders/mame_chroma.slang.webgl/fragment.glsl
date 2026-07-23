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
in highp vec2 vTexCoord;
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
highp vec3 YGain;
highp vec2 ChromaA;
highp vec2 ChromaB;
highp vec2 ChromaC;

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
    YGain = vec3(global.ygain_r, global.ygain_g, global.ygain_b);
    ChromaA = vec2(global.chromaa_x, global.chromaa_y);
    ChromaB = vec2(global.chromab_x, global.chromab_y);
    ChromaC = vec2(global.chromac_x, global.chromac_y);
    if (!Chromaticity)
    {
        FragColor = texture(Source, vTexCoord);
        return;
    }
    else
    {
        highp vec4 cin = texture(Source, vTexCoord);
        highp vec4 cout = vec4(0.0, 0.0, 0.0, cin.w);
        highp mat3x2 xy = mat3x2(vec2(ChromaA), vec2(ChromaB), vec2(ChromaC));
        for (int i = 0; i < 3; i++)
        {
            highp float Y = YGain[i] * cin[i];
            highp float X = xy[i].x * (Y / xy[i].y);
            highp float Z = ((1.0 - xy[i].x) - xy[i].y) * (Y / xy[i].y);
            highp vec4 _270 = cout;
            highp vec3 _272 = _270.xyz + (vec3(X, Y, Z) * mat3(vec3(3.240600109100341796875, -1.53719997406005859375, -0.498600006103515625), vec3(-0.968900024890899658203125, 1.87580001354217529296875, 0.0414999984204769134521484375), vec3(0.0557000003755092620849609375, -0.203999996185302734375, 1.05700004100799560546875)));
            cout.x = _272.x;
            cout.y = _272.y;
            cout.z = _272.z;
        }
        FragColor = cout;
    }
}

