#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp float bloomtoggle;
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
    highp float bloomscale;
    highp float bloomoverdrive_r;
    highp float bloomoverdrive_g;
    highp float bloomoverdrive_b;
    highp float level0weight;
    highp float level1weight;
    highp float level2weight;
    highp float level3weight;
    highp float level4weight;
    highp float level5weight;
    highp float level6weight;
    highp float level7weight;
    highp float level8weight;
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
    highp float notchhalfwidth;
    highp float yfreqresponse;
    highp float ifreqresponse;
    highp float qfreqresponse;
    highp float signaloffset;
    highp float col_red;
    highp float col_grn;
    highp float col_blu;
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
    highp float defocus_x;
    highp float defocus_y;
    highp float deltatime;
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
    highp float reflection_col_r;
    highp float reflection_col_g;
    highp float reflection_col_b;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
bool NTSCSignal;
bool ScanlineToggle;
bool BloomToggle;
bool Chromaticity;
bool Distortion;
bool Passthrough;
highp vec2 ScreenScale;
bool VectorScreen;
highp vec2 ScreenOffset;
bool SwapXY;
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

highp vec4 GetCompositeYIQ(highp vec2 coord)
{
    highp vec2 PValueSourceTexel = vec2(PValue / params.OriginalSize.x, 0.0);
    highp vec2 C0 = coord + (PValueSourceTexel * 0.0);
    highp vec2 C1 = coord + (PValueSourceTexel * 0.25);
    highp vec2 C2 = coord + (PValueSourceTexel * 0.5);
    highp vec2 C3 = coord + (PValueSourceTexel * 0.75);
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
    highp float W = (6.283185482025146484375 * CCValue) * ScanTime;
    highp float WoPI = W / 3.1415927410125732421875;
    highp float HOffset = (BValue + SignalOffset) / WoPI;
    highp float VScale = (AValue * params.OriginalSize.y) / WoPI;
    highp vec4 T = (HPosition + vec4(HOffset)) + (VPosition * VScale);
    highp vec4 TW = T * W;
    highp vec4 CompositeYIQ = (Y + (I * cos(TW))) + (Q * sin(TW));
    return CompositeYIQ;
}

