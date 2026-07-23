#version 300 es
precision highp float;
precision highp int;

const vec3 _336[3] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0));
const vec3 _354[3] = vec3[](vec3(0.0), vec3(1.0), vec3(0.0));
const vec3 _377[4] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0));
const vec3 _396[4] = vec3[](vec3(0.0), vec3(0.0), vec3(1.0), vec3(1.0));
const vec3 _414[4] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0));
const vec3 _462[8] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0));
const vec3 _490[8] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0));
const vec3 _518[16] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0));
const vec3 _547[24] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0));
const vec3 _575[24] = vec3[](vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0));
const vec3 _603[32] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0));
const vec3 _632[40] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 0.0, 1.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 0.0, 1.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0));

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    highp float CN_VSCANLINES;
    highp float CN_BEAM_MIN_WIDTH;
    highp float CN_BEAM_MAX_WIDTH;
    highp float CN_SCAN_SIZE;
    highp float CN_BRIGHTBOOST;
    highp float CN_VIG_TOGGLE;
    highp float CN_VIG_BASE;
    highp float CN_VIG_EXP;
    highp float CN_PHOSPHOR_LAYOUT;
    highp float CN_MASK_STRENGTH;
    highp float CN_MONITOR_SUBPIXELS;
    highp float CN_InputGamma;
    highp float CN_OutputGamma;
    highp float CN_MaskGamma;
    highp float fr_zoom;
    highp float fr_scale_x;
    highp float fr_scale_y;
    highp float fr_center_x;
    highp float fr_center_y;
    highp float h_shape;
    highp float h_radius;
    highp float h_cornersize;
    highp float h_cornersmooth;
    highp float h_overscan_x;
    highp float h_overscan_y;
    highp float h_angle_x;
    highp float h_angle_y;
    highp float h_curvature;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec4 intl_profile;
layout(location = 0) out highp vec4 FragColor;
highp float pix_sizex;
highp float scan_sizey;
highp vec2 fr_center;
highp vec2 fr_scale;
highp vec2 mask_size;
highp vec2 overscan;
highp float r2;
highp vec2 max_size;
highp vec2 aspect;
highp float cornersize;
highp float cornersmooth;

highp vec2 h_warp(inout highp vec2 uv)
{
    highp float r = params.h_radius;
    highp vec2 cylinder = vec2(r / sqrt(r2 + 1.0), 1.0) * sqrt(((r2 + 2.0) - (uv.x * uv.x)) / ((r2 + 2.0) - ((2.0 * uv.x) * uv.x)));
    highp vec2 sphere = vec2(r) / vec2(sqrt((r2 + 1.0) - dot(uv, uv)));
    highp vec2 base_shape = vec2((r2 + 1.0) - dot(uv, uv));
    highp vec2 shape = (vec2((uv.y * uv.y) - (uv.x * uv.x)) + vec2(1.0, -1.0)) * params.h_shape;
    bvec2 _801 = bvec2(params.h_shape > 0.5);
    uv *= (vec2(_801.x ? cylinder.x : sphere.x, _801.y ? cylinder.y : sphere.y) / overscan);
    return ((uv - (vec2(params.h_angle_x, params.h_angle_y) * 2.0)) * 0.5) + vec2(0.5);
}

highp float h_corner(highp vec2 uv)
{
    highp vec2 d = abs((((uv * 2.0) - vec2(1.0)) * aspect) * overscan) - (aspect - vec2(cornersize));
    highp float borderline = (length(max(d, vec2(0.0))) + min(max(d.x, d.y), 0.0)) - cornersize;
    return smoothstep(cornersmooth, -cornersmooth, borderline);
}

highp float vignette(highp vec2 uv)
{
    highp float vignette_1 = ((uv.x * uv.y) * (1.0 - uv.x)) * (1.0 - uv.y);
    return clamp(pow(params.CN_VIG_BASE * vignette_1, params.CN_VIG_EXP), 0.0, 1.0);
}

