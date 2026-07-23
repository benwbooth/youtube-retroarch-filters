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
uniform highp sampler2D Original;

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
highp vec4 u_o_value;
highp vec4 u_scan_time;
highp vec4 u_notch_width;
highp vec4 u_y_freq_response;
highp vec4 u_i_freq_response;
highp vec4 u_q_freq_response;
highp vec4 u_jitter_offset;
highp vec4 u_jitter_amount;
highp float AValue;
highp float BValue;
highp float CCValue;
highp float OValue;
highp float PValue;
highp float ScanTime;
highp float NotchHalfWidth;
highp float YFreqResponse;
highp float IFreqResponse;
highp float QFreqResponse;
highp float SignalOffset;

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
    u_o_value = vec4(global.ovalue);
    u_scan_time = vec4(global.scantime);
    u_notch_width = vec4(global.notch_width);
    u_y_freq_response = vec4(global.yfreqresponse);
    u_i_freq_response = vec4(global.ifreqresponse);
    u_q_freq_response = vec4(global.qfreqresponse);
    u_jitter_offset = vec4(global.jitter_offset);
    u_jitter_amount = vec4(global.jitter);
    AValue = global.avalue;
    BValue = global.bvalue;
    CCValue = global.ccvalue;
    OValue = global.ovalue;
    PValue = global.pvalue;
    ScanTime = global.scantime;
    NotchHalfWidth = global.notch_width / 2.0;
    YFreqResponse = global.yfreqresponse;
    IFreqResponse = global.ifreqresponse;
    QFreqResponse = global.qfreqresponse;
    SignalOffset = 0.0;
    if (!NTSCSignal)
    {
        FragColor = texture(Source, v_texcoord0);
        return;
    }
    else
    {
        highp vec4 BaseTexel = texture(Source, v_texcoord0);
        highp float TimePerSample = ScanTime / (u_source_dims.x * 4.0);
        highp float Fc_y1 = (CCValue - NotchHalfWidth) * TimePerSample;
        highp float Fc_y2 = (CCValue + NotchHalfWidth) * TimePerSample;
        highp float Fc_y3 = YFreqResponse * TimePerSample;
        highp float Fc_i = IFreqResponse * TimePerSample;
        highp float Fc_q = QFreqResponse * TimePerSample;
        highp float Fc_i_2 = Fc_i * 2.0;
        highp float Fc_q_2 = Fc_q * 2.0;
        highp float Fc_y1_2 = Fc_y1 * 2.0;
        highp float Fc_y2_2 = Fc_y2 * 2.0;
        highp float Fc_y3_2 = Fc_y3 * 2.0;
        highp float Fc_i_pi2 = Fc_i * 6.283185482025146484375;
        highp float Fc_q_pi2 = Fc_q * 6.283185482025146484375;
        highp float Fc_y1_pi2 = Fc_y1 * 6.283185482025146484375;
        highp float Fc_y2_pi2 = Fc_y2 * 6.283185482025146484375;
        highp float Fc_y3_pi2 = Fc_y3 * 6.283185482025146484375;
        highp float PI2Length = 0.098174773156642913818359375;
        highp float W = (6.283185482025146484375 * CCValue) * ScanTime;
        highp float WoPI = W / 3.1415927410125732421875;
        highp float HOffset = (BValue + SignalOffset) / WoPI;
        highp float VScale = (AValue * u_source_dims.y) / WoPI;
        highp vec4 YAccum = vec4(0.0);
        highp vec4 IAccum = vec4(0.0);
        highp vec4 QAccum = vec4(0.0);
        highp vec4 Cy = v_texcoord0.yyyy;
        highp vec4 VPosition = Cy;
        highp vec4 SincY1;
        highp float _427;
        highp float _442;
        highp float _458;
        highp float _474;
        highp vec4 SincY2;
        highp float _490;
        highp float _505;
        highp float _520;
        highp float _535;
        highp vec4 SincY3;
        highp float _551;
        highp float _566;
        highp float _581;
        highp float _596;
        highp vec4 IdealI;
        highp float _625;
        highp float _642;
        highp float _659;
        highp float _676;
        highp vec4 IdealQ;
        highp float _694;
        highp float _711;
        highp float _728;
        highp float _745;
        for (highp float i = 0.0; i < 64.0; i += 4.0)
        {
            highp float n = i - 32.0;
            highp vec4 n4 = vec4(n) + vec4(0.0, 1.0, 2.0, 3.0);
            highp vec4 Cx = vec4(v_texcoord0.x) + ((n4 * 0.25) / vec4(u_source_dims.x));
            highp vec4 HPosition = Cx;
            highp vec4 C = texture(Source, vec2(Cx.x, Cy.x));
            highp vec4 T = (HPosition + vec4(HOffset)) + (VPosition * VScale);
            highp vec4 WT = (T * W) + vec4(OValue);
            highp vec4 SincKernel = vec4(0.540000021457672119140625) + (cos(n4 * PI2Length) * 0.4600000083446502685546875);
            highp vec4 SincYIn1 = n4 * Fc_y1_pi2;
            highp vec4 SincYIn2 = n4 * Fc_y2_pi2;
            highp vec4 SincYIn3 = n4 * Fc_y3_pi2;
            highp vec4 SincIIn = n4 * Fc_i_pi2;
            highp vec4 SincQIn = n4 * Fc_q_pi2;
            if (SincYIn1.x != 0.0)
            {
                _427 = sin(SincYIn1.x) / SincYIn1.x;
            }
            else
            {
                _427 = 1.0;
            }
            SincY1.x = _427;
            if (SincYIn1.y != 0.0)
            {
                _442 = sin(SincYIn1.y) / SincYIn1.y;
            }
            else
            {
                _442 = 1.0;
            }
            SincY1.y = _442;
            if (SincYIn1.z != 0.0)
            {
                _458 = sin(SincYIn1.z) / SincYIn1.z;
            }
            else
            {
                _458 = 1.0;
            }
            SincY1.z = _458;
            if (SincYIn1.w != 0.0)
            {
                _474 = sin(SincYIn1.w) / SincYIn1.w;
            }
            else
            {
                _474 = 1.0;
            }
            SincY1.w = _474;
            if (SincYIn2.x != 0.0)
            {
                _490 = sin(SincYIn2.x) / SincYIn2.x;
            }
            else
            {
                _490 = 1.0;
            }
            SincY2.x = _490;
            if (SincYIn2.y != 0.0)
            {
                _505 = sin(SincYIn2.y) / SincYIn2.y;
            }
            else
            {
                _505 = 1.0;
            }
            SincY2.y = _505;
            if (SincYIn2.z != 0.0)
            {
                _520 = sin(SincYIn2.z) / SincYIn2.z;
            }
            else
            {
                _520 = 1.0;
            }
            SincY2.z = _520;
            if (SincYIn2.w != 0.0)
            {
                _535 = sin(SincYIn2.w) / SincYIn2.w;
            }
            else
            {
                _535 = 1.0;
            }
            SincY2.w = _535;
            if (SincYIn3.x != 0.0)
            {
                _551 = sin(SincYIn3.x) / SincYIn3.x;
            }
            else
            {
                _551 = 1.0;
            }
            SincY3.x = _551;
            if (SincYIn3.y != 0.0)
            {
                _566 = sin(SincYIn3.y) / SincYIn3.y;
            }
            else
            {
                _566 = 1.0;
            }
            SincY3.y = _566;
            if (SincYIn3.z != 0.0)
            {
                _581 = sin(SincYIn3.z) / SincYIn3.z;
            }
            else
            {
                _581 = 1.0;
            }
            SincY3.z = _581;
            if (SincYIn3.w != 0.0)
            {
                _596 = sin(SincYIn3.w) / SincYIn3.w;
            }
            else
            {
                _596 = 1.0;
            }
            SincY3.w = _596;
            highp vec4 IdealY = ((SincY1 * Fc_y1_2) - (SincY2 * Fc_y2_2)) + (SincY3 * Fc_y3_2);
            if (SincIIn.x != 0.0)
            {
                _625 = sin(SincIIn.x) / SincIIn.x;
            }
            else
            {
                _625 = 1.0;
            }
            IdealI.x = Fc_i_2 * _625;
            if (SincIIn.y != 0.0)
            {
                _642 = sin(SincIIn.y) / SincIIn.y;
            }
            else
            {
                _642 = 1.0;
            }
            IdealI.y = Fc_i_2 * _642;
            if (SincIIn.z != 0.0)
            {
                _659 = sin(SincIIn.z) / SincIIn.z;
            }
            else
            {
                _659 = 1.0;
            }
            IdealI.z = Fc_i_2 * _659;
            if (SincIIn.w != 0.0)
            {
                _676 = sin(SincIIn.w) / SincIIn.w;
            }
            else
            {
                _676 = 1.0;
            }
            IdealI.w = Fc_i_2 * _676;
            if (SincQIn.x != 0.0)
            {
                _694 = sin(SincQIn.x) / SincQIn.x;
            }
            else
            {
                _694 = 1.0;
            }
            IdealQ.x = Fc_q_2 * _694;
            if (SincQIn.y != 0.0)
            {
                _711 = sin(SincQIn.y) / SincQIn.y;
            }
            else
            {
                _711 = 1.0;
            }
            IdealQ.y = Fc_q_2 * _711;
            if (SincQIn.z != 0.0)
            {
                _728 = sin(SincQIn.z) / SincQIn.z;
            }
            else
            {
                _728 = 1.0;
            }
            IdealQ.z = Fc_q_2 * _728;
            if (SincQIn.w != 0.0)
            {
                _745 = sin(SincQIn.w) / SincQIn.w;
            }
            else
            {
                _745 = 1.0;
            }
            IdealQ.w = Fc_q_2 * _745;
            highp vec4 FilterY = SincKernel * IdealY;
            highp vec4 FilterI = SincKernel * IdealI;
            highp vec4 FilterQ = SincKernel * IdealQ;
            YAccum += (C * FilterY);
            IAccum += ((C * cos(WT)) * FilterI);
            QAccum += ((C * sin(WT)) * FilterQ);
        }
        highp vec3 YIQ = vec3(((YAccum.x + YAccum.y) + YAccum.z) + YAccum.w, (((IAccum.x + IAccum.y) + IAccum.z) + IAccum.w) * 2.0, (((QAccum.x + QAccum.y) + QAccum.z) + QAccum.w) * 2.0);
        highp vec3 RGB = vec3(dot(YIQ, vec3(1.0, 0.95599997043609619140625, 0.620999991893768310546875)), dot(YIQ, vec3(1.0, -0.272000014781951904296875, -0.647000014781951904296875)), dot(YIQ, vec3(1.0, -1.10599994659423828125, 1.70299994945526123046875)));
        FragColor = vec4(RGB, BaseTexel.w);
    }
}

