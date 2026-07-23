#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp float DOTMASK_STRENGTH;
    highp float maskDark;
    highp float maskLight;
    highp float shadowMask;
    highp float bgr;
    highp float maskl;
    highp float maskh;
    highp float gl;
    highp float ntsc;
    highp float TEMP;
    highp float size;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float gammaout;
    highp float warpX;
    highp float warpY;
    highp float vignette;
    highp float vign;
    highp float corners;
    highp float beam1;
    highp float beam2;
    highp float scanline1;
    highp float scanline2;
    highp float interlace;
    highp float progress;
    highp float boost1;
    highp float boost2;
    highp float sat;
    highp float flick;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp mat3 sRGB_to_NTSC;

highp vec2 Warp(inout highp vec2 pos)
{
    pos = (pos * 2.0) - vec2(1.0);
    pos *= vec2(1.0 + ((pos.y * pos.y) * params.warpX), 1.0 + ((pos.x * pos.x) * params.warpY));
    return (pos * 0.5) + vec2(0.5);
}

highp float sinc(highp float x)
{
    return sin(x * 3.1415920257568359375) / (x * 3.1415920257568359375);
}

highp float lanczosWeight(highp float n, highp float N)
{
    highp float _561;
    if (n == 0.0)
    {
        _561 = 1.0;
    }
    else
    {
        highp float _569;
        if (abs(n) < N)
        {
            highp float param = n;
            highp float param_1 = n / N;
            _569 = sinc(param) * sinc(param_1);
        }
        else
        {
            _569 = 0.0;
        }
        _561 = _569;
    }
    return _561;
}

highp vec3 Lanczos(highp vec2 uv, highp vec2 InvResolution)
{
    highp vec2 center = (floor(uv * params.SourceSize.xy) + vec2(0.5)) * InvResolution;
    highp vec2 offset = fract(uv * params.SourceSize.xy) - vec2(0.5);
    highp vec3 col = vec3(0.0);
    highp float weight = 0.0;
    highp vec3 localMin = vec3(10000000.0);
    highp vec3 localMax = vec3(-10000000.0);
    for (highp float x = -2.0; x < 3.0; x += 1.0)
    {
        for (highp float y = -1.0; y < 2.0; y += 1.0)
        {
            highp vec3 smpl = texture(Source, center + (vec2(x, y) * InvResolution)).xyz;
            localMin = min(localMin, smpl);
            localMax = max(localMax, smpl);
            highp float param = x - offset.x;
            highp float param_1 = 2.0;
            highp float wx = lanczosWeight(param, param_1);
            highp float param_2 = y - offset.y;
            highp float param_3 = 1.0;
            highp float wy = lanczosWeight(param_2, param_3);
            highp float w = wx * wy;
            col += (smpl * w);
            weight += w;
        }
    }
    col /= vec3(weight);
    col = clamp(col, localMin, localMax);
    return col;
}

highp vec3 glow(highp vec2 pos)
{
    highp vec3 col = vec3(0.0);
    highp float x = params.SourceSize.z;
    highp float y = params.SourceSize.w;
    highp float sum = 0.0;
    for (highp float x_1 = -2.0; x_1 < 3.0; x_1 += 1.0)
    {
        for (highp float y_1 = -2.0; y_1 < 3.0; y_1 += 1.0)
        {
            highp float wy = exp(((-0.4000000059604644775390625) * y_1) * y_1);
            highp float wx = exp(((-0.1500000059604644775390625) * x_1) * x_1);
            highp float w = wx + wy;
            col += (texture(Source, pos + (vec2(x_1, y_1) * params.SourceSize.zw)).xyz * w);
            sum += w;
        }
    }
    col /= vec3(sum);
    return (col * col) * global.gl;
}

highp float saturate(highp float v)
{
    return clamp(v, 0.0, 1.0);
}

