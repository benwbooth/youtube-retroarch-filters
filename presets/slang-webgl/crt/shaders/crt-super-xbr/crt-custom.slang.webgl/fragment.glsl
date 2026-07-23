#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
};

uniform UBO global;

struct Push
{
    highp float BEAM_MIN_WIDTH;
    highp float BEAM_MAX_WIDTH;
    highp float SCANLINES_STRENGTH;
    highp float COLOR_BOOST;
    highp float SHARPNESS_HACK;
    highp float PHOSPHOR_LAYOUT;
    highp float MASK_INTENSITY;
    highp float InputGamma;
    highp float OutputGamma;
    highp float VSCANLINES;
    highp float CRT_ANTI_RINGING;
    highp float CRT_CURVATURE;
    highp float CRT_warpX;
    highp float CRT_warpY;
    highp float CRT_cornersize;
    highp float CRT_cornersmooth;
};

uniform Push param;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp vec2 CRT_Distortion;

highp vec2 Warp(highp vec2 texCoord)
{
    highp vec2 curvedCoords = (texCoord * 2.0) - vec2(1.0);
    highp float curvedCoordsDistance = sqrt((curvedCoords.x * curvedCoords.x) + (curvedCoords.y * curvedCoords.y));
    curvedCoords /= vec2(curvedCoordsDistance);
    curvedCoords *= (vec2(1.0) - pow(vec2(1.0 - (curvedCoordsDistance / 1.41421353816986083984375)), vec2(1.0) / (vec2(1.0) + (CRT_Distortion * 0.20000000298023223876953125))));
    curvedCoords /= (vec2(1.0) - pow(vec2(0.292893230915069580078125), vec2(1.0) / (vec2(1.0) + (CRT_Distortion * 0.20000000298023223876953125))));
    curvedCoords = (curvedCoords * 0.5) + vec2(0.5);
    return curvedCoords;
}

highp float weight(inout highp float x)
{
    x = abs(x);
    if (x < 1.0)
    {
        return ((((x - 1.7999999523162841796875) * x) - 0.20000000298023223876953125) * x) + 1.0;
    }
    else
    {
        if ((x >= 1.0) && (x < 2.0))
        {
            return (((((-0.3333333432674407958984375) * (x - 1.0)) + 0.800000011920928955078125) * (x - 1.0)) - 0.4666666686534881591796875) * (x - 1.0);
        }
        else
        {
            return 0.0;
        }
    }
}

highp vec4 weight4(highp float x)
{
    highp float param_1 = x - 2.0;
    highp float _1139 = weight(param_1);
    highp float param_2 = x - 1.0;
    highp float _1143 = weight(param_2);
    highp float param_3 = x;
    highp float _1146 = weight(param_3);
    highp float param_4 = x + 1.0;
    highp float _1150 = weight(param_4);
    return vec4(_1139, _1143, _1146, _1150);
}

highp vec3 resampler3(highp vec3 x)
{
    highp float _1159;
    if (x.x <= 0.001000000047497451305389404296875)
    {
        _1159 = 4.93480205535888671875;
    }
    else
    {
        _1159 = (sin(x.x * 1.57079637050628662109375) * sin(x.x * 3.1415927410125732421875)) / (x.x * x.x);
    }
    highp vec3 res;
    res.x = _1159;
    highp float _1186;
    if (x.y <= 0.001000000047497451305389404296875)
    {
        _1186 = 4.93480205535888671875;
    }
    else
    {
        _1186 = (sin(x.y * 1.57079637050628662109375) * sin(x.y * 3.1415927410125732421875)) / (x.y * x.y);
    }
    res.y = _1186;
    highp float _1211;
    if (x.z <= 0.001000000047497451305389404296875)
    {
        _1211 = 4.93480205535888671875;
    }
    else
    {
        _1211 = (sin(x.z * 1.57079637050628662109375) * sin(x.z * 3.1415927410125732421875)) / (x.z * x.z);
    }
    res.z = _1211;
    return res;
}

