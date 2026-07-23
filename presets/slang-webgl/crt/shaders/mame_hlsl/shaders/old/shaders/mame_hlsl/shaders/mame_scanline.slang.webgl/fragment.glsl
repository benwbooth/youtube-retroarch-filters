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
    highp vec4 FinalViewportSize;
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
highp float ScanlineAlpha;
highp float ScanlineScale;
highp float ScanlineHeight;
highp float ScanlineVariation;
highp float ScanlineOffset;
highp float ScanlineBrightScale;
highp float ScanlineBrightOffset;
highp vec2 QuadDims;
highp vec2 SourceDims;

highp vec2 GetAdjustedCoords(inout highp vec2 coord)
{
    coord -= vec2(0.5);
    coord *= ScreenScale;
    coord += vec2(0.5);
    coord += ScreenOffset;
    return coord;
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
    ScanlineAlpha = global.scanlinealpha;
    ScanlineScale = global.scanlinescale;
    ScanlineHeight = global.scanlineheight;
    ScanlineVariation = global.scanlinevariation;
    ScanlineOffset = global.scanlineoffset;
    ScanlineBrightScale = global.scanlinebrightscale;
    ScanlineBrightOffset = global.scanlinebrightoffset;
    QuadDims = params.FinalViewportSize.xy;
    SourceDims = params.OriginalSize.xy;
    if (!ScanlineToggle)
    {
        FragColor = texture(Source, vTexCoord);
        return;
    }
    else
    {
        highp vec2 param = vTexCoord;
        highp vec2 _156 = GetAdjustedCoords(param);
        highp vec2 BaseCoord = _156;
        highp vec4 BaseColor = texture(Source, BaseCoord);
        BaseColor.w = 1.0;
        highp float BrightnessOffset = ScanlineBrightOffset * ScanlineAlpha;
        highp float BrightnessScale = (ScanlineBrightScale * ScanlineAlpha) + (1.0 - ScanlineAlpha);
        highp float ColorBrightness = ((0.2989999949932098388671875 * BaseColor.x) + (0.58700001239776611328125 * BaseColor.y)) + (0.114000000059604644775390625 * BaseColor.z);
        highp float ScanlineCoord = BaseCoord.y;
        highp float _199;
        if (SwapXY)
        {
            highp float _209;
            if (QuadDims.x <= (SourceDims.x * 2.0))
            {
                _209 = 0.5 / QuadDims.x;
            }
            else
            {
                _209 = 0.0;
            }
            _199 = _209;
        }
        else
        {
            highp float _224;
            if (QuadDims.y <= (SourceDims.y * 2.0))
            {
                _224 = 0.5 / QuadDims.y;
            }
            else
            {
                _224 = 0.0;
            }
            _199 = _224;
        }
        ScanlineCoord += _199;
        ScanlineCoord *= ((SourceDims.y * ScanlineScale) * 3.1415927410125732421875);
        highp float ScanlineCoordJitter = ScanlineOffset * 1.57079637050628662109375;
        highp float ScanlineSine = sin(ScanlineCoord + ScanlineCoordJitter);
        highp float ScanlineWide = ScanlineHeight + ((ScanlineVariation * max(1.0, ScanlineHeight)) * (1.0 - ColorBrightness));
        highp float ScanlineAmount = pow(ScanlineSine * ScanlineSine, ScanlineWide);
        highp float ScanlineBrightness = (ScanlineAmount * BrightnessScale) + (BrightnessOffset * BrightnessScale);
        highp vec4 _280 = BaseColor;
        highp vec3 _282 = _280.xyz * mix(1.0, ScanlineBrightness, ScanlineAlpha);
        BaseColor.x = _282.x;
        BaseColor.y = _282.y;
        BaseColor.z = _282.z;
        FragColor = BaseColor;
    }
}

