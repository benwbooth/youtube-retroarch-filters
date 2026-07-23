#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp vec4 FinalViewportSize;
    highp vec4 internal1Size;
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp float phosphor_power;
    highp float phosphor_amplitude;
    highp float CRTgamma;
    highp float width;
    highp float aspect_x;
    highp float aspect_y;
    highp float d;
    highp float R;
    highp float angle_x;
    highp float angle_y;
    highp float aperture_strength;
    highp float aperture_brightboost;
    highp float halation;
    highp float curvature;
    highp float cornersize;
    highp float cornersmooth;
    highp float overscan_x;
    highp float overscan_y;
    highp float monitorgamma;
    highp float mask_type;
    highp float SHARPER;
    highp float scanline_weight;
    highp float geom_lum;
    highp float interlace_detect;
    highp float rasterbloom_smooth;
    highp float rasterbloom;
};

uniform Push params;

uniform highp sampler2D internal1;
uniform highp sampler2D blur_texture;
uniform highp sampler2D aperture;
uniform highp sampler2D slot;
uniform highp sampler2D delta;
uniform highp sampler2D phosphor;

in highp vec2 v_texCoord;
in highp vec3 v_stretch;
in highp vec2 v_sinangle;
in highp vec2 v_cosangle;
in highp vec2 ilfac;
in highp vec2 TextureSize;
in highp vec2 v_one;
layout(location = 0) out highp vec4 FragColor;
highp vec2 aspect;
highp vec2 angle;
highp vec2 overscan;
int mask_picker;
highp vec4 blurwidth;

