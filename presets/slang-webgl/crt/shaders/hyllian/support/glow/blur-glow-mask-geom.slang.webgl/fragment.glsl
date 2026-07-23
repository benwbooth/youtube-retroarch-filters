#version 300 es
precision highp float;
precision highp int;

const vec3 _281[3] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0));
const vec3 _299[3] = vec3[](vec3(0.0), vec3(1.0), vec3(0.0));
const vec3 _322[4] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0));
const vec3 _341[4] = vec3[](vec3(0.0), vec3(0.0), vec3(1.0), vec3(1.0));
const vec3 _359[4] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0));
const vec3 _407[8] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0));
const vec3 _435[8] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0));
const vec3 _463[16] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0));
const vec3 _492[24] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0));
const vec3 _520[24] = vec3[](vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(0.0));
const vec3 _548[32] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0));
const vec3 _577[40] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 0.0, 1.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 0.0, 1.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 0.0));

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
    highp float GLOW_ENABLE;
    highp float GLOW_RADIUS;
    highp float GLOW_STRENGTH;
    highp float PRESET_OPTION;
    highp float DISPLAY_RES;
    highp float PHOSPHOR_LAYOUT;
    highp float MASK_STRENGTH;
    highp float BRIGHTBOOST;
    highp float MONITOR_SUBPIXELS;
    highp float VSCANLINES;
    highp float H_OUTPUT_GAMMA;
    highp float H_MaskGamma;
    highp float h_curvature;
    highp float h_shape;
    highp float h_radius;
    highp float h_cornersize;
    highp float h_cornersmooth;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D CRTPass;

in highp vec2 vTexCoord;
in highp vec2 mask_profile;
layout(location = 0) out highp vec4 FragColor;
highp float r2;
highp vec2 max_size;
highp vec2 aspect;
highp float cornersize;
highp float cornersmooth;
highp vec2 overscan;

highp vec2 h_warp(inout highp vec2 uv)
{
    uv = (uv * 2.0) - vec2(1.0);
    highp vec2 cylinder = max_size * sqrt((r2 - (uv.x * uv.x)) / (r2 - ((2.0 * uv.x) * uv.x)));
    highp vec2 sphere = vec2(sqrt((r2 - 1.0) / (r2 - dot(uv, uv))));
    uv *= mix(sphere, cylinder, vec2(params.h_shape));
    return (uv * 0.5) + vec2(0.5);
}

highp float h_corner(highp vec2 uv)
{
    highp vec2 d = abs(((uv * 2.0) - vec2(1.0)) * aspect) - (aspect - vec2(cornersize));
    highp float borderline = (length(max(d, vec2(0.0))) + min(max(d.x, d.y), 0.0)) - cornersize;
    return smoothstep(cornersmooth, -cornersmooth, borderline);
}