highp vec3 mask_weights(highp vec2 coord, highp float mask_intensity, int phosphor_layout)
{
    highp vec3 weights = vec3(1.0);
    highp float on = 1.0;
    highp float off = 1.0 - mask_intensity;
    highp vec3 red = vec3(on, off, off);
    highp vec3 green = vec3(off, on, off);
    highp vec3 blue = vec3(off, off, on);
    highp vec3 magenta = vec3(on, off, on);
    highp vec3 yellow = vec3(on, on, off);
    highp vec3 cyan = vec3(off, on, on);
    highp vec3 black = vec3(off);
    highp vec3 white = vec3(on);
    int z = 0;
    highp vec3 aperture_weights = mix(magenta, green, vec3(floor(mod(coord.x, 2.0))));
    if (phosphor_layout == 0)
    {
        return weights;
    }
    else
    {
        if (phosphor_layout == 1)
        {
            weights = aperture_weights;
            return weights;
        }
        else
        {
            if (phosphor_layout == 2)
            {
                highp vec3 inverse_aperture = mix(green, magenta, vec3(floor(mod(coord.x, 2.0))));
                weights = mix(aperture_weights, inverse_aperture, vec3(floor(mod(coord.y, 2.0))));
                return weights;
            }
            else
            {
                int w;
                if (phosphor_layout == 3)
                {
                    highp vec3 slotmask[12] = vec3[](magenta, green, black, black, magenta, green, magenta, green, black, black, magenta, green);
                    w = int(floor(mod(coord.y, 3.0)));
                    z = int(floor(mod(coord.x, 4.0)));
                    weights = slotmask[(w * 4) + z];
                    return weights;
                }
                else
                {
                    if (phosphor_layout == 4)
                    {
                        weights = mix(yellow, blue, vec3(floor(mod(coord.x, 2.0))));
                        return weights;
                    }
                    else
                    {
                        if (phosphor_layout == 5)
                        {
                            highp vec3 inverse_aperture_1 = mix(blue, yellow, vec3(floor(mod(coord.x, 2.0))));
                            weights = mix(mix(yellow, blue, vec3(floor(mod(coord.x, 2.0)))), inverse_aperture_1, vec3(floor(mod(coord.y, 2.0))));
                            return weights;
                        }
                        else
                        {
                            if (phosphor_layout == 6)
                            {
                                highp vec3 ap4[4] = vec3[](red, green, blue, black);
                                z = int(floor(mod(coord.x, 4.0)));
                                weights = ap4[z];
                                return weights;
                            }
                            else
                            {
                                if (phosphor_layout == 7)
                                {
                                    highp vec3 ap3[5] = vec3[](red, magenta, blue, green, green);
                                    z = int(floor(mod(coord.x, 5.0)));
                                    weights = ap3[z];
                                    return weights;
                                }
                                else
                                {
                                    if (phosphor_layout == 8)
                                    {
                                        highp vec3 big_ap[7] = vec3[](red, red, yellow, green, cyan, blue, blue);
                                        w = int(floor(mod(coord.x, 7.0)));
                                        weights = big_ap[w];
                                        return weights;
                                    }
                                    else
                                    {
                                        if (phosphor_layout == 9)
                                        {
                                            highp vec3 big_ap_rgb[4] = vec3[](red, yellow, cyan, blue);
                                            w = int(floor(mod(coord.x, 4.0)));
                                            weights = big_ap_rgb[w];
                                            return weights;
                                        }
                                        else
                                        {
                                            if (phosphor_layout == 10)
                                            {
                                                highp vec3 big_ap_rbg[4] = vec3[](red, magenta, cyan, green);
                                                w = int(floor(mod(coord.x, 4.0)));
                                                weights = big_ap_rbg[w];
                                                return weights;
                                            }
                                            else
                                            {
                                                if (phosphor_layout == 11)
                                                {
                                                    highp vec3 delta1[8] = vec3[](red, green, blue, black, blue, black, red, green);
                                                    w = int(floor(mod(coord.y, 2.0)));
                                                    z = int(floor(mod(coord.x, 4.0)));
                                                    weights = delta1[(w * 4) + z];
                                                    return weights;
                                                }
                                                else
                                                {
                                                    if (phosphor_layout == 12)
                                                    {
                                                        highp vec3 delta[8] = vec3[](red, yellow, cyan, blue, cyan, blue, red, yellow);
                                                        w = int(floor(mod(coord.y, 2.0)));
                                                        z = int(floor(mod(coord.x, 4.0)));
                                                        weights = delta[(w * 4) + z];
                                                        return weights;
                                                    }
                                                    else
                                                    {
                                                        if (phosphor_layout == 13)
                                                        {
                                                            highp vec3 delta_1[16] = vec3[](red, yellow, cyan, blue, red, yellow, cyan, blue, cyan, blue, red, yellow, cyan, blue, red, yellow);
                                                            w = int(floor(mod(coord.y, 4.0)));
                                                            z = int(floor(mod(coord.x, 4.0)));
                                                            weights = delta_1[(w * 4) + z];
                                                            return weights;
                                                        }
                                                        else
                                                        {
                                                            if (phosphor_layout == 14)
                                                            {
                                                                highp vec3 slotmask_1[18] = vec3[](magenta, green, black, black, black, black, magenta, green, black, magenta, green, black, black, black, black, magenta, green, black);
                                                                w = int(floor(mod(coord.y, 3.0)));
                                                                z = int(floor(mod(coord.x, 6.0)));
                                                                weights = slotmask_1[(w * 6) + z];
                                                                return weights;
                                                            }
                                                            else
                                                            {
                                                                if (phosphor_layout == 15)
                                                                {
                                                                    highp vec3 slot2[32] = vec3[](red, yellow, cyan, blue, red, yellow, cyan, blue, red, yellow, cyan, blue, black, black, black, black, red, yellow, cyan, blue, red, yellow, cyan, blue, black, black, black, black, red, yellow, cyan, blue);
                                                                    w = int(floor(mod(coord.y, 4.0)));
                                                                    z = int(floor(mod(coord.x, 8.0)));
                                                                    weights = slot2[(w * 8) + z];
                                                                    return weights;
                                                                }
                                                                else
                                                                {
                                                                    if (phosphor_layout == 16)
                                                                    {
                                                                        highp vec3 slotmask_2[12] = vec3[](yellow, blue, black, black, yellow, blue, yellow, blue, black, black, yellow, blue);
                                                                        w = int(floor(mod(coord.y, 3.0)));
                                                                        z = int(floor(mod(coord.x, 4.0)));
                                                                        weights = slotmask_2[(w * 4) + z];
                                                                        return weights;
                                                                    }
                                                                    else
                                                                    {
                                                                        if (phosphor_layout == 17)
                                                                        {
                                                                            highp vec3 slot2_1[40] = vec3[](red, magenta, blue, green, green, red, magenta, blue, green, green, black, blue, blue, green, green, red, red, black, black, black, red, magenta, blue, green, green, red, magenta, blue, green, green, red, red, black, black, black, black, blue, blue, green, green);
                                                                            w = int(floor(mod(coord.y, 4.0)));
                                                                            z = int(floor(mod(coord.x, 10.0)));
                                                                            weights = slot2_1[(w * 10) + z];
                                                                            return weights;
                                                                        }
                                                                        else
                                                                        {
                                                                            if (phosphor_layout == 18)
                                                                            {
                                                                                highp vec3 slot2_2[40] = vec3[](red, yellow, green, blue, blue, red, yellow, green, blue, blue, black, green, green, blue, blue, red, red, black, black, black, red, yellow, green, blue, blue, red, yellow, green, blue, blue, red, red, black, black, black, black, green, green, blue, blue);
                                                                                w = int(floor(mod(coord.y, 4.0)));
                                                                                z = int(floor(mod(coord.x, 10.0)));
                                                                                weights = slot2_2[(w * 10) + z];
                                                                                return weights;
                                                                            }
                                                                            else
                                                                            {
                                                                                if (phosphor_layout == 19)
                                                                                {
                                                                                    highp vec3 slot[84] = vec3[](red, red, yellow, green, cyan, blue, blue, red, red, yellow, green, cyan, blue, blue, red, red, yellow, green, cyan, blue, blue, red, red, yellow, green, cyan, blue, blue, red, red, yellow, green, cyan, blue, blue, black, black, black, black, black, black, black, red, red, yellow, green, cyan, blue, blue, red, red, yellow, green, cyan, blue, blue, red, red, yellow, green, cyan, blue, blue, red, red, yellow, green, cyan, blue, blue, black, black, black, black, black, black, black, black, red, red, yellow, green, cyan, blue);
                                                                                    w = int(floor(mod(coord.y, 6.0)));
                                                                                    z = int(floor(mod(coord.x, 14.0)));
                                                                                    weights = slot[(w * 14) + z];
                                                                                    return weights;
                                                                                }
                                                                                else
                                                                                {
                                                                                    if (phosphor_layout == 20)
                                                                                    {
                                                                                        highp vec3 tatemask[16] = vec3[](green, magenta, green, magenta, black, blue, green, red, green, magenta, green, magenta, green, red, black, blue);
                                                                                        w = int(floor(mod(coord.y, 4.0)));
                                                                                        z = int(floor(mod(coord.x, 4.0)));
                                                                                        weights = tatemask[(w * 4) + z];
                                                                                        return weights;
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                        if (phosphor_layout == 21)
                                                                                        {
                                                                                            highp vec3 slot_1[32] = vec3[](red, green, blue, black, red, green, blue, black, red, green, blue, black, black, black, black, black, red, green, blue, black, red, green, blue, black, black, black, black, black, red, green, blue, black);
                                                                                            w = int(floor(mod(coord.y, 4.0)));
                                                                                            z = int(floor(mod(coord.x, 8.0)));
                                                                                            weights = slot_1[(w * 8) + z];
                                                                                            return weights;
                                                                                        }
                                                                                        else
                                                                                        {
                                                                                            if (phosphor_layout == 22)
                                                                                            {
                                                                                                highp vec3 bw3[3] = vec3[](black, white, white);
                                                                                                z = int(floor(mod(coord.x, 3.0)));
                                                                                                weights = bw3[z];
                                                                                                return weights;
                                                                                            }
                                                                                            else
                                                                                            {
                                                                                                if (phosphor_layout == 23)
                                                                                                {
                                                                                                    highp vec3 bw4[4] = vec3[](black, black, white, white);
                                                                                                    z = int(floor(mod(coord.x, 4.0)));
                                                                                                    weights = bw4[z];
                                                                                                    return weights;
                                                                                                }
                                                                                                else
                                                                                                {
                                                                                                    if (phosphor_layout == 24)
                                                                                                    {
                                                                                                        highp vec3 shadow[60] = vec3[](green, cyan, blue, blue, blue, red, red, red, yellow, green, green, cyan, blue, blue, blue, red, red, red, yellow, green, green, cyan, blue, blue, blue, red, red, red, yellow, green, red, red, red, yellow, green, green, cyan, blue, blue, blue, red, red, red, yellow, green, green, cyan, blue, blue, blue, red, red, red, yellow, green, green, cyan, blue, blue, blue);
                                                                                                        w = int(floor(mod(coord.y, 6.0)));
                                                                                                        z = int(floor(mod(coord.x, 10.0)));
                                                                                                        weights = shadow[(w * 10) + z];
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
    highp vec2 cdist = vec2(param.CRT_cornersize);
    coord = cdist - min(coord, cdist);
    highp float dist = sqrt(dot(coord, coord));
    return clamp((cdist.x - dist) * param.CRT_cornersmooth, 0.0, 1.0);
}

void main()
{
    CRT_Distortion = vec2(param.CRT_warpX, param.CRT_warpY) * 15.0;
    highp vec2 TextureSize = mix(vec2(global.SourceSize.x * param.SHARPNESS_HACK, global.SourceSize.y), vec2(global.SourceSize.x, global.SourceSize.y * param.SHARPNESS_HACK), vec2(param.VSCANLINES));
    highp vec2 dx = mix(vec2(1.0 / TextureSize.x, 0.0), vec2(0.0, 1.0 / TextureSize.y), vec2(param.VSCANLINES));
    highp vec2 dy = mix(vec2(0.0, 1.0 / TextureSize.y), vec2(1.0 / TextureSize.x, 0.0), vec2(param.VSCANLINES));
    highp vec2 pp = vTexCoord;
    highp vec2 _1294;
    if (param.CRT_CURVATURE > 0.5)
    {
        highp vec2 param_1 = pp;
        _1294 = Warp(param_1);
    }
    else
    {
        _1294 = pp;
    }
    pp = _1294;
    highp vec2 pix_coord = (pp * TextureSize) + vec2(-0.5, 0.5);
    highp vec2 tc = mix((floor(pix_coord) + vec2(0.5)) / TextureSize, (floor(pix_coord) + vec2(1.5, -0.5)) / TextureSize, vec2(param.VSCANLINES));
    highp vec2 fp = mix(fract(pix_coord), fract(pix_coord.yx), vec2(param.VSCANLINES));
    highp vec3 c00 = texture(Source, (tc - dx) - dy).xyz;
    highp vec3 c01 = texture(Source, tc - dy).xyz;
    highp vec3 c02 = texture(Source, (tc + dx) - dy).xyz;
    highp vec3 c03 = texture(Source, (tc + (dx * 2.0)) - dy).xyz;
    highp vec3 c10 = texture(Source, tc - dx).xyz;
    highp vec3 c11 = texture(Source, tc).xyz;
    highp vec3 c12 = texture(Source, tc + dx).xyz;
    highp vec3 c13 = texture(Source, tc + (dx * 2.0)).xyz;
    highp mat4x3 color_matrix0 = mat4x3(vec3(c00), vec3(c01), vec3(c02), vec3(c03));
    highp mat4x3 color_matrix1 = mat4x3(vec3(c10), vec3(c11), vec3(c12), vec3(c13));
    highp float param_2 = 1.0 - fp.x;
    highp vec4 weights = weight4(param_2);
    highp vec3 color0 = (color_matrix0 * weights) / vec3(dot(weights, vec4(1.0)));
    highp vec3 color1 = (color_matrix1 * weights) / vec3(dot(weights, vec4(1.0)));
    highp vec3 min_sample0 = min(c01, c02);
    highp vec3 max_sample0 = max(c01, c02);
    highp vec3 min_sample1 = min(c11, c12);
    highp vec3 max_sample1 = max(c11, c12);
    highp vec3 aux = color0;
    color0 = clamp(color0, min_sample0, max_sample0);
    color0 = mix(aux, color0, step(vec3(0.0), (c00 - c01) * (c02 - c03)) * param.CRT_ANTI_RINGING);
    aux = color1;
    color1 = clamp(color1, min_sample1, max_sample1);
    color1 = mix(aux, color1, step(vec3(0.0), (c10 - c11) * (c12 - c13)) * param.CRT_ANTI_RINGING);
    highp float pos0 = fp.y;
    highp float pos1 = 1.0 - fp.y;
    highp vec3 lum0 = mix(vec3(param.BEAM_MIN_WIDTH), vec3(param.BEAM_MAX_WIDTH), color0);
    highp vec3 lum1 = mix(vec3(param.BEAM_MIN_WIDTH), vec3(param.BEAM_MAX_WIDTH), color1);
    highp vec3 d0 = clamp(vec3((2.0 * param.SCANLINES_STRENGTH) * pos0) / ((lum0 * lum0) + vec3(1.0000000116860974230803549289703e-07)), vec3(0.0), vec3(1.0));
    highp vec3 d1 = clamp(vec3((2.0 * param.SCANLINES_STRENGTH) * pos1) / ((lum1 * lum1) + vec3(1.0000000116860974230803549289703e-07)), vec3(0.0), vec3(1.0));
    highp vec3 param_3 = d0;
    d0 = resampler3(param_3);
    highp vec3 param_4 = d1;
    d1 = resampler3(param_4);
    highp vec3 color = (((color0 * d0) + (color1 * d1)) * param.COLOR_BOOST) / vec3(4.93480205535888671875);
    highp vec2 mask_coords = vTexCoord * global.OutputSize.xy;
    mask_coords = mix(mask_coords, mask_coords.yx, vec2(param.VSCANLINES));
    highp vec2 param_5 = mask_coords;
    highp float param_6 = param.MASK_INTENSITY;
    int param_7 = int(param.PHOSPHOR_LAYOUT);
    color *= mask_weights(param_5, param_6, param_7);
    FragColor = vec4(color, 1.0);
    highp float _1643;
    if (param.CRT_CURVATURE > 0.5)
    {
        highp vec2 param_8 = pp;
        highp float _1648 = corner(param_8);
        _1643 = _1648;
    }
    else
    {
        _1643 = 1.0;
    }
    FragColor *= _1643;
}