highp float intersect(highp vec2 xy, highp vec2 sinangle, highp vec2 cosangle)
{
    highp float A = dot(xy, xy) + (params.d * params.d);
    highp float B = 2.0 * ((params.R * (dot(xy, sinangle) - ((params.d * cosangle.x) * cosangle.y))) - (params.d * params.d));
    highp float C = (params.d * params.d) + ((((2.0 * params.R) * params.d) * cosangle.x) * cosangle.y);
    return ((-B) - sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
}

highp vec2 bkwtrans(highp vec2 xy, highp vec2 sinangle, highp vec2 cosangle)
{
    highp vec2 param = xy;
    highp vec2 param_1 = sinangle;
    highp vec2 param_2 = cosangle;
    highp float c = intersect(param, param_1, param_2);
    highp vec2 pt = vec2(c) * xy;
    pt -= (vec2(-params.R) * sinangle);
    pt /= vec2(params.R);
    highp vec2 tang = sinangle / cosangle;
    highp vec2 poc = pt / cosangle;
    highp float A = dot(tang, tang) + 1.0;
    highp float B = (-2.0) * dot(poc, tang);
    highp float C = dot(poc, poc) - 1.0;
    highp float a = ((-B) + sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    highp vec2 uv = (pt - (sinangle * a)) / cosangle;
    highp float r = max(abs(params.R * acos(a)), 9.9999997473787516355514526367188e-06);
    return (uv * r) / vec2(sin(r / params.R));
}

highp vec2 transform(inout highp vec2 coord, highp vec3 stretch, highp vec2 sinangle, highp vec2 cosangle)
{
    coord = (((coord - vec2(0.5)) * aspect) * stretch.z) + stretch.xy;
    highp vec2 param = coord;
    highp vec2 param_1 = sinangle;
    highp vec2 param_2 = cosangle;
    return ((bkwtrans(param, param_1, param_2) / overscan) / aspect) + vec2(0.5);
}

highp float corner(inout highp vec2 coord)
{
    coord = ((coord - vec2(0.5)) * overscan) + vec2(0.5);
    coord = min(coord, vec2(1.0) - coord) * aspect;
    highp vec2 cdist = vec2(params.cornersize);
    coord = cdist - min(coord, cdist);
    highp float dist = sqrt(dot(coord, coord));
    return clamp((max(cdist.x, 0.001000000047497451305389404296875) - dist) * params.cornersmooth, 0.0, 1.0);
}

highp vec4 TEX2D(highp vec2 c)
{
    highp vec2 underscan = step(vec2(0.0), c) * step(vec2(0.0), vec2(1.0) - c);
    highp vec4 col = texture(internal1, c) * vec4(underscan.x * underscan.y);
    col = pow(col, vec4(params.CRTgamma));
    return col;
}

highp vec4 scanlineWeights(highp float _distance, highp vec4 color)
{
    highp vec4 wid = vec4(2.0) + (pow(color, vec4(4.0)) * 2.0);
    highp vec4 weights = vec4(_distance / params.scanline_weight);
    return (exp(-pow(weights * inversesqrt(wid * 0.5), wid)) * (params.geom_lum + 1.39999997615814208984375)) / (vec4(0.60000002384185791015625) + (wid * 0.20000000298023223876953125));
}

highp vec3 texblur(inout highp vec2 c)
{
    highp vec3 col = pow(texture(blur_texture, c).xyz, vec3(params.CRTgamma));
    highp float w = blurwidth.x / 320.0;
    c = (min(c, vec2(1.0) - c) * aspect) * vec2(1.0 / w);
    highp vec2 e2c = exp((-c) * c);
    c = (((step(vec2(0.0), c) - vec2(0.5)) * sqrt(vec2(1.0) - e2c)) * (vec2(1.0) + (vec2(0.174899995326995849609375) * e2c))) + vec2(0.5);
    return col * vec3(c.x * c.y);
}

highp vec3 mask_weights_alpha(highp vec2 coord, highp float mask_intensity, int phosphor_layout, out highp float alpha)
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
    alpha = 1.0;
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
            alpha = 0.5;
            return weights;
        }
        else
        {
            if (phosphor_layout == 2)
            {
                highp vec3 inverse_aperture = mix(green, magenta, vec3(floor(mod(coord.x, 2.0))));
                weights = mix(aperture_weights, inverse_aperture, vec3(floor(mod(coord.y, 2.0))));
                alpha = 0.5;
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
                    alpha = 0.3333333432674407958984375;
                    return weights;
                }
                else
                {
                    if (phosphor_layout == 4)
                    {
                        weights = mix(yellow, blue, vec3(floor(mod(coord.x, 2.0))));
                        alpha = 0.5;
                        return weights;
                    }
                    else
                    {
                        if (phosphor_layout == 5)
                        {
                            highp vec3 inverse_aperture_1 = mix(blue, yellow, vec3(floor(mod(coord.x, 2.0))));
                            weights = mix(mix(yellow, blue, vec3(floor(mod(coord.x, 2.0)))), inverse_aperture_1, vec3(floor(mod(coord.y, 2.0))));
                            alpha = 0.5;
                            return weights;
                        }
                        else
                        {
                            if (phosphor_layout == 6)
                            {
                                highp vec3 ap4[4] = vec3[](red, green, blue, black);
                                z = int(floor(mod(coord.x, 4.0)));
                                weights = ap4[z];
                                alpha = 0.25;
                                return weights;
                            }
                            else
                            {
                                if (phosphor_layout == 7)
                                {
                                    highp vec3 ap3[5] = vec3[](red, magenta, blue, green, green);
                                    z = int(floor(mod(coord.x, 5.0)));
                                    weights = ap3[z];
                                    alpha = 0.4000000059604644775390625;
                                    return weights;
                                }
                                else
                                {
                                    if (phosphor_layout == 8)
                                    {
                                        highp vec3 big_ap[7] = vec3[](red, red, yellow, green, cyan, blue, blue);
                                        w = int(floor(mod(coord.x, 7.0)));
                                        weights = big_ap[w];
                                        alpha = 0.4444444477558135986328125;
                                        return weights;
                                    }
                                    else
                                    {
                                        if (phosphor_layout == 9)
                                        {
                                            highp vec3 big_ap_rgb[4] = vec3[](red, yellow, cyan, blue);
                                            w = int(floor(mod(coord.x, 4.0)));
                                            weights = big_ap_rgb[w];
                                            alpha = 0.5;
                                            return weights;
                                        }
                                        else
                                        {
                                            if (phosphor_layout == 10)
                                            {
                                                highp vec3 big_ap_rbg[4] = vec3[](red, magenta, cyan, green);
                                                w = int(floor(mod(coord.x, 4.0)));
                                                weights = big_ap_rbg[w];
                                                alpha = 0.5;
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
                                                    alpha = 0.25;
                                                    return weights;
                                                }
                                                else
                                                {
                                                    if (phosphor_layout == 12)
                                                    {
                                                        highp vec3 delta_1[8] = vec3[](red, yellow, cyan, blue, cyan, blue, red, yellow);
                                                        w = int(floor(mod(coord.y, 2.0)));
                                                        z = int(floor(mod(coord.x, 4.0)));
                                                        weights = delta_1[(w * 4) + z];
                                                        alpha = 0.5;
                                                        return weights;
                                                    }
                                                    else
                                                    {
                                                        if (phosphor_layout == 13)
                                                        {
                                                            highp vec3 delta_2[16] = vec3[](red, yellow, cyan, blue, red, yellow, cyan, blue, cyan, blue, red, yellow, cyan, blue, red, yellow);
                                                            w = int(floor(mod(coord.y, 4.0)));
                                                            z = int(floor(mod(coord.x, 4.0)));
                                                            weights = delta_2[(w * 4) + z];
                                                            alpha = 0.5;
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
                                                                alpha = 0.22222222387790679931640625;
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
                                                                    alpha = 0.375;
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
                                                                        alpha = 0.388888895511627197265625;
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
                                                                            alpha = 0.300000011920928955078125;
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
                                                                                alpha = 0.300000011920928955078125;
                                                                                return weights;
                                                                            }
                                                                            else
                                                                            {
                                                                                if (phosphor_layout == 19)
                                                                                {
                                                                                    highp vec3 slot_1[84] = vec3[](red, red, yellow, green, cyan, blue, blue, red, red, yellow, green, cyan, blue, blue, red, red, yellow, green, cyan, blue, blue, red, red, yellow, green, cyan, blue, blue, red, red, yellow, green, cyan, blue, blue, black, black, black, black, black, black, black, red, red, yellow, green, cyan, blue, blue, red, red, yellow, green, cyan, blue, blue, red, red, yellow, green, cyan, blue, blue, red, red, yellow, green, cyan, blue, blue, black, black, black, black, black, black, black, black, red, red, yellow, green, cyan, blue);
                                                                                    w = int(floor(mod(coord.y, 6.0)));
                                                                                    z = int(floor(mod(coord.x, 14.0)));
                                                                                    weights = slot_1[(w * 14) + z];
                                                                                    alpha = 0.3531745970249176025390625;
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
                                                                                        alpha = 0.375;
                                                                                        return weights;
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                        if (phosphor_layout == 21)
                                                                                        {
                                                                                            highp vec3 slot_2[32] = vec3[](red, green, blue, black, red, green, blue, black, red, green, blue, black, black, black, black, black, red, green, blue, black, red, green, blue, black, black, black, black, black, red, green, blue, black);
                                                                                            w = int(floor(mod(coord.y, 4.0)));
                                                                                            z = int(floor(mod(coord.x, 8.0)));
                                                                                            weights = slot_2[(w * 8) + z];
                                                                                            alpha = 0.21875;
                                                                                            return weights;
                                                                                        }
                                                                                        else
                                                                                        {
                                                                                            if (phosphor_layout == 22)
                                                                                            {
                                                                                                highp vec3 bw3[3] = vec3[](black, white, white);
                                                                                                z = int(floor(mod(coord.x, 3.0)));
                                                                                                weights = bw3[z];
                                                                                                alpha = 0.666666686534881591796875;
                                                                                                return weights;
                                                                                            }
                                                                                            else
                                                                                            {
                                                                                                if (phosphor_layout == 23)
                                                                                                {
                                                                                                    highp vec3 bw4[4] = vec3[](black, black, white, white);
                                                                                                    z = int(floor(mod(coord.x, 4.0)));
                                                                                                    weights = bw4[z];
                                                                                                    alpha = 0.5;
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
                                                                                                        alpha = 0.4000000059604644775390625;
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

void main()
{
    aspect = vec2(params.aspect_x, params.aspect_y);
    angle = vec2(params.angle_x, params.angle_y);
    overscan = vec2(params.overscan_x, params.overscan_y);
    mask_picker = int(params.mask_type);
    blurwidth = vec4(params.width);
    highp vec2 xy;
    if (params.curvature > 0.5)
    {
        highp vec2 param = v_texCoord;
        highp vec3 param_1 = v_stretch;
        highp vec2 param_2 = v_sinangle;
        highp vec2 param_3 = v_cosangle;
        highp vec2 _1422 = transform(param, param_1, param_2, param_3);
        xy = _1422;
    }
    else
    {
        xy = ((v_texCoord - vec2(0.5)) / overscan) + vec2(0.5);
    }
    highp vec2 param_4 = xy;
    highp float _1432 = corner(param_4);
    highp float cval = _1432;
    highp float avgbright = dot(textureLod(blur_texture, vec2(1.0), 9.0).xyz, vec3(1.0)) / 3.0;
    highp float rbloom = 1.0 - ((params.rasterbloom / 10.0) * (avgbright - 0.5));
    xy = ((xy - vec2(0.5)) * rbloom) + vec2(0.5);
    highp vec2 xy0 = xy;
    highp float _1466;
    if ((ilfac.y * params.interlace_detect) > 1.5)
    {
        _1466 = mod(float(global.FrameCount), 2.0);
    }
    else
    {
        _1466 = 0.0;
    }
    highp vec2 ilvec = vec2(0.0, _1466);
    highp vec2 ratio_scale = (((xy * TextureSize) - vec2(0.5)) + ilvec) / ilfac;
    highp float oversample_filter = fwidth(ratio_scale.y);
    highp vec2 uv_ratio = fract(ratio_scale);
    xy = (((floor(ratio_scale) * ilfac) + vec2(0.5)) - ilvec) / TextureSize;
    highp vec4 coeffs = vec4(1.0 + uv_ratio.x, uv_ratio.x, 1.0 - uv_ratio.x, 2.0 - uv_ratio.x) * 3.1415927410125732421875;
    coeffs = max(abs(coeffs), vec4(9.9999997473787516355514526367188e-06));
    coeffs = ((sin(coeffs) * 2.0) * sin(coeffs / vec4(2.0))) / (coeffs * coeffs);
    coeffs /= vec4(dot(coeffs, vec4(1.0)));
    highp vec2 param_5 = xy + vec2(-v_one.x, 0.0);
    highp vec2 param_6 = xy;
    highp vec2 param_7 = xy + vec2(v_one.x, 0.0);
    highp vec2 param_8 = xy + vec2(2.0 * v_one.x, 0.0);
    highp vec4 col = clamp((((TEX2D(param_5) * coeffs.x) + (TEX2D(param_6) * coeffs.y)) + (TEX2D(param_7) * coeffs.z)) + (TEX2D(param_8) * coeffs.w), vec4(0.0), vec4(1.0));
    highp vec2 param_9 = xy + vec2(-v_one.x, v_one.y);
    highp vec2 param_10 = xy + vec2(0.0, v_one.y);
    highp vec2 param_11 = xy + v_one;
    highp vec2 param_12 = xy + vec2(2.0 * v_one.x, v_one.y);
    highp vec4 col2 = clamp((((TEX2D(param_9) * coeffs.x) + (TEX2D(param_10) * coeffs.y)) + (TEX2D(param_11) * coeffs.z)) + (TEX2D(param_12) * coeffs.w), vec4(0.0), vec4(1.0));
    highp float param_13 = uv_ratio.y;
    highp vec4 param_14 = col;
    highp vec4 weights = scanlineWeights(param_13, param_14);
    highp float param_15 = 1.0 - uv_ratio.y;
    highp vec4 param_16 = col2;
    highp vec4 weights2 = scanlineWeights(param_15, param_16);
    uv_ratio.y += (0.3333333432674407958984375 * oversample_filter);
    highp float param_17 = uv_ratio.y;
    highp vec4 param_18 = col;
    weights = (weights + scanlineWeights(param_17, param_18)) / vec4(3.0);
    highp float param_19 = abs(1.0 - uv_ratio.y);
    highp vec4 param_20 = col2;
    weights2 = (weights2 + scanlineWeights(param_19, param_20)) / vec4(3.0);
    uv_ratio.y -= (0.666666686534881591796875 * oversample_filter);
    highp float param_21 = abs(uv_ratio.y);
    highp vec4 param_22 = col;
    weights += (scanlineWeights(param_21, param_22) / vec4(3.0));
    highp float param_23 = abs(1.0 - uv_ratio.y);
    highp vec4 param_24 = col2;
    weights2 += (scanlineWeights(param_23, param_24) / vec4(3.0));
    highp vec3 mul_res = ((col * weights) + (col2 * weights2)).xyz;
    highp vec2 param_25 = xy0;
    highp vec3 _1725 = texblur(param_25);
    highp vec3 blur = _1725;
    mul_res = mix(mul_res, blur, vec3(params.halation)) * vec3(cval);
    mul_res = mix(mul_res, blur, vec3(params.halation)) * vec3(cval * rbloom);
    xy = fract((v_texCoord * global.OutputSize.xy) / (global.OutputSize.xy * global.SourceSize.zw));
    highp vec4 mask = vec4(1.0);
    highp vec2 param_26 = v_texCoord * global.OutputSize.xy;
    highp float param_27 = 1.0;
    int param_28 = mask_picker;
    highp float param_29;
    highp vec3 _1773 = mask_weights_alpha(param_26, param_27, param_28, param_29);
    highp float alpha = param_29;
    mask = vec4(_1773, 1.0);
    mask.w = alpha;
    highp float nbright = 255.0 - (255.0 * mask.w);
    highp float fbright = nbright / ((global.OutputSize.xy * global.SourceSize.zw).x * (global.OutputSize.xy * global.SourceSize.zw).y);
    highp float aperture_average = mix(1.0 - (params.aperture_strength * (1.0 - params.aperture_brightboost)), 1.0, fbright);
    highp vec3 clow = (vec3(1.0 - params.aperture_strength) * mul_res) + ((vec3(params.aperture_strength * params.aperture_brightboost) * mul_res) * mul_res);
    highp float ifbright = 1.0 / fbright;
    highp vec3 chi = (vec3(ifbright * aperture_average) * mul_res) - (vec3(ifbright - 1.0) * clow);
    highp vec3 cout = mix(clow, chi, mask.xyz);
    cout = pow(cout, vec3(1.0 / params.monitorgamma));
    FragColor = vec4(cout, col.w);
}

