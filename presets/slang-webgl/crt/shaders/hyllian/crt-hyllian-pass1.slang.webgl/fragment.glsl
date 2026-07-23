#version 300 es
precision highp float;
precision highp int;

const vec3 _341[3] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0));
const vec3 _359[3] = vec3[](vec3(0.0), vec3(1.0), vec3(0.0));
const vec3 _382[4] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0));
const vec3 _401[4] = vec3[](vec3(0.0), vec3(0.0), vec3(1.0), vec3(1.0));
const vec3 _419[4] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0));
const vec3 _467[8] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0));
const vec3 _495[8] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0));
const vec3 _522[16] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0));
const vec3 _551[24] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0));
const vec3 _579[24] = vec3[](vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0));
const vec3 _607[32] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0));
const vec3 _636[40] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 0.0, 1.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 0.0, 1.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0));

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float H_OUTPUT_GAMMA;
    highp float PHOSPHOR_LAYOUT;
    highp float MASK_STRENGTH;
    highp float MONITOR_SUBPIXELS;
    highp float BRIGHTBOOST;
    highp float SCANLINES_SHAPE;
    highp float SCANLINES_STRENGTH;
    highp float BEAM_MIN_WIDTH;
    highp float BEAM_MAX_WIDTH;
    highp float POST_BRIGHTNESS;
    highp float CURVATURE;
    highp float WARP_X;
    highp float WARP_Y;
    highp float CORNER_SIZE;
    highp float CORNER_SMOOTHNESS;
    highp float H_MaskGamma;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 FragCoord;
highp vec2 CRT_Distortion;

highp vec2 Warp(highp vec2 texCoord)
{
    highp vec2 cCoords = (texCoord * 2.0) - vec2(1.0);
    highp float cCoordsDist = sqrt((cCoords.x * cCoords.x) + (cCoords.y * cCoords.y));
    cCoords /= vec2(cCoordsDist);
    cCoords *= (vec2(1.0) - pow(vec2(1.0 - (cCoordsDist / 1.41421353816986083984375)), vec2(1.0) / (vec2(1.0) + (CRT_Distortion * 0.20000000298023223876953125))));
    cCoords /= (vec2(1.0) - pow(vec2(0.292893230915069580078125), vec2(1.0) / (vec2(1.0) + (CRT_Distortion * 0.20000000298023223876953125))));
    cCoords = (cCoords * 0.5) + vec2(0.5);
    return cCoords;
}

highp vec3 resampler3(highp vec3 x)
{
    highp float _657;
    if (x.x <= 0.001000000047497451305389404296875)
    {
        _657 = 1.0;
    }
    else
    {
        _657 = (sin(x.x * 1.57079637050628662109375) * sin(x.x * 3.1415927410125732421875)) / ((4.93480205535888671875 * x.x) * x.x);
    }
    highp vec3 res;
    res.x = _657;
    highp float _685;
    if (x.y <= 0.001000000047497451305389404296875)
    {
        _685 = 1.0;
    }
    else
    {
        _685 = (sin(x.y * 1.57079637050628662109375) * sin(x.y * 3.1415927410125732421875)) / ((4.93480205535888671875 * x.y) * x.y);
    }
    res.y = _685;
    highp float _710;
    if (x.z <= 0.001000000047497451305389404296875)
    {
        _710 = 1.0;
    }
    else
    {
        _710 = (sin(x.z * 1.57079637050628662109375) * sin(x.z * 3.1415927410125732421875)) / ((4.93480205535888671875 * x.z) * x.z);
    }
    res.z = _710;
    return res;
}

highp vec3 get_scanlines(inout highp vec3 d0, inout highp vec3 d1, highp vec3 color0, highp vec3 color1)
{
    if (params.SCANLINES_SHAPE > 0.5)
    {
        d0 = exp((d0 * (-16.0)) * d0);
        d1 = exp((d1 * (-16.0)) * d1);
    }
    else
    {
        d0 = clamp(d0 * 2.0, vec3(0.0), vec3(1.0));
        d1 = clamp(d1 * 2.0, vec3(0.0), vec3(1.0));
        highp vec3 param = d0;
        d0 = resampler3(param);
        highp vec3 param_1 = d1;
        d1 = resampler3(param_1);
    }
    return (color0 * d0) + (color1 * d1);
}

