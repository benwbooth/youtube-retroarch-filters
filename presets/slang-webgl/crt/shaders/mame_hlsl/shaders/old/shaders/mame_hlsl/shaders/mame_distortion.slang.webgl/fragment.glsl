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
highp float DistortionAmount;
highp float CubicDistortionAmount;
highp float DistortCornerAmount;
highp float RoundCornerAmount;
highp float SmoothBorderAmount;
highp float VignettingAmount;
highp float ReflectionAmount;
highp vec3 LightReflectionColor;
highp vec2 QuadDims;
highp vec2 TargetDims;
highp float TargetScale;

highp vec2 GetDistortedCoords(inout highp vec2 centerCoord, highp float amount, highp float amountCube)
{
    highp float k = amount;
    highp float kcube = amountCube;
    highp float r2 = (centerCoord.x * centerCoord.x) + (centerCoord.y * centerCoord.y);
    highp float _401;
    if (kcube == 0.0)
    {
        _401 = 1.0 + (r2 * k);
    }
    else
    {
        _401 = 1.0 + (r2 * (k + (kcube * sqrt(r2))));
    }
    highp float f = _401;
    f /= ((1.0 + (amount * 0.25)) + (amountCube * 0.125));
    centerCoord *= f;
    return centerCoord;
}

highp vec2 GetTextureCoords(inout highp vec2 coord, highp float distortionAmount, highp float cubicDistortionAmount)
{
    coord -= vec2(0.5);
    highp vec2 param = coord;
    highp float param_1 = distortionAmount;
    highp float param_2 = cubicDistortionAmount;
    highp vec2 _443 = GetDistortedCoords(param, param_1, param_2);
    coord = _443;
    coord += vec2(0.5);
    return coord;
}

highp vec2 GetQuadCoords(inout highp vec2 coord, highp vec2 scale, highp float distortionAmount, highp float cubicDistortionAmount)
{
    coord -= vec2(0.5);
    coord *= scale;
    highp vec2 param = coord;
    highp float param_1 = distortionAmount;
    highp float param_2 = cubicDistortionAmount;
    highp vec2 _462 = GetDistortedCoords(param, param_1, param_2);
    coord = _462;
    return coord;
}

highp float GetVignetteFactor(highp vec2 coord, highp float amount)
{
    highp vec2 VignetteCoord = coord;
    highp float VignetteLength = length(VignetteCoord);
    highp float VignetteBlur = (amount * 0.75) + 0.25;
    highp float VignetteRadius = 1.0 - (amount * 0.25);
    highp float Vignette = smoothstep(VignetteRadius, VignetteRadius - VignetteBlur, VignetteLength);
    return clamp(Vignette, 0.0, 1.0);
}

highp float normalizedSigmoid(highp float n, highp float k)
{
    return (n - (n * k)) / ((k - ((abs(n) * 2.0) * k)) + 1.0);
}

highp float GetSpotAddend(highp vec2 coord, highp float amount)
{
    highp vec2 SpotCoord = coord;
    highp vec2 spotOffset = vec2(-0.25, 0.25);
    highp vec2 _278;
    if (SwapXY)
    {
        _278 = vec2(1.0, QuadDims.x / QuadDims.y);
    }
    else
    {
        _278 = vec2(1.0, QuadDims.y / QuadDims.x);
    }
    highp vec2 CanvasRatio = _278;
    SpotCoord += spotOffset;
    SpotCoord *= CanvasRatio;
    highp float SpotBlur = amount;
    highp float SpotRadius = amount * 0.75;
    highp float Spot = smoothstep(SpotRadius, SpotRadius - SpotBlur, length(SpotCoord));
    highp float param = Spot;
    highp float param_1 = 0.75;
    highp float SigmoidSpot = amount * normalizedSigmoid(param, param_1);
    SigmoidSpot *= 2.0;
    return clamp(SigmoidSpot, 0.0, 1.0);
}

highp float random(highp vec2 seed)
{
    highp vec2 i = vec2(23.1406917572021484375, 2.6651442050933837890625);
    return fract(cos(dot(seed, i)) * 123456.0);
}

highp float GetNoiseFactor(highp vec3 n, highp float random_1)
{
    return 1.0 + (random_1 * max(0.0, 0.25 * pow(2.71828174591064453125, (-8.0) * n.x)));
}

highp float roundBox(highp vec2 p, highp vec2 b, highp float r)
{
    return length(max((abs(p) - b) + vec2(r), vec2(0.0))) - r;
}

