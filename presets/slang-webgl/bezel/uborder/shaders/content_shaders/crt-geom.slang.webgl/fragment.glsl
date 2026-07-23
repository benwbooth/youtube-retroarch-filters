#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 SourceSize;
};

uniform UBO global;

struct Push
{
    uint FrameCount;
    highp float CRTgamma;
    highp float monitorgamma;
    highp float d;
    highp float R;
    highp float cornersize;
    highp float cornersmooth;
    highp float x_tilt;
    highp float y_tilt;
    highp float overscan_x;
    highp float overscan_y;
    highp float mask_type;
    highp float DOTMASK;
    highp float DOTMASK_brightboost;
    highp float SHARPER;
    highp float scanline_weight;
    highp float CURVATURE;
    highp float interlace_detect;
    highp float lum;
    highp float invert_aspect;
    highp float vertical_scanlines;
    highp float xsize;
    highp float ysize;
    highp float geom_center_x;
    highp float geom_center_y;
    highp float box_scale;
    highp float in_res_x;
    highp float in_res_y;
    highp float ub_rotate;
};

uniform Push registers;

uniform highp sampler2D Source;

in highp vec2 sinangle;
in highp vec2 cosangle;
in highp vec3 stretch;
in highp vec2 vTexCoord;
in highp vec2 ilfac;
in highp vec2 TextureSize;
in highp vec2 one;
layout(location = 0) out highp vec4 FragColor;
highp vec2 height;
highp vec2 width;
highp vec4 SourceSize;
highp vec2 ScaledOutputSize;
highp vec2 aspect;
highp vec2 overscan;

