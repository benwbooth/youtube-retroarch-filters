#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp vec4 CRTPassSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    highp float BLOOM_STRENGTH;
    highp float OUTPUT_GAMMA;
    highp float CURVATURE;
    highp float warpX;
    highp float warpY;
    highp float shadowMask;
    highp float maskDark;
    highp float maskLight;
    highp float cornersize;
    highp float cornersmooth;
    highp float noise_amt;
};

uniform Push params;

uniform highp sampler2D CRTPass;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp vec2 Distortion;

highp float rand(highp vec2 n)
{
    return fract(sin(dot(n, vec2(12.98980045318603515625, 4.141399860382080078125))) * 43758.546875);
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

highp vec2 Warp(highp vec2 texCoord)
{
    highp vec2 param = sin(gl_FragCoord.xy) * mod(float(global.FrameCount), 361.0);
    highp float offset_x = _noise(param);
    highp vec2 param_1 = cos(gl_FragCoord.yx) * mod(float(global.FrameCount), 873.0);
    highp float offset_y = _noise(param_1);
    highp vec2 noisecoord = texCoord + ((vec2(offset_x, offset_y) * 0.001000000047497451305389404296875) * params.noise_amt);
    highp vec2 curvedCoords = (noisecoord * 2.0) - vec2(1.0);
    highp float curvedCoordsDistance = sqrt((curvedCoords.x * curvedCoords.x) + (curvedCoords.y * curvedCoords.y));
    curvedCoords /= vec2(curvedCoordsDistance);
    curvedCoords *= (vec2(1.0) - pow(vec2(1.0 - (curvedCoordsDistance / 1.41421353816986083984375)), vec2(1.0) / (vec2(1.0) + (Distortion * 0.20000000298023223876953125))));
    curvedCoords /= (vec2(1.0) - pow(vec2(0.292893230915069580078125), vec2(1.0) / (vec2(1.0) + (Distortion * 0.20000000298023223876953125))));
    curvedCoords = (curvedCoords * 0.5) + vec2(0.5);
    return curvedCoords;
}

highp float corner(inout highp vec2 coord)
{
    coord = (coord - vec2(0.5)) + vec2(0.5);
    coord = min(coord, vec2(1.0) - coord) * vec2(1.0, 0.75);
    highp vec2 cdist = vec2(params.cornersize);
    coord = cdist - min(coord, cdist);
    highp float dist = sqrt(dot(coord, coord));
    return clamp((cdist.x - dist) * params.cornersmooth, 0.0, 1.0);
}

highp vec3 Mask(inout highp vec2 pos)
{
    highp vec3 mask = vec3(params.maskDark, params.maskDark, params.maskDark);
    if (params.shadowMask == 1.0)
    {
        highp float line = params.maskLight;
        highp float odd = 0.0;
        if (fract(pos.x * 0.16666667163372039794921875) < 0.5)
        {
            odd = 1.0;
        }
        if (fract((pos.y + odd) * 0.5) < 0.5)
        {
            line = params.maskDark;
        }
        pos.x = fract(pos.x * 0.3333333432674407958984375);
        if (pos.x < 0.333000004291534423828125)
        {
            mask.x = params.maskLight;
        }
        else
        {
            if (pos.x < 0.66600000858306884765625)
            {
                mask.y = params.maskLight;
            }
            else
            {
                mask.z = params.maskLight;
            }
        }
        mask *= line;
    }
    else
    {
        if (params.shadowMask == 2.0)
        {
            pos.x = fract(pos.x * 0.3333333432674407958984375);
            if (pos.x < 0.333000004291534423828125)
            {
                mask.x = params.maskLight;
            }
            else
            {
                if (pos.x < 0.66600000858306884765625)
                {
                    mask.y = params.maskLight;
                }
                else
                {
                    mask.z = params.maskLight;
                }
            }
        }
        else
        {
            if (params.shadowMask == 3.0)
            {
                pos.x += (pos.y * 3.0);
                pos.x = fract(pos.x * 0.16666667163372039794921875);
                if (pos.x < 0.333000004291534423828125)
                {
                    mask.x = params.maskLight;
                }
                else
                {
                    if (pos.x < 0.66600000858306884765625)
                    {
                        mask.y = params.maskLight;
                    }
                    else
                    {
                        mask.z = params.maskLight;
                    }
                }
            }
            else
            {
                if (params.shadowMask == 4.0)
                {
                    pos = floor(pos * vec2(1.0, 0.5));
                    pos.x += (pos.y * 3.0);
                    pos.x = fract(pos.x * 0.16666667163372039794921875);
                    if (pos.x < 0.333000004291534423828125)
                    {
                        mask.x = params.maskLight;
                    }
                    else
                    {
                        if (pos.x < 0.66600000858306884765625)
                        {
                            mask.y = params.maskLight;
                        }
                        else
                        {
                            mask.z = params.maskLight;
                        }
                    }
                }
            }
        }
    }
    return mask;
}

void main()
{
    Distortion = vec2(params.warpX, params.warpY) * 15.0;
    highp vec2 pp = vTexCoord;
    highp vec2 _450;
    if (params.CURVATURE > 0.5)
    {
        highp vec2 param = pp;
        _450 = Warp(param);
    }
    else
    {
        _450 = pp;
    }
    pp = _450;
    highp vec3 source = texture(CRTPass, pp).xyz * 1.14999997615814208984375;
    highp vec3 bloom = texture(Source, pp).xyz;
    source += (bloom * params.BLOOM_STRENGTH);
    FragColor = vec4(pow(clamp(source, vec3(0.0), vec3(1.0)), vec3(1.0 / params.OUTPUT_GAMMA)), 1.0);
    bool _502 = pp.x > 9.9999997473787516355514526367188e-05;
    bool _509;
    if (_502)
    {
        _509 = pp.x < 0.99989998340606689453125;
    }
    else
    {
        _509 = _502;
    }
    bool _515;
    if (_509)
    {
        _515 = pp.y > 9.9999997473787516355514526367188e-05;
    }
    else
    {
        _515 = _509;
    }
    bool _521;
    if (_515)
    {
        _521 = pp.y < 0.99989998340606689453125;
    }
    else
    {
        _521 = _515;
    }
    if (_521)
    {
        highp vec4 _524 = FragColor;
        FragColor.x = _524.xyz.x;
        FragColor.y = _524.xyz.y;
        FragColor.z = _524.xyz.z;
    }
    else
    {
        FragColor.x = 0.0;
        FragColor.y = 0.0;
        FragColor.z = 0.0;
    }
    highp float _544;
    if (params.CURVATURE > 0.5)
    {
        highp vec2 param_1 = pp;
        highp float _549 = corner(param_1);
        _544 = _549;
    }
    else
    {
        _544 = 1.0;
    }
    highp vec4 _552 = FragColor;
    highp vec3 _554 = _552.xyz * _544;
    FragColor.x = _554.x;
    FragColor.y = _554.y;
    FragColor.z = _554.z;
    if (params.shadowMask > 0.0)
    {
        highp vec4 _566 = FragColor;
        highp vec2 param_2 = (vTexCoord * global.OutputSize.xy) * 1.00000095367431640625;
        highp vec3 _580 = Mask(param_2);
        highp vec3 _584 = pow(pow(_566.xyz, vec3(2.2000000476837158203125)) * _580, vec3(0.4545454680919647216796875));
        FragColor.x = _584.x;
        FragColor.y = _584.y;
        FragColor.z = _584.z;
    }
}