void main()
{
    NTSCSignal = global.ntscsignal != 0.0;
    ScanlineToggle = global.scanlinetoggle != 0.0;
    BloomToggle = global.bloomtoggle != 0.0;
    Chromaticity = global.chromatoggle != 0.0;
    Distortion = global.distortiontoggle != 0.0;
    Passthrough = !(global.phosphortoggle != 0.0);
    ScreenScale = vec2(global.screenscale_x, global.screenscale_y);
    VectorScreen = false;
    ScreenOffset = vec2(global.screenoffset_x, global.screenoffset_y);
    SwapXY = global.swapxy != 0.0;
    AValue = global.avalue;
    BValue = global.bvalue;
    CCValue = global.ccvalue;
    OValue = global.ovalue;
    PValue = global.pvalue;
    ScanTime = global.scantime;
    NotchHalfWidth = global.notchhalfwidth;
    YFreqResponse = global.yfreqresponse;
    IFreqResponse = global.ifreqresponse;
    QFreqResponse = global.qfreqresponse;
    highp float _125;
    if (global.signaloffset != 0.0)
    {
        _125 = mod(float(params.FrameCount), 2.0);
    }
    else
    {
        _125 = global.signaloffset;
    }
    SignalOffset = _125;
    if (!NTSCSignal)
    {
        FragColor = texture(Source, vTexCoord);
        return;
    }
    else
    {
        highp vec4 BaseTexel = texture(Source, vTexCoord);
        highp float TimePerSample = ScanTime / (params.OriginalSize.x * 4.0);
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
        highp float VScale = (AValue * params.OriginalSize.y) / WoPI;
        highp vec4 YAccum = vec4(0.0);
        highp vec4 IAccum = vec4(0.0);
        highp vec4 QAccum = vec4(0.0);
        highp vec4 Cy = vTexCoord.yyyy;
        highp vec4 VPosition = Cy;
        highp vec4 SincY1;
        highp float _514;
        highp float _529;
        highp float _545;
        highp float _561;
        highp vec4 SincY2;
        highp float _577;
        highp float _592;
        highp float _607;
        highp float _622;
        highp vec4 SincY3;
        highp float _638;
        highp float _653;
        highp float _668;
        highp float _683;
        highp vec4 IdealI;
        highp float _712;
        highp float _729;
        highp float _746;
        highp float _763;
        highp vec4 IdealQ;
        highp float _781;
        highp float _798;
        highp float _815;
        highp float _832;
        for (highp float i = 0.0; i < 64.0; i += 4.0)
        {
            highp float n = i - 32.0;
            highp vec4 n4 = vec4(n) + vec4(0.0, 1.0, 2.0, 3.0);
            highp vec4 Cx = vec4(vTexCoord.x) + ((n4 * 0.25) / vec4(params.OriginalSize.x));
            highp vec4 HPosition = Cx;
            highp vec2 param = vec2(Cx.x, Cy.x);
            highp vec4 C = GetCompositeYIQ(param);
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
                _514 = sin(SincYIn1.x) / SincYIn1.x;
            }
            else
            {
                _514 = 1.0;
            }
            SincY1.x = _514;
            if (SincYIn1.y != 0.0)
            {
                _529 = sin(SincYIn1.y) / SincYIn1.y;
            }
            else
            {
                _529 = 1.0;
            }
            SincY1.y = _529;
            if (SincYIn1.z != 0.0)
            {
                _545 = sin(SincYIn1.z) / SincYIn1.z;
            }
            else
            {
                _545 = 1.0;
            }
            SincY1.z = _545;
            if (SincYIn1.w != 0.0)
            {
                _561 = sin(SincYIn1.w) / SincYIn1.w;
            }
            else
            {
                _561 = 1.0;
            }
            SincY1.w = _561;
            if (SincYIn2.x != 0.0)
            {
                _577 = sin(SincYIn2.x) / SincYIn2.x;
            }
            else
            {
                _577 = 1.0;
            }
            SincY2.x = _577;
            if (SincYIn2.y != 0.0)
            {
                _592 = sin(SincYIn2.y) / SincYIn2.y;
            }
            else
            {
                _592 = 1.0;
            }
            SincY2.y = _592;
            if (SincYIn2.z != 0.0)
            {
                _607 = sin(SincYIn2.z) / SincYIn2.z;
            }
            else
            {
                _607 = 1.0;
            }
            SincY2.z = _607;
            if (SincYIn2.w != 0.0)
            {
                _622 = sin(SincYIn2.w) / SincYIn2.w;
            }
            else
            {
                _622 = 1.0;
            }
            SincY2.w = _622;
            if (SincYIn3.x != 0.0)
            {
                _638 = sin(SincYIn3.x) / SincYIn3.x;
            }
            else
            {
                _638 = 1.0;
            }
            SincY3.x = _638;
            if (SincYIn3.y != 0.0)
            {
                _653 = sin(SincYIn3.y) / SincYIn3.y;
            }
            else
            {
                _653 = 1.0;
            }
            SincY3.y = _653;
            if (SincYIn3.z != 0.0)
            {
                _668 = sin(SincYIn3.z) / SincYIn3.z;
            }
            else
            {
                _668 = 1.0;
            }
            SincY3.z = _668;
            if (SincYIn3.w != 0.0)
            {
                _683 = sin(SincYIn3.w) / SincYIn3.w;
            }
            else
            {
                _683 = 1.0;
            }
            SincY3.w = _683;
            highp vec4 IdealY = ((SincY1 * Fc_y1_2) - (SincY2 * Fc_y2_2)) + (SincY3 * Fc_y3_2);
            if (SincIIn.x != 0.0)
            {
                _712 = sin(SincIIn.x) / SincIIn.x;
            }
            else
            {
                _712 = 1.0;
            }
            IdealI.x = Fc_i_2 * _712;
            if (SincIIn.y != 0.0)
            {
                _729 = sin(SincIIn.y) / SincIIn.y;
            }
            else
            {
                _729 = 1.0;
            }
            IdealI.y = Fc_i_2 * _729;
            if (SincIIn.z != 0.0)
            {
                _746 = sin(SincIIn.z) / SincIIn.z;
            }
            else
            {
                _746 = 1.0;
            }
            IdealI.z = Fc_i_2 * _746;
            if (SincIIn.w != 0.0)
            {
                _763 = sin(SincIIn.w) / SincIIn.w;
            }
            else
            {
                _763 = 1.0;
            }
            IdealI.w = Fc_i_2 * _763;
            if (SincQIn.x != 0.0)
            {
                _781 = sin(SincQIn.x) / SincQIn.x;
            }
            else
            {
                _781 = 1.0;
            }
            IdealQ.x = Fc_q_2 * _781;
            if (SincQIn.y != 0.0)
            {
                _798 = sin(SincQIn.y) / SincQIn.y;
            }
            else
            {
                _798 = 1.0;
            }
            IdealQ.y = Fc_q_2 * _798;
            if (SincQIn.z != 0.0)
            {
                _815 = sin(SincQIn.z) / SincQIn.z;
            }
            else
            {
                _815 = 1.0;
            }
            IdealQ.z = Fc_q_2 * _815;
            if (SincQIn.w != 0.0)
            {
                _832 = sin(SincQIn.w) / SincQIn.w;
            }
            else
            {
                _832 = 1.0;
            }
            IdealQ.w = Fc_q_2 * _832;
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

