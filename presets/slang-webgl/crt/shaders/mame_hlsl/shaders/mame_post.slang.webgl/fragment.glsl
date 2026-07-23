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
highp vec4 u_shadow_tile_mode;
highp vec4 u_shadow_alpha;
highp vec4 u_shadow_count;
highp vec4 u_shadow_uv;
highp vec4 u_shadow_uv_offset;
highp vec4 u_humbar_hertz_rate;
highp vec4 u_humbar_alpha;
highp vec4 u_power;
highp vec4 u_floor;

highp vec2 GetAdjustedCoords(inout highp vec2 coord)
{
    coord -= vec2(0.5);
    coord *= u_screen_scale.xy;
    coord += vec2(0.5);
    coord += u_screen_offset.xy;
    return coord;
}

highp vec2 GetShadowCoord(highp vec2 TargetCoord, highp vec2 SourceCoord)
{
    highp vec2 BaseTargetDims = u_target_dims.xy / u_target_scale.xy;
    highp vec2 _230;
    if (u_swap_xy.x > 0.0)
    {
        _230 = BaseTargetDims.yx;
    }
    else
    {
        _230 = BaseTargetDims;
    }
    BaseTargetDims = _230;
    highp vec2 _242;
    if (u_shadow_tile_mode.x == 0.0)
    {
        _242 = TargetCoord + (u_shadow_uv_offset.xy / BaseTargetDims);
    }
    else
    {
        _242 = SourceCoord + (u_shadow_uv_offset.xy / u_source_dims.xy);
    }
    highp vec2 canvasCoord = _242;
    highp vec2 _264;
    if (u_shadow_tile_mode.x == 0.0)
    {
        _264 = vec2(1.0) / BaseTargetDims;
    }
    else
    {
        _264 = vec2(1.0) / u_source_dims.xy;
    }
    highp vec2 canvasTexelDims = _264;
    highp vec2 shadowUV = u_shadow_uv.xy;
    highp vec2 shadowCount = u_shadow_count.xy;
    bool _283 = u_shadow_tile_mode.x == 0.0;
    bool _289;
    if (_283)
    {
        _289 = u_swap_xy.x > 0.0;
    }
    else
    {
        _289 = _283;
    }
    highp vec2 _290;
    if (_289)
    {
        _290 = canvasCoord.yx;
    }
    else
    {
        _290 = canvasCoord;
    }
    canvasCoord = _290;
    bool _300 = u_shadow_tile_mode.x == 0.0;
    bool _306;
    if (_300)
    {
        _306 = u_swap_xy.x > 0.0;
    }
    else
    {
        _306 = _300;
    }
    highp vec2 _307;
    if (_306)
    {
        _307 = shadowCount.yx;
    }
    else
    {
        _307 = shadowCount;
    }
    shadowCount = _307;
    highp vec2 shadowTile = canvasTexelDims * shadowCount;
    highp vec2 shadowFrac = fract(canvasCoord / shadowTile);
    bool _326 = u_shadow_tile_mode.x == 0.0;
    bool _332;
    if (_326)
    {
        _332 = u_swap_xy.x > 0.0;
    }
    else
    {
        _332 = _326;
    }
    highp vec2 _333;
    if (_332)
    {
        _333 = shadowFrac.yx;
    }
    else
    {
        _333 = shadowFrac;
    }
    shadowFrac = _333;
    highp vec2 shadowCoord = shadowFrac * shadowUV;
    return shadowCoord;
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
    u_shadow_tile_mode = vec4(global.shadowtilemode);
    u_shadow_alpha = vec4(global.shadowalpha);
    u_shadow_count = vec4(global.shadowcount_x, global.shadowcount_y, 0.0, 0.0);
    u_shadow_uv = vec4(global.shadowuv_x, global.shadowuv_y, 0.0, 0.0);
    u_shadow_uv_offset = vec4(global.mask_offset_x, global.mask_offset_y, 0.0, 0.0);
    u_humbar_hertz_rate = vec4(global.humbar_hertz_rate);
    u_humbar_alpha = vec4(global.humbaralpha);
    u_power = vec4(global.power_r, global.power_g, global.power_b, 0.0);
    u_floor = vec4(global.floor_r, global.floor_g, global.floor_b, 0.0);
    highp vec2 param = v_texcoord0;
    highp vec2 _353 = GetAdjustedCoords(param);
    highp vec2 BaseCoord = _353;
    highp vec4 BaseColor = texture(Source, BaseCoord);
    bool _366 = BaseCoord.x < 0.0;
    bool _374;
    if (!_366)
    {
        _374 = BaseCoord.y < 0.0;
    }
    else
    {
        _374 = _366;
    }
    bool _381;
    if (!_374)
    {
        _381 = BaseCoord.x > 1.0;
    }
    else
    {
        _381 = _374;
    }
    bool _388;
    if (!_381)
    {
        _388 = BaseCoord.y > 1.0;
    }
    else
    {
        _388 = _381;
    }
    if (_388)
    {
        FragColor = vec4(0.0);
    }
    else
    {
        if (u_shadow_alpha.x > 0.0)
        {
            highp vec2 param_1 = v_texcoord0;
            highp vec2 param_2 = BaseCoord;
            highp vec2 ShadowCoord = GetShadowCoord(param_1, param_2);
            highp vec2 _408;
            if (!TATE)
            {
                _408 = ShadowCoord;
            }
            else
            {
                _408 = ShadowCoord.yx;
            }
            ShadowCoord = _408;
            highp vec4 ShadowColor = texture(MaskTexture, ShadowCoord);
            highp vec3 ShadowMaskColor = mix(vec3(1.0), ShadowColor.xyz, u_shadow_alpha.xxx);
            highp vec4 _431 = BaseColor;
            highp vec3 _433 = _431.xyz * ShadowMaskColor;
            BaseColor.x = _433.x;
            BaseColor.y = _433.y;
            BaseColor.z = _433.z;
        }
        highp vec4 _446 = BaseColor;
        highp vec3 _449 = u_floor.xyz + ((vec3(1.0) - u_floor.xyz) * _446.xyz);
        BaseColor.x = _449.x;
        BaseColor.y = _449.y;
        BaseColor.z = _449.z;
        BaseColor.x = pow(BaseColor.x, u_power.x);
        BaseColor.y = pow(BaseColor.y, u_power.y);
        BaseColor.z = pow(BaseColor.z, u_power.z);
        if (u_humbar_alpha.x > 0.0)
        {
            highp float HumTimeStep = fract(u_time.x * u_humbar_hertz_rate.x);
            highp float HumBrightness = 1.0 - (fract(BaseCoord.y + HumTimeStep) * u_humbar_alpha.x);
            highp vec4 _497 = BaseColor;
            highp vec3 _499 = _497.xyz * HumBrightness;
            BaseColor.x = _499.x;
            BaseColor.y = _499.y;
            BaseColor.z = _499.z;
        }
        FragColor = vec4(BaseColor.xyz * vec3(1.0), BaseColor.w);
    }
}