highp vec3 get_bloom(highp sampler2D src, highp vec2 tex, highp vec2 dxy)
{
    highp vec3 bloom = vec3(0.0);
    bloom += (texture(src, tex - (dxy * 4.0)).xyz * 0.001234402996487915515899658203125);
    bloom += (texture(src, tex - (dxy * 3.0)).xyz * 0.01430468820035457611083984375);
    bloom += (texture(src, tex - (dxy * 2.0)).xyz * 0.0823177993297576904296875);
    bloom += (texture(src, tex - dxy).xyz * 0.2352355420589447021484375);
    bloom += (texture(src, tex).xyz * 0.3338151276111602783203125);
    bloom += (texture(src, tex + dxy).xyz * 0.2352355420589447021484375);
    bloom += (texture(src, tex + (dxy * 2.0)).xyz * 0.0823177993297576904296875);
    bloom += (texture(src, tex + (dxy * 3.0)).xyz * 0.01430468820035457611083984375);
    bloom += (texture(src, tex + (dxy * 4.0)).xyz * 0.001234402996487915515899658203125);
    return bloom;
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
        highp vec3 _237 = Mask(param, param_1);
        return _237;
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
                weights = _281[z];
                return weights;
            }
            else
            {
                if (phosphor_layout == 3.0)
                {
                    z = int(floor(mod(coord.x, 3.0)));
                    weights = _299[z];
                    return weights;
                }
                else
                {
                    int w;
                    if (phosphor_layout == 4.0)
                    {
                        w = int(floor(mod(coord.x, 4.0)));
                        weights = _322[w];
                        return weights;
                    }
                    else
                    {
                        if (phosphor_layout == 5.0)
                        {
                            z = int(floor(mod(coord.x, 4.0)));
                            weights = _341[z];
                            return weights;
                        }
                        else
                        {
                            if (phosphor_layout == 6.0)
                            {
                                z = int(floor(mod(coord.x, 4.0)));
                                weights = _359[z];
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
                                        weights = _407[(w * 4) + z];
                                        return weights;
                                    }
                                    else
                                    {
                                        if (phosphor_layout == 9.0)
                                        {
                                            w = int(floor(mod(coord.y, 2.0)));
                                            z = int(floor(mod(coord.x, 4.0)));
                                            weights = _435[(w * 4) + z];
                                            return weights;
                                        }
                                        else
                                        {
                                            if (phosphor_layout == 10.0)
                                            {
                                                w = int(floor(mod(coord.y, 4.0)));
                                                z = int(floor(mod(coord.x, 4.0)));
                                                weights = _463[(w * 4) + z];
                                                return weights;
                                            }
                                            else
                                            {
                                                if (phosphor_layout == 11.0)
                                                {
                                                    w = int(floor(mod(coord.y, 4.0)));
                                                    z = int(floor(mod(coord.x, 6.0)));
                                                    weights = _492[(w * 6) + z];
                                                    return weights;
                                                }
                                                else
                                                {
                                                    if (phosphor_layout == 12.0)
                                                    {
                                                        w = int(floor(mod(coord.y, 4.0)));
                                                        z = int(floor(mod(coord.x, 6.0)));
                                                        weights = _520[(w * 6) + z];
                                                        return weights;
                                                    }
                                                    else
                                                    {
                                                        if (phosphor_layout == 13.0)
                                                        {
                                                            w = int(floor(mod(coord.y, 4.0)));
                                                            z = int(floor(mod(coord.x, 8.0)));
                                                            weights = _548[(w * 8) + z];
                                                            return weights;
                                                        }
                                                        else
                                                        {
                                                            if (phosphor_layout == 14.0)
                                                            {
                                                                w = int(floor(mod(coord.y, 4.0)));
                                                                z = int(floor(mod(coord.x, 10.0)));
                                                                weights = _577[(w * 10) + z];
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
    r2 = params.h_radius * params.h_radius;
    max_size = vec2(sqrt((r2 - 2.0) / (r2 - 1.0)), 1.0);
    aspect = vec2(1.0, global.OutputSize.y / global.OutputSize.x);
    cornersize = params.h_cornersize * min(aspect.x, aspect.y);
    cornersmooth = params.h_cornersmooth / 100.0;
    overscan = vec2(1.0099999904632568359375);
    highp vec2 _776;
    if (params.h_curvature > 0.5)
    {
        highp vec2 param = vTexCoord;
        highp vec2 _783 = h_warp(param);
        _776 = _783;
    }
    else
    {
        _776 = vTexCoord;
    }
    highp vec2 uv = _776;
    highp float _791;
    if (params.h_curvature > 0.5)
    {
        highp vec2 param_1 = uv;
        _791 = h_corner(param_1);
    }
    else
    {
        _791 = 1.0;
    }
    highp float cval = _791;
    highp vec2 dy = vec2(0.0, params.GLOW_RADIUS * global.SourceSize.w);
    highp vec3 _811;
    if (params.GLOW_ENABLE > 0.5)
    {
        highp vec2 param_2 = uv;
        highp vec2 param_3 = dy;
        _811 = get_bloom(Source, param_2, param_3);
    }
    else
    {
        _811 = vec3(0.0);
    }
    highp vec3 bloom = _811;
    highp vec2 mask_coords = vTexCoord * global.OutputSize.xy;
    mask_coords = mix(mask_coords, mask_coords.yx, vec2(params.VSCANLINES));
    highp vec2 param_4 = mask_coords;
    highp float param_5 = mask_profile.x;
    highp vec3 mask = mask_weights(param_4, param_5);
    highp vec3 _849;
    if (params.MONITOR_SUBPIXELS > 0.5)
    {
        _849 = mask.zyx;
    }
    else
    {
        _849 = mask;
    }
    mask = _849;
    highp vec3 crt = texture(CRTPass, uv).xyz * params.BRIGHTBOOST;
    crt += (bloom * params.GLOW_STRENGTH);
    crt = clamp(crt, vec3(0.0), vec3(1.0));
    crt = pow(crt, vec3(1.0 / params.H_OUTPUT_GAMMA));
    crt = mask + ((vec3(1.0) - (mask * 2.0)) * pow(abs(mask - crt), ((mask * params.MASK_STRENGTH) * (params.H_MaskGamma - 1.0)) + vec3(1.0)));
    crt *= cval;
    FragColor = vec4(crt, 1.0);
}