highp float GetBoundsFactor(highp vec2 coord, highp vec2 bounds, highp float radiusAmount, inout highp float smoothAmount)
{
    smoothAmount = min(smoothAmount, radiusAmount);
    highp float range = min(bounds.x, bounds.y);
    highp float amountMinimum = 1.0 / range;
    highp float radius = range * max(radiusAmount, amountMinimum);
    highp float smooth_ = 1.0 / (range * max(smoothAmount, amountMinimum * 2.0));
    highp vec2 param = bounds * (coord * 2.0);
    highp vec2 param_1 = bounds;
    highp float param_2 = radius;
    highp float box = roundBox(param, param_1, param_2);
    box *= smooth_;
    box += (1.0 - pow(smooth_ * 0.5, 0.5));
    highp float border = smoothstep(1.0, 0.0, box);
    return clamp(border, 0.0, 1.0);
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
    DistortionAmount = global.distortion_amount;
    CubicDistortionAmount = global.cubic_distortion_amount;
    DistortCornerAmount = global.distort_corner_amount;
    RoundCornerAmount = global.round_corner_amount;
    SmoothBorderAmount = global.smooth_border_amount;
    VignettingAmount = global.vignette_amount;
    ReflectionAmount = global.reflection_amount;
    LightReflectionColor = vec3(global.reflection_col_r, global.reflection_col_g, global.reflection_col_b);
    QuadDims = params.OutputSize.xy;
    TargetDims = params.FinalViewportSize.xy;
    TargetScale = 1.0;
    if (!Distortion)
    {
        FragColor = texture(Source, vTexCoord);
        return;
    }
    else
    {
        highp float distortionAmount = DistortionAmount;
        highp float _488;
        if (CubicDistortionAmount > 0.0)
        {
            _488 = CubicDistortionAmount * 1.10000002384185791015625;
        }
        else
        {
            _488 = CubicDistortionAmount * 1.2000000476837158203125;
        }
        highp float cubicDistortionAmount = _488;
        highp float distortCornerAmount = max(DistortCornerAmount, DistortionAmount + CubicDistortionAmount);
        highp float roundCornerAmount = RoundCornerAmount * 0.5;
        highp float smoothBorderAmount = SmoothBorderAmount * 0.5;
        highp vec2 TexelDims = vec2(1.0) / TargetDims;
        highp vec2 BaseTargetDims = TargetDims / vec2(TargetScale);
        highp vec2 _521;
        if (SwapXY)
        {
            _521 = BaseTargetDims.yx;
        }
        else
        {
            _521 = BaseTargetDims;
        }
        BaseTargetDims = _521;
        highp vec2 _531;
        if (true)
        {
            _531 = BaseTargetDims / QuadDims;
        }
        else
        {
            _531 = vec2(1.0);
        }
        highp vec2 BaseTargetQuadScale = _531;
        highp vec2 param = vTexCoord;
        highp float param_1 = distortionAmount;
        highp float param_2 = cubicDistortionAmount;
        highp vec2 _547 = GetTextureCoords(param, param_1, param_2);
        highp vec2 BaseCoord = _547;
        highp vec2 param_3 = vTexCoord;
        highp vec2 param_4 = BaseTargetQuadScale;
        highp float param_5 = distortCornerAmount;
        highp float param_6 = 0.0;
        highp vec2 _556 = GetQuadCoords(param_3, param_4, param_5, param_6);
        highp vec2 QuadCoord = _556;
        highp vec4 BaseColor = texture(Source, BaseCoord);
        BaseColor.w = 1.0;
        highp vec2 VignetteCoord = QuadCoord;
        highp vec2 param_7 = VignetteCoord;
        highp float param_8 = VignettingAmount;
        highp float VignetteFactor = GetVignetteFactor(param_7, param_8);
        highp vec4 _573 = BaseColor;
        highp vec3 _575 = _573.xyz * VignetteFactor;
        BaseColor.x = _575.x;
        BaseColor.y = _575.y;
        BaseColor.z = _575.z;
        highp vec2 SpotCoord = QuadCoord;
        highp vec2 param_9 = SpotCoord;
        highp float param_10 = ReflectionAmount;
        highp vec3 SpotAddend = LightReflectionColor * GetSpotAddend(param_9, param_10);
        highp vec2 param_11 = SpotCoord;
        highp vec3 param_12 = SpotAddend;
        highp float param_13 = random(param_11);
        highp vec4 _602 = BaseColor;
        highp vec3 _604 = _602.xyz + (SpotAddend * GetNoiseFactor(param_12, param_13));
        BaseColor.x = _604.x;
        BaseColor.y = _604.y;
        BaseColor.z = _604.z;
        highp vec2 RoundCornerCoord = QuadCoord;
        bvec2 _617 = bvec2(true);
        highp vec2 RoundCornerBounds = vec2(_617.x ? QuadDims.x : BaseTargetDims.x, _617.y ? QuadDims.y : BaseTargetDims.y);
        highp vec2 _620;
        if (SwapXY)
        {
            _620 = RoundCornerBounds.yx;
        }
        else
        {
            _620 = RoundCornerBounds;
        }
        RoundCornerBounds = _620;
        highp vec2 param_14 = RoundCornerCoord;
        highp vec2 param_15 = RoundCornerBounds;
        highp float param_16 = roundCornerAmount;
        highp float param_17 = smoothBorderAmount;
        highp float _637 = GetBoundsFactor(param_14, param_15, param_16, param_17);
        highp float roundCornerFactor = _637;
        highp vec4 _639 = BaseColor;
        highp vec3 _641 = _639.xyz * roundCornerFactor;
        BaseColor.x = _641.x;
        BaseColor.y = _641.y;
        BaseColor.z = _641.z;
        FragColor = BaseColor;
    }
}