highp vec3 ColorTemp(inout highp float temperatureInKelvins)
{
    temperatureInKelvins = clamp(temperatureInKelvins, 1000.0, 40000.0) / 100.0;
    highp vec3 retColor;
    if (temperatureInKelvins <= 66.0)
    {
        retColor.x = 1.0;
        highp float param = (0.390081584453582763671875 * log(temperatureInKelvins)) - 0.6318414211273193359375;
        retColor.y = saturate(param);
    }
    else
    {
        highp float t = temperatureInKelvins - 60.0;
        highp float param_1 = 1.29293620586395263671875 * pow(t, -0.133204758167266845703125);
        retColor.x = saturate(param_1);
        highp float param_2 = 1.129890918731689453125 * pow(t, -0.075514845550060272216796875);
        retColor.y = saturate(param_2);
    }
    if (temperatureInKelvins >= 66.0)
    {
        retColor.z = 1.0;
    }
    else
    {
        if (temperatureInKelvins <= 19.0)
        {
            retColor.z = 0.0;
        }
        else
        {
            highp float param_3 = (0.54320681095123291015625 * log(temperatureInKelvins - 10.0)) - 1.19625413417816162109375;
            retColor.z = saturate(param_3);
        }
    }
    return retColor;
}

highp float sw(highp float y, highp float l)
{
    highp float scan = mix(params.beam1, params.beam2, y);
    highp float tmp = mix(params.scanline1, params.scanline2, l);
    highp float ex = y * tmp;
    return exp2(((-scan) * ex) * ex);
}

