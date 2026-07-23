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
uniform highp sampler2D MaskTexture;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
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
highp float TargetScale;
highp float HumBarAlpha;
highp float TimeMilliseconds;
highp vec3 BackColor;
int ShadowTileMode;
highp float ShadowAlpha;
highp vec2 ShadowCount;
highp vec2 ShadowUV;
highp vec2 ShadowDims;
highp vec2 ShadowUVOffset;
int ChromaMode;
highp vec3 ConversionGain;
highp vec3 Power;
highp vec3 Floor;
bool PrepareBloom;
highp float HumBarDesync;

highp vec2 GetAdjustedCoords(inout highp vec2 coord)
{
    coord -= vec2(0.5);
    coord *= ScreenScale;
    coord += vec2(0.5);
    coord += ScreenOffset;
    return coord;
}

highp vec2 GetShadowCoord(highp vec2 TargetCoord, highp vec2 SourceCoord)
{
    highp vec2 BaseTargetDims = params.OutputSize.xy / vec2(TargetScale);
    highp vec2 _226;
    if (SwapXY)
    {
        _226 = BaseTargetDims.yx;
    }
    else
    {
        _226 = BaseTargetDims;
    }
    BaseTargetDims = _226;
    highp vec2 _238;
    if (ShadowTileMode == 0)
    {
        _238 = TargetCoord + (ShadowUVOffset / BaseTargetDims);
    }
    else
    {
        _238 = SourceCoord + (ShadowUVOffset / params.OriginalSize.xy);
    }
    highp vec2 canvasCoord = _238;
    highp vec2 _258;
    if (ShadowTileMode == 0)
    {
        _258 = vec2(1.0) / BaseTargetDims;
    }
    else
    {
        _258 = vec2(1.0) / params.OriginalSize.xy;
    }
    highp vec2 canvasTexelDims = _258;
    highp vec2 shadowDims = ShadowDims;
    highp vec2 shadowUV = ShadowUV;
    highp vec2 shadowCount = ShadowCount;
    highp vec2 _281;
    if ((ShadowTileMode == 0) && SwapXY)
    {
        _281 = canvasCoord.yx;
    }
    else
    {
        _281 = canvasCoord;
    }
    canvasCoord = _281;
    highp vec2 _293;
    if ((ShadowTileMode == 0) && SwapXY)
    {
        _293 = shadowCount.yx;
    }
    else
    {
        _293 = shadowCount;
    }
    shadowCount = _293;
    highp vec2 shadowTile = canvasTexelDims * shadowCount;
    highp vec2 shadowFrac = fract(canvasCoord / shadowTile);
    highp vec2 _314;
    if ((ShadowTileMode == 0) && SwapXY)
    {
        _314 = shadowFrac.yx;
    }
    else
    {
        _314 = shadowFrac;
    }
    shadowFrac = _314;
    highp vec2 shadowCoord = shadowFrac * shadowUV;
    highp vec2 _328;
    if (ShadowTileMode == 0)
    {
        _328 = vec2(0.5) * (vec2(1.0) / shadowDims);
    }
    else
    {
        _328 = vec2(0.0);
    }
    shadowCoord += _328;
    return shadowCoord;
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
    TargetScale = 1.0;
    HumBarAlpha = global.humbaralpha;
    TimeMilliseconds = mod(float(params.FrameCount), 1000.0);
    BackColor = vec3(global.backcolor_r, global.backcolor_g, global.backcolor_b);
    ShadowTileMode = int(global.shadowtilemode);
    ShadowAlpha = global.shadowalpha;
    ShadowCount = vec2(global.shadowcount_x, global.shadowcount_y);
    ShadowUV = vec2(global.shadowuv_x, global.shadowuv_y);
    ShadowDims = vec2(global.mask_width, global.mask_height);
    ShadowUVOffset = vec2(global.mask_offset_x, global.mask_offset_y);
    ChromaMode = int(global.chromamode);
    ConversionGain = vec3(global.conversiongain_x, global.conversiongain_y, global.conversiongain_z);
    Power = vec3(global.power_r, global.power_g, global.power_b);
    Floor = vec3(global.floor_r, global.floor_g, global.floor_b);
    PrepareBloom = global.preparebloom != 0.0;
    HumBarDesync = 0.001001000986434519290924072265625;
    highp vec2 ScreenCoord = vTexCoord;
    highp vec2 param = ScreenCoord;
    highp vec2 _351 = GetAdjustedCoords(param);
    highp vec2 BaseCoord = _351;
    highp vec4 BaseColor = texture(Source, BaseCoord);
    BaseColor.w = 1.0;
    if (!PrepareBloom)
    {
        highp vec4 _372 = BaseColor;
        highp vec3 _375 = Floor + ((vec3(1.0) - Floor) * _372.xyz);
        BaseColor.x = _375.x;
        BaseColor.y = _375.y;
        BaseColor.z = _375.z;
    }
    BaseColor.x = pow(BaseColor.x, Power.x);
    BaseColor.y = pow(BaseColor.y, Power.y);
    BaseColor.z = pow(BaseColor.z, Power.z);
    if (((!PrepareBloom) && (!VectorScreen)) && (HumBarAlpha > 0.0))
    {
        highp float HumBarStep = fract(TimeMilliseconds * HumBarDesync);
        highp float HumBarBrightness = 1.0 - (fract(BaseCoord.y + HumBarStep) * HumBarAlpha);
        highp vec4 _428 = BaseColor;
        highp vec3 _430 = _428.xyz * HumBarBrightness;
        BaseColor.x = _430.x;
        BaseColor.y = _430.y;
        BaseColor.z = _430.z;
    }
    if ((!PrepareBloom) && (ShadowAlpha > 0.0))
    {
        highp vec2 param_1 = ScreenCoord;
        highp vec2 param_2 = BaseCoord;
        highp vec2 ShadowCoord = GetShadowCoord(param_1, param_2);
        highp vec4 ShadowColor = texture(MaskTexture, ShadowCoord);
        highp vec3 ShadowMaskColor = mix(vec3(1.0), ShadowColor.xyz, vec3(ShadowAlpha));
        highp float ShadowMaskClear = (1.0 - ShadowColor.w) * ShadowAlpha;
        highp vec4 _470 = BaseColor;
        highp vec3 _472 = _470.xyz * ShadowMaskColor;
        BaseColor.x = _472.x;
        BaseColor.y = _472.y;
        BaseColor.z = _472.z;
        highp vec4 _479 = BaseColor;
        highp vec3 _484 = mix(_479.xyz, BackColor, vec3(ShadowMaskClear));
        BaseColor.x = _484.x;
        BaseColor.y = _484.y;
        BaseColor.z = _484.z;
    }
    if (ChromaMode == 1)
    {
        BaseColor.x = dot(ConversionGain, BaseColor.xyz);
        highp float _501 = BaseColor.x;
        highp float _503 = BaseColor.x;
        highp vec2 _504 = vec2(_501, _503);
        BaseColor.y = _504.x;
        BaseColor.z = _504.y;
    }
    else
    {
        if (ChromaMode == 2)
        {
            BaseColor.x = dot(ConversionGain.xy, BaseColor.xy);
            BaseColor.y = BaseColor.x;
        }
    }
    FragColor = BaseColor;
}