highp vec3 Mask(inout highp vec2 pos, highp float shadowMask)
{
    highp vec3 mask = vec3(0.0);
    if (shadowMask == 15.0)
    {
        highp float line = 1.0;
        highp float odd = 0.0;
        if (fract(pos.x * 0.16666667163372039794921875) < 0.5)
        {
            odd = 1.0;
        }
        if (fract((pos.y + odd) * 0.5) < 0.5)
        {
            line = 0.0;
        }
        pos.x = fract(pos.x * 0.3333333432674407958984375);
        if (pos.x < 0.333000004291534423828125)
        {
            mask.z = 1.0;
        }
        else
        {
            if (pos.x < 0.66600000858306884765625)
            {
                mask.y = 1.0;
            }
            else
            {
                mask.x = 1.0;
            }
        }
        mask *= line;
    }
    else
    {
        if (shadowMask == 16.0)
        {
            pos.x += (pos.y * 3.0);
            pos.x = fract(pos.x * 0.16666667163372039794921875);
            if (pos.x < 0.333000004291534423828125)
            {
                mask.z = 1.0;
            }
            else
            {
                if (pos.x < 0.66600000858306884765625)
                {
                    mask.y = 1.0;
                }
                else
                {
                    mask.x = 1.0;
                }
            }
        }
        else
        {
            if (shadowMask == 17.0)
            {
                pos = floor(pos * vec2(1.0, 0.5));
                pos.x += (pos.y * 3.0);
                pos.x = fract(pos.x * 0.16666667163372039794921875);
                if (pos.x < 0.333000004291534423828125)
                {
                    mask.z = 1.0;
                }
                else
                {
                    if (pos.x < 0.66600000858306884765625)
                    {
                        mask.y = 1.0;
                    }
                    else
                    {
                        mask.x = 1.0;
                    }
                }
            }
        }
    }
    return mask;
}