highp vec3 Mask(inout highp vec2 pos)
{
    highp vec3 mask = vec3(global.maskDark, global.maskDark, global.maskDark);
    if (global.shadowMask == 0.0)
    {
        highp float mask_1 = 1.0 - global.DOTMASK_STRENGTH;
        highp vec3 dotMaskWeights = mix(vec3(1.0, mask_1, 1.0), vec3(mask_1, 1.0, mask_1), vec3(floor(mod((((vTexCoord.x * params.SourceSize.x) * params.OutputSize.x) / global.size) / params.SourceSize.x, 2.0))));
        return dotMaskWeights;
    }
    else
    {
        if (global.shadowMask == 1.0)
        {
            highp float line = global.maskLight;
            highp float odd = 0.0;
            if (fract(pos.x / 6.0) < 0.5)
            {
                odd = 1.0;
            }
            if (fract((pos.y + odd) / 2.0) < 0.5)
            {
                line = global.maskDark;
            }
            pos.x = fract(pos.x / 3.0);
            if (pos.x < 0.333000004291534423828125)
            {
                highp float _183;
                if (global.bgr == 1.0)
                {
                    mask.z = global.maskLight;
                    _183 = global.maskLight;
                }
                else
                {
                    mask.x = global.maskLight;
                    _183 = global.maskLight;
                }
            }
            else
            {
                if (pos.x < 0.66600000858306884765625)
                {
                    mask.y = global.maskLight;
                }
                else
                {
                    highp float _208;
                    if (global.bgr == 1.0)
                    {
                        mask.x = global.maskLight;
                        _208 = global.maskLight;
                    }
                    else
                    {
                        mask.z = global.maskLight;
                        _208 = global.maskLight;
                    }
                }
            }
            mask *= line;
        }
        else
        {
            if (global.shadowMask == 2.0)
            {
                pos.x = fract(pos.x / 3.0);
                if (pos.x < 0.333000004291534423828125)
                {
                    highp float _240;
                    if (global.bgr == 1.0)
                    {
                        mask.z = global.maskLight;
                        _240 = global.maskLight;
                    }
                    else
                    {
                        mask.x = global.maskLight;
                        _240 = global.maskLight;
                    }
                }
                else
                {
                    if (pos.x < 0.66600000858306884765625)
                    {
                        mask.y = global.maskLight;
                    }
                    else
                    {
                        highp float _263;
                        if (global.bgr == 1.0)
                        {
                            mask.x = global.maskLight;
                            _263 = global.maskLight;
                        }
                        else
                        {
                            mask.z = global.maskLight;
                            _263 = global.maskLight;
                        }
                    }
                }
            }
            else
            {
                if (global.shadowMask == 3.0)
                {
                    pos.x += (pos.y * 3.0);
                    pos.x = fract(pos.x / 6.0);
                    if (pos.x < 0.333000004291534423828125)
                    {
                        highp float _299;
                        if (global.bgr == 1.0)
                        {
                            mask.z = global.maskLight;
                            _299 = global.maskLight;
                        }
                        else
                        {
                            mask.x = global.maskLight;
                            _299 = global.maskLight;
                        }
                    }
                    else
                    {
                        if (pos.x < 0.66600000858306884765625)
                        {
                            mask.y = global.maskLight;
                        }
                        else
                        {
                            highp float _322;
                            if (global.bgr == 1.0)
                            {
                                mask.x = global.maskLight;
                                _322 = global.maskLight;
                            }
                            else
                            {
                                mask.z = global.maskLight;
                                _322 = global.maskLight;
                            }
                        }
                    }
                }
                else
                {
                    if (global.shadowMask == 4.0)
                    {
                        pos = floor(pos * vec2(1.0, 0.5));
                        pos.x += (pos.y * 3.0);
                        pos.x = fract(pos.x / 6.0);
                        if (pos.x < 0.333000004291534423828125)
                        {
                            highp float _363;
                            if (global.bgr == 1.0)
                            {
                                mask.z = global.maskLight;
                                _363 = global.maskLight;
                            }
                            else
                            {
                                mask.x = global.maskLight;
                                _363 = global.maskLight;
                            }
                        }
                        else
                        {
                            if (pos.x < 0.66600000858306884765625)
                            {
                                mask.y = global.maskLight;
                            }
                            else
                            {
                                highp float _386;
                                if (global.bgr == 1.0)
                                {
                                    mask.x = global.maskLight;
                                    _386 = global.maskLight;
                                }
                                else
                                {
                                    mask.z = global.maskLight;
                                    _386 = global.maskLight;
                                }
                            }
                        }
                    }
                    else
                    {
                        if (global.shadowMask == 5.0)
                        {
                            highp float MaskR = (sin(((((params.OutputSize.x * vTexCoord.x) * 3.1415920257568359375) * 1.0) + 0.0) + (((vTexCoord.y * params.OutputSize.y) * 3.1415920257568359375) * 0.5)) * 0.5) + 0.5;
                            highp float MaskG = (sin(((((params.OutputSize.x * vTexCoord.x) * 3.1415920257568359375) * 1.0) + 4.18877887725830078125) + (((vTexCoord.y * params.OutputSize.y) * 3.1415920257568359375) * 0.5)) * 0.5) + 0.5;
                            highp float MaskB = (sin(((((params.OutputSize.x * vTexCoord.x) * 3.1415920257568359375) * 1.0) + 2.09440517425537109375) + (((vTexCoord.y * params.OutputSize.y) * 3.1415920257568359375) * 0.5)) * 0.5) + 0.5;
                            highp vec3 _469;
                            highp vec3 Mask_1;
                            if (global.bgr == 1.0)
                            {
                                highp vec3 _476 = vec3(MaskB, MaskG, MaskR);
                                Mask_1 = _476;
                                _469 = _476;
                            }
                            else
                            {
                                highp vec3 _481 = vec3(MaskR, MaskG, MaskB);
                                Mask_1 = _481;
                                _469 = _481;
                            }
                            Mask_1 = min(Mask_1 * 2.0, vec3(1.0));
                            return Mask_1;
                        }
                        else
                        {
                            if (global.shadowMask == 6.0)
                            {
                                highp float line_1 = global.maskLight;
                                highp float odd_1 = 0.0;
                                if (fract(pos.x / 4.0) < 0.5)
                                {
                                    odd_1 = 1.0;
                                }
                                if (fract((pos.y + odd_1) / 2.0) < 0.5)
                                {
                                    line_1 = global.maskDark;
                                }
                                pos.x = fract(pos.x / 2.0);
                                if (pos.x < 0.5)
                                {
                                    highp vec2 _528 = vec2(global.maskLight);
                                    mask.x = _528.x;
                                    mask.z = _528.y;
                                }
                                else
                                {
                                    mask.y = global.maskLight;
                                }
                                mask *= line_1;
                            }
                            else
                            {
                                if (global.shadowMask == (-1.0))
                                {
                                    mask = vec3(1.0);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    return mask;
}

highp mat3 vignet()
{
    highp vec2 vpos = vTexCoord;
    vpos *= (vec2(1.0) - vpos);
    highp float vig = (vpos.x * vpos.y) * 50.0;
    vig = min(pow(vig, params.vign), 1.0);
    if (params.vignette == 0.0)
    {
        vig = 1.0;
    }
    return mat3(vec3(vig, 0.0, 0.0), vec3(0.0, vig, 0.0), vec3(0.0, 0.0, vig));
}

void main()
{
    sRGB_to_NTSC = mat3(vec3(1.01429998874664306640625, -0.0164999999105930328369140625, 0.03070000000298023223876953125), vec3(0.07230000197887420654296875, 0.91250002384185791015625, 0.01730000041425228118896484375), vec3(0.01750000007450580596923828125, -0.041900001466274261474609375, 1.1101000308990478515625));
    highp vec2 param = vTexCoord;
    highp vec2 _950 = Warp(param);
    highp vec2 pos = _950;
    highp vec2 uv = pos * vec2(0.5, 2.0);
    highp vec2 InvResolution = params.SourceSize.zw;
    highp float f = fract(0.5 + (pos.y * params.SourceSize.y));
    highp float f2 = fract(pos.y * params.SourceSize.y);
    bool _977 = params.OriginalSize.y > 400.0;
    bool _984;
    if (_977)
    {
        _984 = params.interlace == 1.0;
    }
    else
    {
        _984 = _977;
    }
    if (_984)
    {
        f = fract(0.5 + ((pos.y * params.SourceSize.y) / 2.0));
        f2 = fract(((pos.y - 0.5) * params.SourceSize.y) / 2.0);
        highp float _1010;
        if (sin(float(params.FrameCount) * 2.0) > 0.0)
        {
            highp float _1013 = f;
            f = _1013;
            _1010 = _1013;
        }
        else
        {
            f = f2;
            _1010 = f2;
        }
    }
    bool _1018 = params.OriginalSize.y > 400.0;
    bool _1024;
    if (_1018)
    {
        _1024 = params.interlace == 0.0;
    }
    else
    {
        _1024 = _1018;
    }
    bool _1031;
    if (_1024)
    {
        _1031 = params.progress == 1.0;
    }
    else
    {
        _1031 = _1024;
    }
    if (_1031)
    {
        f = fract(0.5 + ((pos.y * params.SourceSize.y) / 2.0));
    }
    highp vec2 param_1 = pos;
    highp vec2 param_2 = InvResolution;
    highp vec3 res = Lanczos(param_1, param_2);
    highp float lumsat = dot(vec3(0.300000011920928955078125, 0.60000002384185791015625, 0.100000001490116119384765625), res);
    res = mix(vec3(lumsat), res, vec3(params.sat));
    if (global.ntsc == 1.0)
    {
        res = sRGB_to_NTSC * res;
    }
    res = clamp(res, vec3(0.0), vec3(1.0));
    highp vec2 param_3 = pos;
    res += glow(param_3);
    highp float param_4 = global.TEMP;
    highp vec3 _1082 = ColorTemp(param_4);
    res *= _1082;
    highp float lumscan = max(max(res.x, res.y), res.z);
    highp float param_5 = f;
    highp float param_6 = lumscan;
    highp float param_7 = abs(1.0 - f);
    highp float param_8 = lumscan;
    res = (res * sw(param_5, param_6)) + (res * sw(param_7, param_8));
    highp float msk = mix(global.maskl, global.maskh, lumscan);
    highp vec2 param_9 = floor(((vTexCoord * params.OutputSize.xy) / vec2(global.size)) + vec2(0.5));
    highp vec3 _1131 = Mask(param_9);
    res *= mix(vec3(1.0), _1131, vec3(msk));
    res *= mix(params.boost1, params.boost2, lumsat);
    res = pow(res, vec3(1.0 / params.gammaout));
    res *= vignet();
    res += vec3((sin(float(params.FrameCount) * 2.0) * params.flick) / 1000.0);
    highp vec2 corn = min(pos, vec2(1.0) - pos);
    corn.x = 9.9999997473787516355514526367188e-05 / corn.x;
    bool _1182 = params.corners == 1.0;
    bool _1190;
    if (_1182)
    {
        _1190 = corn.y <= corn.x;
    }
    else
    {
        _1190 = _1182;
    }
    bool _1197;
    if (!_1190)
    {
        _1197 = corn.x < 9.9999997473787516355514526367188e-05;
    }
    else
    {
        _1197 = _1190;
    }
    if (_1197)
    {
        res = vec3(0.0);
    }
    FragColor = vec4(res, 1.0);
}

