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
highp vec4 u_distortion;
highp vec4 u_cubic_distortion;
highp vec4 u_distort_corner;
highp vec4 u_round_corner;
highp vec4 u_smooth_border;
highp vec4 u_vignetting;
highp vec4 u_reflection;

highp vec2 GetDistortedCoords(inout highp vec2 centerCoord, highp float amount, highp float amountCube)
{
    highp float k = amount;
    highp float kcube = amountCube;
    highp float r2 = (centerCoord.x * centerCoord.x) + (centerCoord.y * centerCoord.y);
    highp float _445;
    if (kcube == 0.0)
    {
        _445 = 1.0 + (r2 * k);
    }
    else
    {
        _445 = 1.0 + (r2 * (k + (kcube * sqrt(r2))));
    }
    highp float f = _445;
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
    highp vec2 _487 = GetDistortedCoords(param, param_1, param_2);
    coord = _487;
    coord += vec2(0.5);
    return coord;
}

highp float rand(highp vec2 seed)
{
    highp vec2 i = vec2(23.1406917572021484375, 2.6651442050933837890625);
    return fract(cos(dot(seed, i)) * 123456.0);
}

highp float _noise(highp vec2 p)
{
    highp vec2 ip = floor(p);
    highp vec2 u = fract(p);
    u = (u * u) * (vec2(3.0) - (u * 2.0));
    highp vec2 param = ip;
    highp vec2 param_1 = ip + vec2(1.0, 0.0);
    highp vec2 param_2 = ip + vec2(0.0, 1.0);
    highp vec2 param_3 = ip + vec2(1.0);
    highp float res = mix(mix(rand(param), rand(param_1), u.x), mix(rand(param_2), rand(param_3), u.x), u.y);
    return res * res;
}

highp vec2 noisecoord(highp vec2 coord)
{
    highp vec2 param = sin(gl_FragCoord.xy) * mod(float(params.FrameCount + 873u), 3061.0);
    highp float offset_x = _noise(param);
    highp vec2 param_1 = cos(gl_FragCoord.yx) * mod(float(params.FrameCount + 2157u), 8703.0);
    highp float offset_y = _noise(param_1);
    return coord + ((vec2(offset_x, offset_y) * 0.001000000047497451305389404296875) * global.noise_amt);
}