highp float intersect(highp vec2 xy)
{
    highp float A = dot(xy, xy) + (registers.d * registers.d);
    highp float B;
    highp float C;
    if (registers.vertical_scanlines < 0.5)
    {
        B = 2.0 * ((registers.R * (dot(xy, sinangle) - ((registers.d * cosangle.x) * cosangle.y))) - (registers.d * registers.d));
        C = (registers.d * registers.d) + ((((2.0 * registers.R) * registers.d) * cosangle.x) * cosangle.y);
    }
    else
    {
        B = 2.0 * ((registers.R * (dot(xy, sinangle) - ((registers.d * cosangle.y) * cosangle.x))) - (registers.d * registers.d));
        C = (registers.d * registers.d) + ((((2.0 * registers.R) * registers.d) * cosangle.y) * cosangle.x);
    }
    return ((-B) - sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
}

highp vec2 bkwtrans(highp vec2 xy)
{
    highp vec2 param = xy;
    highp float c = intersect(param);
    highp vec2 point = ((vec2(c) * xy) - (vec2(-registers.R, -registers.R) * sinangle)) / vec2(registers.R, registers.R);
    highp vec2 poc = point / cosangle;
    highp vec2 tang = sinangle / cosangle;
    highp float A = dot(tang, tang) + 1.0;
    highp float B = (-2.0) * dot(poc, tang);
    highp float C = dot(poc, poc) - 1.0;
    highp float a = ((-B) + sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    highp vec2 uv = (point - (sinangle * a)) / cosangle;
    highp float r = max(abs(registers.R * acos(a)), 9.9999997473787516355514526367188e-06);
    return (uv * r) / vec2(sin(r / registers.R));
}

highp vec2 transform(inout highp vec2 coord)
{
    coord = (((coord - vec2(0.5)) * aspect) * stretch.z) + stretch.xy;
    highp vec2 param = coord;
    return ((bkwtrans(param) / vec2(registers.overscan_x / 100.0, registers.overscan_y / 100.0)) / aspect) + vec2(0.5);
}

highp float corner(inout highp vec2 coord)
{
    coord = ((coord - vec2(0.5)) * vec2(registers.overscan_x / 100.0, registers.overscan_y / 100.0)) + vec2(0.5);
    coord = min(coord, vec2(1.0) - coord) * aspect;
    highp vec2 cdist = vec2(registers.cornersize);
    coord = cdist - min(coord, cdist);
    highp float dist = sqrt(dot(coord, coord));
    if (registers.vertical_scanlines < 0.5)
    {
        return clamp((cdist.x - dist) * registers.cornersmooth, 0.0, 1.0);
    }
    else
    {
        return clamp((cdist.y - dist) * registers.cornersmooth, 0.0, 1.0);
    }
}

highp vec4 scanlineWeights(highp float _distance, highp vec4 color)
{
    highp vec4 wid = vec4(2.0) + (pow(color, vec4(4.0)) * 2.0);
    highp vec4 weights = vec4(_distance / registers.scanline_weight);
    return (exp(-pow(weights * inversesqrt(wid * 0.5), wid)) * (registers.lum + 1.39999997615814208984375)) / (vec4(0.60000002384185791015625) + (wid * 0.20000000298023223876953125));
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
                                                        highp vec3 delta[8] = vec3[](red, yellow, cyan, blue, cyan, blue, red, yellow);
                                                        w = int(floor(mod(coord.y, 2.0)));
                                                        z = int(floor(mod(coord.x, 4.0)));
                                                        weights = delta[(w * 4) + z];
                                                        alpha = 0.5;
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
                                                                                    highp vec3 slot[84] = vec3[](red, red, yellow, green, cyan, blue, blue, red, red, yellow, green, cyan, blue, blue, red, red, yellow, green, cyan, blue, blue, red, red, yellow, green, cyan, blue, blue, red, red, yellow, green, cyan, blue, blue, black, black, black, black, black, black, black, red, red, yellow, green, cyan, blue, blue, red, red, yellow, green, cyan, blue, blue, red, red, yellow, green, cyan, blue, blue, red, red, yellow, green, cyan, blue, blue, black, black, black, black, black, black, black, black, red, red, yellow, green, cyan, blue);
                                                                                    w = int(floor(mod(coord.y, 6.0)));
                                                                                    z = int(floor(mod(coord.x, 14.0)));
                                                                                    weights = slot[(w * 14) + z];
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
                                                                                            highp vec3 slot_1[32] = vec3[](red, green, blue, black, red, green, blue, black, red, green, blue, black, black, black, black, black, red, green, blue, black, red, green, blue, black, black, black, black, black, red, green, blue, black);
                                                                                            w = int(floor(mod(coord.y, 4.0)));
                                                                                            z = int(floor(mod(coord.x, 8.0)));
                                                                                            weights = slot_1[(w * 8) + z];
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
    highp vec2 _54;
    if (registers.ysize > 0.001000000047497451305389404296875)
    {
        _54 = vec2(registers.ysize, 1.0 / registers.ysize);
    }
    else
    {
        _54 = global.SourceSize.yw;
    }
    height = _54;
    highp vec2 _80;
    if (registers.xsize > 0.001000000047497451305389404296875)
    {
        _80 = vec2(registers.xsize, 1.0 / registers.xsize);
    }
    else
    {
        _80 = global.SourceSize.xz;
    }
    width = _80;
    SourceSize = vec4(width.x, height.x, width.y, height.y);
    ScaledOutputSize = vec2(registers.in_res_x, registers.in_res_y) * registers.box_scale;
    highp float _126;
    if (registers.invert_aspect > 0.5)
    {
        _126 = 1.0;
    }
    else
    {
        _126 = 0.75;
    }
    aspect = vec2(_126);
    overscan = vec2(1.0099999904632568359375);
    highp float draw = step(max(vTexCoord.x, vTexCoord.y), 1.0) * step(0.0, min(vTexCoord.x, vTexCoord.y));
    if (draw < 0.5)
    {
        discard;
    }
    highp vec2 xy;
    if (registers.CURVATURE > 0.5)
    {
        highp vec2 param = vTexCoord;
        highp vec2 _1449 = transform(param);
        xy = _1449;
    }
    else
    {
        xy = vTexCoord;
    }
    highp vec2 param_1 = xy;
    highp float _1455 = corner(param_1);
    highp float cval = _1455 * step(0.0, fract(xy.y));
    highp vec2 ilvec;
    if (registers.vertical_scanlines < 0.5)
    {
        highp float _1475;
        if ((ilfac.y * registers.interlace_detect) > 1.5)
        {
            _1475 = mod(float(registers.FrameCount), 2.0);
        }
        else
        {
            _1475 = 0.0;
        }
        ilvec = vec2(0.0, _1475);
    }
    else
    {
        highp float _1493;
        if ((ilfac.x * registers.interlace_detect) > 1.5)
        {
            _1493 = mod(float(registers.FrameCount), 2.0);
        }
        else
        {
            _1493 = 0.0;
        }
        ilvec = vec2(_1493, 0.0);
    }
    highp vec2 ratio_scale = (((xy * TextureSize) - vec2(0.5)) + ilvec) / ilfac;
    highp vec2 uv_ratio = fract(ratio_scale);
    xy = (((floor(ratio_scale) * ilfac) + vec2(0.5)) - ilvec) / TextureSize;
    highp vec4 coeffs;
    if (registers.vertical_scanlines < 0.5)
    {
        coeffs = vec4(1.0 + uv_ratio.x, uv_ratio.x, 1.0 - uv_ratio.x, 2.0 - uv_ratio.x) * 3.1415927410125732421875;
    }
    else
    {
        coeffs = vec4(1.0 + uv_ratio.y, uv_ratio.y, 1.0 - uv_ratio.y, 2.0 - uv_ratio.y) * 3.1415927410125732421875;
    }
    coeffs = max(abs(coeffs), vec4(9.9999997473787516355514526367188e-06));
    coeffs = ((sin(coeffs) * 2.0) * sin(coeffs / vec4(2.0))) / (coeffs * coeffs);
    coeffs /= vec4(dot(coeffs, vec4(1.0)));
    highp vec4 col;
    highp vec4 col2;
    if (registers.vertical_scanlines < 0.5)
    {
        col = clamp(mat4(vec4(pow(texture(Source, xy + vec2(-one.x, 0.0)), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy + vec2(one.x, 0.0)), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy + vec2(2.0 * one.x, 0.0)), vec4(registers.CRTgamma)))) * coeffs, vec4(0.0), vec4(1.0));
        highp vec4 _1731 = mat4(vec4(pow(texture(Source, xy + vec2(-one.x, one.y)), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy + vec2(0.0, one.y)), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy + one), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy + vec2(2.0 * one.x, one.y)), vec4(registers.CRTgamma)))) * coeffs;
        col2 = clamp(_1731, vec4(0.0), vec4(1.0));
    }
    else
    {
        col = clamp(mat4(vec4(pow(texture(Source, xy + vec2(0.0, -one.y)), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy + vec2(0.0, one.y)), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy + vec2(0.0, 2.0 * one.y)), vec4(registers.CRTgamma)))) * coeffs, vec4(0.0), vec4(1.0));
        highp vec4 _1874 = mat4(vec4(pow(texture(Source, xy + vec2(one.x, -one.y)), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy + vec2(one.x, 0.0)), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy + one), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy + vec2(one.x, 2.0 * one.y)), vec4(registers.CRTgamma)))) * coeffs;
        col2 = clamp(_1874, vec4(0.0), vec4(1.0));
    }
    highp vec4 weights;
    highp vec4 weights2;
    if (registers.vertical_scanlines < 0.5)
    {
        highp float param_2 = uv_ratio.y;
        highp vec4 param_3 = col;
        weights = scanlineWeights(param_2, param_3);
        highp float param_4 = 1.0 - uv_ratio.y;
        highp vec4 param_5 = col2;
        weights2 = scanlineWeights(param_4, param_5);
        highp float filter_ = fwidth(ratio_scale.y);
        uv_ratio.y += (0.3333333432674407958984375 * filter_);
        highp float param_6 = uv_ratio.y;
        highp vec4 param_7 = col;
        weights = (weights + scanlineWeights(param_6, param_7)) / vec4(3.0);
        highp float param_8 = abs(1.0 - uv_ratio.y);
        highp vec4 param_9 = col2;
        weights2 = (weights2 + scanlineWeights(param_8, param_9)) / vec4(3.0);
        uv_ratio.y -= (0.666666686534881591796875 * filter_);
        highp float param_10 = abs(uv_ratio.y);
        highp vec4 param_11 = col;
        weights += (scanlineWeights(param_10, param_11) / vec4(3.0));
        highp float param_12 = abs(1.0 - uv_ratio.y);
        highp vec4 param_13 = col2;
        weights2 += (scanlineWeights(param_12, param_13) / vec4(3.0));
    }
    else
    {
        highp float param_14 = uv_ratio.x;
        highp vec4 param_15 = col;
        weights = scanlineWeights(param_14, param_15);
        highp float param_16 = 1.0 - uv_ratio.x;
        highp vec4 param_17 = col2;
        weights2 = scanlineWeights(param_16, param_17);
        highp float filter_1 = fwidth(ratio_scale.x);
        uv_ratio.x += (0.3333333432674407958984375 * filter_1);
        highp float param_18 = uv_ratio.x;
        highp vec4 param_19 = col;
        weights = (weights + scanlineWeights(param_18, param_19)) / vec4(3.0);
        highp float param_20 = abs(1.0 - uv_ratio.x);
        highp vec4 param_21 = col2;
        weights2 = (weights2 + scanlineWeights(param_20, param_21)) / vec4(3.0);
        uv_ratio.x -= (0.666666686534881591796875 * filter_1);
        highp float param_22 = abs(uv_ratio.x);
        highp vec4 param_23 = col;
        weights += (scanlineWeights(param_22, param_23) / vec4(3.0));
        highp float param_24 = abs(1.0 - uv_ratio.x);
        highp vec4 param_25 = col2;
        weights2 += (scanlineWeights(param_24, param_25) / vec4(3.0));
    }
    highp vec3 mul_res = ((col * weights) + (col2 * weights2)).xyz * vec3(cval);
    xy = fract((vTexCoord * global.OutputSize.xy) / (global.OutputSize.xy * global.SourceSize.zw));
    highp vec4 mask = vec4(1.0);
    highp float alpha;
    if (registers.vertical_scanlines < 0.5)
    {
        highp vec2 param_26 = vTexCoord * ScaledOutputSize;
        highp float param_27 = 1.0;
        int param_28 = int(registers.mask_type);
        highp float param_29;
        highp vec3 _2077 = mask_weights_alpha(param_26, param_27, param_28, param_29);
        alpha = param_29;
        mask = vec4(_2077, 1.0);
    }
    else
    {
        highp vec2 param_30 = vTexCoord.yx * ScaledOutputSize.yx;
        highp float param_31 = 1.0;
        int param_32 = int(registers.mask_type);
        highp float param_33;
        highp vec3 _2096 = mask_weights_alpha(param_30, param_31, param_32, param_33);
        alpha = param_33;
        mask = vec4(_2096, 1.0);
    }
    mask.w = alpha;
    highp float nbright = 255.0 - (255.0 * mask.w);
    highp float fbright = nbright / ((global.OutputSize.xy * global.SourceSize.zw).x * (global.OutputSize.xy * global.SourceSize.zw).y);
    highp float aperture_average = mix(1.0 - (registers.DOTMASK * (1.0 - registers.DOTMASK_brightboost)), 1.0, fbright);
    highp vec3 clow = (vec3(1.0 - registers.DOTMASK) * mul_res) + ((vec3(registers.DOTMASK * registers.DOTMASK_brightboost) * mul_res) * mul_res);
    highp float ifbright = 1.0 / fbright;
    highp vec3 chi = (vec3(ifbright * aperture_average) * mul_res) - (vec3(ifbright - 1.0) * clow);
    highp vec3 cout = mix(clow, chi, mask.xyz);
    mul_res = pow(cout, vec3(1.0 / registers.monitorgamma));
    FragColor = vec4(mul_res, cval);
}