highp vec3 mask_weights(highp vec2 coord, highp float phosphor_layout)
{
    if (phosphor_layout > 14.0)
    {
        highp vec2 param = coord;
        highp float param_1 = phosphor_layout;
        highp vec3 _297 = Mask(param, param_1);
        return _297;
    }
    highp vec3 weights = vec3(1.0);
    int z = 0;
    highp vec3 aperture_classic = mix(vec3(1.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(floor(mod(coord.x, 2.0))));
    if (phosphor_layout == 0.0)
    {
        return weights;
    }
    else
    {
        if (phosphor_layout == 1.0)
        {
            weights = aperture_classic;
            return weights;
        }
        else
        {
            if (phosphor_layout == 2.0)
            {
                z = int(floor(mod(coord.x, 3.0)));
                weights = _341[z];
                return weights;
            }
            else
            {
                if (phosphor_layout == 3.0)
                {
                    z = int(floor(mod(coord.x, 3.0)));
                    weights = _359[z];
                    return weights;
                }
                else
                {
                    int w;
                    if (phosphor_layout == 4.0)
                    {
                        w = int(floor(mod(coord.x, 4.0)));
                        weights = _382[w];
                        return weights;
                    }
                    else
                    {
                        if (phosphor_layout == 5.0)
                        {
                            z = int(floor(mod(coord.x, 4.0)));
                            weights = _401[z];
                            return weights;
                        }
                        else
                        {
                            if (phosphor_layout == 6.0)
                            {
                                z = int(floor(mod(coord.x, 4.0)));
                                weights = _419[z];
                                return weights;
                            }
                            else
                            {
                                if (phosphor_layout == 7.0)
                                {
                                    highp vec3 inverse_aperture = mix(vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 1.0), vec3(floor(mod(coord.x, 2.0))));
                                    weights = mix(aperture_classic, inverse_aperture, vec3(floor(mod(coord.y, 2.0))));
                                    return weights;
                                }
                                else
                                {
                                    if (phosphor_layout == 8.0)
                                    {
                                        w = int(floor(mod(coord.y, 2.0)));
                                        z = int(floor(mod(coord.x, 4.0)));
                                        weights = _467[(w * 4) + z];
                                        return weights;
                                    }
                                    else
                                    {
                                        if (phosphor_layout == 9.0)
                                        {
                                            w = int(floor(mod(coord.y, 2.0)));
                                            z = int(floor(mod(coord.x, 4.0)));
                                            weights = _495[(w * 4) + z];
                                            return weights;
                                        }
                                        else
                                        {
                                            if (phosphor_layout == 10.0)
                                            {
                                                w = int(floor(mod(coord.y, 4.0)));
                                                z = int(floor(mod(coord.x, 4.0)));
                                                weights = _522[(w * 4) + z];
                                                return weights;
                                            }
                                            else
                                            {
                                                if (phosphor_layout == 11.0)
                                                {
                                                    w = int(floor(mod(coord.y, 4.0)));
                                                    z = int(floor(mod(coord.x, 6.0)));
                                                    weights = _551[(w * 6) + z];
                                                    return weights;
                                                }
                                                else
                                                {
                                                    if (phosphor_layout == 12.0)
                                                    {
                                                        w = int(floor(mod(coord.y, 4.0)));
                                                        z = int(floor(mod(coord.x, 6.0)));
                                                        weights = _579[(w * 6) + z];
                                                        return weights;
                                                    }
                                                    else
                                                    {
                                                        if (phosphor_layout == 13.0)
                                                        {
                                                            w = int(floor(mod(coord.y, 4.0)));
                                                            z = int(floor(mod(coord.x, 8.0)));
                                                            weights = _607[(w * 8) + z];
                                                            return weights;
                                                        }
                                                        else
                                                        {
                                                            if (phosphor_layout == 14.0)
                                                            {
                                                                w = int(floor(mod(coord.y, 4.0)));
                                                                z = int(floor(mod(coord.x, 10.0)));
                                                                weights = _636[(w * 10) + z];
                                                                return weights;
                                                            }
                                                            else
                                                            {
                                                                return weights;
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

highp float corner(inout highp vec2 coord)
{
    coord = (coord - vec2(0.5)) + vec2(0.5);
    coord = min(coord, vec2(1.0) - coord) * vec2(1.0, 0.75);
    highp vec2 cdist = vec2(params.CORNER_SIZE);
    coord = cdist - min(coord, cdist);
    highp float dist = sqrt(dot(coord, coord));
    return clamp((cdist.x - dist) * (80.0 * pow(params.CORNER_SMOOTHNESS, 10.0)), 0.0, 1.0);
}

void main()
{
    CRT_Distortion = vec2(0.0, params.WARP_Y) * 15.0;
    highp vec2 texture_size = params.SourceSize.xy;
    highp vec2 dy = vec2(0.0, 1.0 / texture_size.y);
    highp vec2 WarpedTexCoord = vTexCoord;
    highp vec2 _796;
    if (params.CURVATURE > 0.5)
    {
        highp vec2 param = WarpedTexCoord;
        _796 = Warp(param);
    }
    else
    {
        _796 = WarpedTexCoord;
    }
    WarpedTexCoord = _796;
    highp vec2 pix_coord = (WarpedTexCoord * texture_size) + vec2(0.0, -0.5);
    highp vec2 tc = (floor(pix_coord) + vec2(0.5)) / texture_size;
    highp vec2 fp = fract(pix_coord);
    highp vec3 color0 = texture(Source, tc).xyz;
    highp vec3 color1 = texture(Source, tc + dy).xyz;
    highp float pos0 = fp.y;
    highp float pos1 = 1.0 - fp.y;
    highp vec3 lum0 = mix(vec3(params.BEAM_MIN_WIDTH), vec3(params.BEAM_MAX_WIDTH), color0);
    highp vec3 lum1 = mix(vec3(params.BEAM_MIN_WIDTH), vec3(params.BEAM_MAX_WIDTH), color1);
    highp vec3 d0 = vec3((((-0.1599999964237213134765625) * params.SCANLINES_SHAPE) + params.SCANLINES_STRENGTH) * pos0) / ((lum0 * lum0) + vec3(9.9999997473787516355514526367188e-06));
    highp vec3 d1 = vec3((((-0.1599999964237213134765625) * params.SCANLINES_SHAPE) + params.SCANLINES_STRENGTH) * pos1) / ((lum1 * lum1) + vec3(9.9999997473787516355514526367188e-06));
    highp vec3 param_1 = d0;
    highp vec3 param_2 = d1;
    highp vec3 param_3 = color0;
    highp vec3 param_4 = color1;
    highp vec3 _909 = get_scanlines(param_1, param_2, param_3, param_4);
    highp vec3 color = _909 * params.BRIGHTBOOST;
    color = clamp(color, vec3(0.0), vec3(1.0));
    color = pow(color, vec3(1.0 / params.H_OUTPUT_GAMMA, 1.0 / params.H_OUTPUT_GAMMA, 1.0 / params.H_OUTPUT_GAMMA));
    highp vec2 mask_coords = vTexCoord * params.OutputSize.xy;
    highp vec2 param_5 = mask_coords;
    highp float param_6 = params.PHOSPHOR_LAYOUT;
    highp vec3 mask = mask_weights(param_5, param_6);
    highp vec3 _946;
    if (params.MONITOR_SUBPIXELS > 0.5)
    {
        _946 = mask.zyx;
    }
    else
    {
        _946 = mask;
    }
    mask = _946;
    color = mask + ((vec3(1.0) - (mask * 2.0)) * pow(abs(mask - color), ((mask * params.MASK_STRENGTH) * (vec3(params.H_MaskGamma) - vec3(1.0))) + vec3(1.0)));
    FragColor = vec4(color, 1.0);
    highp float _989;
    if (params.CURVATURE > 0.5)
    {
        highp vec2 param_7 = WarpedTexCoord;
        highp float _994 = corner(param_7);
        _989 = _994;
    }
    else
    {
        _989 = 1.0;
    }
    FragColor *= _989;
}