highp vec2 GetQuadCoords(inout highp vec2 coord, highp vec2 scale, highp float distortionAmount, highp float cubicDistortionAmount)
{
    coord -= vec2(0.5);
    coord *= scale;
    highp vec2 param = coord;
    highp float param_1 = distortionAmount;
    highp float param_2 = cubicDistortionAmount;
    highp vec2 _506 = GetDistortedCoords(param, param_1, param_2);
    coord = _506;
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
    highp vec2 _315;
    if (u_swap_xy.x > 0.0)
    {
        _315 = vec2(1.0, u_quad_dims.x / u_quad_dims.y);
    }
    else
    {
        _315 = vec2(1.0, u_quad_dims.y / u_quad_dims.x);
    }
    highp vec2 CanvasRatio = _315;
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

highp float GetNoiseFactor(highp float n, highp float random)
{
    return 1.0 + (random * max(0.0, 0.25 * pow(2.71828174591064453125, (-8.0) * n)));
}

highp float roundBox(highp vec2 p, highp vec2 b, highp float r)
{
    return length(max((abs(p) - b) + vec2(r), vec2(0.0))) - r;
}

highp float GetBoundsFactor(highp vec2 coord, highp vec2 bounds, highp float radiusAmount, inout highp float smoothAmount)
{
    smoothAmount = min(smoothAmount, radiusAmount);
    highp float range = min(bounds.x, bounds.y);
    highp float _377;
    if (range > 0.0)
    {
        _377 = 1.0 / range;
    }
    else
    {
        _377 = 0.0;
    }
    highp float amountMinimum = _377;
    highp float radius = range * max(radiusAmount, amountMinimum);
    highp float smooth_val = 1.0 / (range * max(smoothAmount, amountMinimum * 2.0));
    highp vec2 param = bounds * (coord * 2.0);
    highp vec2 param_1 = bounds;
    highp float param_2 = radius;
    highp float box = roundBox(param, param_1, param_2);
    box *= smooth_val;
    box += (1.0 - pow(smooth_val * 0.5, 0.5));
    highp float border = smoothstep(1.0, 0.0, box);
    return clamp(border, 0.0, 1.0);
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
    u_distortion = vec4(global.distortion_amount);
    u_cubic_distortion = vec4(global.cubic_distortion_amount);
    u_distort_corner = vec4(global.distort_corner_amount);
    u_round_corner = vec4(global.round_corner_amount);
    u_smooth_border = vec4(global.smooth_border_amount);
    u_vignetting = vec4(global.vignette_amount);
    u_reflection = vec4(global.reflection_amount);
    if (!Distortion)
    {
        FragColor = texture(Source, v_texcoord0);
    }
    else
    {
        highp float distortionAmount = u_distortion.x;
        highp float _624;
        if (u_cubic_distortion.x > 0.0)
        {
            _624 = u_cubic_distortion.x * 1.10000002384185791015625;
        }
        else
        {
            _624 = u_cubic_distortion.x * 1.2000000476837158203125;
        }
        highp float cubicDistortionAmount = _624;
        highp float distortCornerAmount = max(u_distort_corner.x, u_distortion.x + u_cubic_distortion.x);
        highp float roundCornerAmount = u_round_corner.x * 0.5;
        highp float smoothBorderAmount = u_smooth_border.x * 0.5;
        highp vec2 TexelDims = vec2(1.0 / u_target_dims.x, 1.0 / u_target_dims.y);
        highp vec2 BaseTargetDims = u_target_dims.xy / u_target_scale.xy;
        highp vec2 _671;
        if (u_swap_xy.x > 0.0)
        {
            _671 = BaseTargetDims.yx;
        }
        else
        {
            _671 = BaseTargetDims;
        }
        BaseTargetDims = _671;
        bool _682 = u_screen_count.x > 0.0;
        bool _688;
        if (_682)
        {
            _688 = u_screen_count.x < 2.0;
        }
        else
        {
            _688 = _682;
        }
        highp vec2 _689;
        if (_688)
        {
            _689 = BaseTargetDims / u_quad_dims.xy;
        }
        else
        {
            _689 = vec2(1.0);
        }
        highp vec2 BaseTargetQuadScale = _689;
        highp vec2 param = v_texcoord0;
        highp float param_1 = distortionAmount;
        highp float param_2 = cubicDistortionAmount;
        highp vec2 _705 = GetTextureCoords(param, param_1, param_2);
        highp vec2 BaseCoord = _705;
        highp vec2 param_3 = BaseCoord;
        BaseCoord = noisecoord(param_3);
        highp vec2 param_4 = v_texcoord0;
        highp vec2 param_5 = BaseTargetQuadScale;
        highp float param_6 = distortCornerAmount;
        highp float param_7 = 0.0;
        highp vec2 _717 = GetQuadCoords(param_4, param_5, param_6, param_7);
        highp vec2 QuadCoord = _717;
        highp vec4 BaseColor = texture(Source, BaseCoord);
        bool _728 = BaseCoord.x > (1.0 + TexelDims.x);
        bool _738;
        if (!_728)
        {
            _738 = BaseCoord.y > (1.0 + TexelDims.y);
        }
        else
        {
            _738 = _728;
        }
        bool _748;
        if (!_738)
        {
            _748 = BaseCoord.x < (0.0 - TexelDims.x);
        }
        else
        {
            _748 = _738;
        }
        bool _758;
        if (!_748)
        {
            _758 = BaseCoord.y < (0.0 - TexelDims.y);
        }
        else
        {
            _758 = _748;
        }
        if (_758)
        {
            FragColor = vec4(0.0);
        }
        else
        {
            highp vec2 VignetteCoord = QuadCoord;
            highp vec2 param_8 = VignetteCoord;
            highp float param_9 = u_vignetting.x;
            highp float VignetteFactor = GetVignetteFactor(param_8, param_9);
            highp vec4 _774 = BaseColor;
            highp vec3 _776 = _774.xyz * VignetteFactor;
            BaseColor.x = _776.x;
            BaseColor.y = _776.y;
            BaseColor.z = _776.z;
            highp vec4 LightColor = vec4(1.0, 0.89999997615814208984375, 0.800000011920928955078125, 1.0);
            highp vec2 SpotCoord = QuadCoord;
            highp vec2 NoiseCoord = QuadCoord;
            highp vec2 param_10 = SpotCoord;
            highp float param_11 = u_reflection.x;
            highp float SpotAddend = GetSpotAddend(param_10, param_11);
            highp vec2 param_12 = NoiseCoord;
            highp float param_13 = SpotAddend;
            highp float param_14 = rand(param_12);
            highp float NoiseFactor = GetNoiseFactor(param_13, param_14);
            BaseColor += (LightColor * (SpotAddend * NoiseFactor));
            highp vec2 RoundCornerCoord = QuadCoord;
            bool _819 = u_screen_count.x > 0.0;
            bool _825;
            if (_819)
            {
                _825 = u_screen_count.x < 2.0;
            }
            else
            {
                _825 = _819;
            }
            highp vec2 _826;
            if (_825)
            {
                _826 = u_quad_dims.xy;
            }
            else
            {
                _826 = BaseTargetDims;
            }
            highp vec2 RoundCornerBounds = _826;
            highp vec2 _837;
            if (u_swap_xy.x > 0.0)
            {
                _837 = RoundCornerBounds.yx;
            }
            else
            {
                _837 = RoundCornerBounds;
            }
            RoundCornerBounds = _837;
            highp vec2 param_15 = RoundCornerCoord;
            highp vec2 param_16 = RoundCornerBounds;
            highp float param_17 = roundCornerAmount;
            highp float param_18 = smoothBorderAmount;
            highp float _854 = GetBoundsFactor(param_15, param_16, param_17, param_18);
            highp float roundCornerFactor = _854;
            highp vec4 _856 = BaseColor;
            highp vec3 _858 = _856.xyz * roundCornerFactor;
            BaseColor.x = _858.x;
            BaseColor.y = _858.y;
            BaseColor.z = _858.z;
            FragColor = BaseColor;
        }
    }
}