highp vec2 wgt(inout highp vec2 size)
{
    size = clamp(size, vec2(-1.0), vec2(1.0));
    size = vec2(1.0) - (size * size);
    return (size * size) * size;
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
        highp vec3 _293 = Mask(param, param_1);
        return _293;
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
                weights = _336[z];
                return weights;
            }
            else
            {
                if (phosphor_layout == 3.0)
                {
                    z = int(floor(mod(coord.x, 3.0)));
                    weights = _354[z];
                    return weights;
                }
                else
                {
                    int w;
                    if (phosphor_layout == 4.0)
                    {
                        w = int(floor(mod(coord.x, 4.0)));
                        weights = _377[w];
                        return weights;
                    }
                    else
                    {
                        if (phosphor_layout == 5.0)
                        {
                            z = int(floor(mod(coord.x, 4.0)));
                            weights = _396[z];
                            return weights;
                        }
                        else
                        {
                            if (phosphor_layout == 6.0)
                            {
                                z = int(floor(mod(coord.x, 4.0)));
                                weights = _414[z];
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
                                        weights = _462[(w * 4) + z];
                                        return weights;
                                    }
                                    else
                                    {
                                        if (phosphor_layout == 9.0)
                                        {
                                            w = int(floor(mod(coord.y, 2.0)));
                                            z = int(floor(mod(coord.x, 4.0)));
                                            weights = _490[(w * 4) + z];
                                            return weights;
                                        }
                                        else
                                        {
                                            if (phosphor_layout == 10.0)
                                            {
                                                w = int(floor(mod(coord.y, 4.0)));
                                                z = int(floor(mod(coord.x, 4.0)));
                                                weights = _518[(w * 4) + z];
                                                return weights;
                                            }
                                            else
                                            {
                                                if (phosphor_layout == 11.0)
                                                {
                                                    w = int(floor(mod(coord.y, 4.0)));
                                                    z = int(floor(mod(coord.x, 6.0)));
                                                    weights = _547[(w * 6) + z];
                                                    return weights;
                                                }
                                                else
                                                {
                                                    if (phosphor_layout == 12.0)
                                                    {
                                                        w = int(floor(mod(coord.y, 4.0)));
                                                        z = int(floor(mod(coord.x, 6.0)));
                                                        weights = _575[(w * 6) + z];
                                                        return weights;
                                                    }
                                                    else
                                                    {
                                                        if (phosphor_layout == 13.0)
                                                        {
                                                            w = int(floor(mod(coord.y, 4.0)));
                                                            z = int(floor(mod(coord.x, 8.0)));
                                                            weights = _603[(w * 8) + z];
                                                            return weights;
                                                        }
                                                        else
                                                        {
                                                            if (phosphor_layout == 14.0)
                                                            {
                                                                w = int(floor(mod(coord.y, 4.0)));
                                                                z = int(floor(mod(coord.x, 10.0)));
                                                                weights = _632[(w * 10) + z];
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

void main()
{
    pix_sizex = mix(1.11111104488372802734375, params.CN_SCAN_SIZE, params.CN_VSCANLINES);
    scan_sizey = mix(params.CN_SCAN_SIZE, 1.11111104488372802734375, params.CN_VSCANLINES);
    fr_center = vec2(params.fr_center_x, params.fr_center_y) / vec2(100.0);
    fr_scale = (vec2(params.fr_scale_x, params.fr_scale_y) * params.fr_zoom) / vec2(10000.0);
    mask_size = (global.OutputSize.xy * fr_scale) * (1.0 - (0.5 * params.h_curvature));
    overscan = vec2(params.h_overscan_x, params.h_overscan_y) / vec2(100.0);
    r2 = params.h_radius * params.h_radius;
    max_size = vec2(sqrt((r2 - 2.0) / (r2 - 1.0)), 1.0);
    aspect = vec2(1.0, global.OutputSize.y / global.OutputSize.x);
    cornersize = params.h_cornersize * min(aspect.x, aspect.y);
    cornersmooth = params.h_cornersmooth / 100.0;
    highp vec2 _826;
    if (params.h_curvature > 0.5)
    {
        highp vec2 param = vTexCoord;
        highp vec2 _833 = h_warp(param);
        _826 = _833;
    }
    else
    {
        _826 = vTexCoord;
    }
    highp vec2 uv = _826;
    highp float _841;
    if (params.h_curvature > 0.5)
    {
        highp vec2 param_1 = uv;
        _841 = h_corner(param_1) * step(0.0, fract(uv.y));
    }
    else
    {
        _841 = 1.0;
    }
    highp float cval = _841;
    highp float _859;
    if (params.CN_VIG_TOGGLE > 0.5)
    {
        highp vec2 param_2 = uv;
        _859 = vignette(param_2);
    }
    else
    {
        _859 = 1.0;
    }
    highp float vig = _859;
    highp vec4 TextureSize = vec4(global.SourceSize.x, intl_profile.x, global.SourceSize.z, intl_profile.y);
    highp vec2 cn_offset = vec2(0.5, intl_profile.z);
    highp vec2 scan_off = vec2(0.0, intl_profile.w);
    highp vec2 pix_coord = (uv * TextureSize.xy) - scan_off;
    highp vec2 tc = (floor(pix_coord) + cn_offset) * TextureSize.zw;
    highp vec2 pos = fract(pix_coord) - cn_offset;
    highp vec2 dir = sign(pos);
    pos = abs(pos);
    highp vec2 g1 = dir * vec2(TextureSize.z, 0.0);
    highp vec2 g2 = dir * vec2(0.0, TextureSize.w);
    highp mat2x3 AB = mat2x3(vec3(pow(texture(Source, tc).xyz, vec3(params.CN_InputGamma)) * params.CN_BRIGHTBOOST), vec3(pow(texture(Source, tc + g1).xyz, vec3(params.CN_InputGamma)) * params.CN_BRIGHTBOOST));
    highp mat2x3 CD = mat2x3(vec3(pow(texture(Source, tc + g2).xyz, vec3(params.CN_InputGamma)) * params.CN_BRIGHTBOOST), vec3(pow(texture(Source, (tc + g1) + g2).xyz, vec3(params.CN_InputGamma)) * params.CN_BRIGHTBOOST));
    highp vec2 param_3 = vec2(pos.x, 1.0 - pos.x) / vec2(pix_sizex);
    highp vec2 _1017 = wgt(param_3);
    highp vec2 wx = _1017;
    highp mat2x3 c = mat2x3(vec3(AB * wx), vec3(CD * wx));
    highp float c0max = max(c[0].x, max(c[0].y, c[0].z));
    highp float c1max = max(c[1].x, max(c[1].y, c[1].z));
    highp float lum0 = mix(params.CN_BEAM_MIN_WIDTH, params.CN_BEAM_MAX_WIDTH, c0max);
    highp float lum1 = mix(params.CN_BEAM_MIN_WIDTH, params.CN_BEAM_MAX_WIDTH, c1max);
    highp vec2 ssy = mix(vec2(lum0, lum1) * scan_sizey, vec2(scan_sizey), vec2(params.CN_VSCANLINES));
    highp vec2 param_4 = vec2(pos.y, 1.0 - pos.y) / ssy;
    highp vec2 _1091 = wgt(param_4);
    highp vec3 color = (c * _1091) * vig;
    highp vec2 mask_coords = vTexCoord * mask_size;
    mask_coords = mix(mask_coords, mask_coords.yx, vec2(params.CN_VSCANLINES));
    highp vec2 param_5 = mask_coords;
    highp float param_6 = params.CN_PHOSPHOR_LAYOUT;
    highp vec3 mask_wgts = mask_weights(param_5, param_6);
    highp vec3 _1115;
    if (params.CN_MONITOR_SUBPIXELS > 0.5)
    {
        _1115 = mask_wgts.zyx;
    }
    else
    {
        _1115 = mask_wgts;
    }
    mask_wgts = _1115;
    color = clamp(color, vec3(0.0), vec3(1.0));
    highp vec3 mask = mask_wgts;
    color = mask + ((vec3(1.0) - (mask * 2.0)) * pow(abs(mask - color), ((mask * params.CN_MASK_STRENGTH) * (params.CN_MaskGamma - 1.0)) + vec3(1.0)));
    color = pow(color, vec3(1.0 / params.CN_OutputGamma));
    color *= cval;
    FragColor = vec4(color, cval);
}

