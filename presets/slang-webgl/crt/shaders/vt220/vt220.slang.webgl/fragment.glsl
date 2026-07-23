#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp float ntsc_toggle;
    highp float curvature;
    highp float width;
    highp float height;
    highp float smoothness;
    highp float shine;
    highp float blur_size;
    highp float dimmer;
    highp float csize;
    highp float mask;
    highp float zoom;
    highp float mask_strength;
    highp float SCANLINE_BASE_BRIGHTNESS;
    highp float SCANLINE_SINE_COMP_A;
    highp float SCANLINE_SINE_COMP_B;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D vt220_refpass;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
int mask_picker;
highp vec2 omega;

highp vec2 CurvedSurface(highp vec2 uv, highp float r)
{
    return (uv * r) / vec2(sqrt((r * r) - dot(uv, uv)));
}

highp vec2 crtCurvA(inout highp vec2 uv)
{
    highp float r = global.curvature;
    if (false)
    {
        r *= exp(0.5 - (0.0 / params.OutputSize.y));
    }
    uv = ((((uv / params.OutputSize.xy) - vec2(0.5)) / vec2(params.OutputSize.y / params.OutputSize.x, 1.0)) * 1.87999999523162841796875) * global.zoom;
    highp vec2 param = uv;
    highp float param_1 = r;
    uv = CurvedSurface(param, param_1);
    uv *= (vec2(0.5) / vec2(0.4799999892711639404296875 * global.width, 0.300000011920928955078125 * global.height));
    uv *= vec2(0.98500001430511474609375, 0.949999988079071044921875);
    uv = (uv / vec2(2.0)) + vec2(0.5);
    if (false)
    {
        uv.x -= ((0.0 / params.OutputSize.x) - 0.5);
    }
    return uv;
}

highp vec2 crtCurvB(inout highp vec2 uv, inout highp float r)
{
    r = global.curvature * r;
    if (false)
    {
        r *= exp(0.5 - (0.0 / params.OutputSize.y));
    }
    uv = ((((uv / params.OutputSize.xy) - vec2(0.5)) / vec2(params.OutputSize.y / params.OutputSize.x, 1.0)) * 2.0) * global.zoom;
    highp vec2 param = uv;
    highp float param_1 = r;
    uv = CurvedSurface(param, param_1);
    uv = (uv / vec2(2.0)) + vec2(0.5);
    if (false)
    {
        uv.x -= ((0.0 / params.OutputSize.x) - 0.5);
    }
    return uv;
}

highp vec2 getCurves(highp vec2 coord, inout highp vec2 uvC, out highp vec2 uvS, out highp vec2 uvE)
{
    highp vec2 param = coord;
    highp vec2 _1441 = crtCurvA(param);
    uvC = _1441;
    highp vec2 param_1 = coord;
    highp float param_2 = 1.0;
    highp vec2 _1445 = crtCurvB(param_1, param_2);
    uvS = _1445;
    highp vec2 param_3 = coord;
    highp float param_4 = 1.25;
    highp vec2 _1450 = crtCurvB(param_3, param_4);
    uvE = _1450;
    return uvC;
}

highp float corner(inout highp vec2 coord)
{
    coord = ((coord - vec2(0.5)) * 1.0) + vec2(0.5);
    coord = min(coord, vec2(1.0) - coord) * vec2(1.0, params.OutputSize.y / params.OutputSize.x);
    highp vec2 cdist = vec2(max(global.csize, 0.00200000009499490261077880859375));
    coord = cdist - min(coord, cdist);
    highp float dist = sqrt(dot(coord, coord));
    return clamp((cdist.x - dist) * 800.0, 0.0, 1.0);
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

highp vec3 scanline(highp vec3 res, highp vec2 coord)
{
    highp vec2 sine_comp = vec2(0.0, global.SCANLINE_SINE_COMP_B);
    highp vec3 scanline_1 = res * ((1.0 - (global.SCANLINE_SINE_COMP_B / 3.0)) + dot(sine_comp * sin(coord * omega), vec2(1.0)));
    return vec3(scanline_1.x, scanline_1.y, scanline_1.z);
}

highp vec2 crtCurvS(inout highp vec2 uv, inout highp float r)
{
    r = global.curvature * r;
    if (false)
    {
        r *= exp(0.5 - (0.0 / params.OutputSize.y));
    }
    uv = ((((uv / params.OutputSize.xy) - vec2(0.5)) / vec2(params.OutputSize.y / params.OutputSize.x, 1.0)) * 2.0) * global.zoom;
    highp vec2 param = uv;
    highp float param_1 = r;
    uv = CurvedSurface(param, param_1);
    uv = (uv / vec2(2.0)) + vec2(0.5);
    return uv;
}

highp float roundSquare(highp vec2 p, highp vec2 b, highp float r)
{
    return length(max(abs(p) - b, vec2(0.0))) - r;
}

highp float stdRS(highp vec2 uv, highp float r)
{
    highp vec2 param = uv - vec2(0.5);
    highp vec2 param_1 = vec2(0.4799999892711639404296875 * global.width, 0.300000011920928955078125 * global.height) + vec2(r);
    highp float param_2 = 0.0500000007450580596923828125;
    return roundSquare(param, param_1, param_2);
}

highp float rand(highp vec2 co)
{
    return fract(sin(dot(co, vec2(12.98980045318603515625, 78.233001708984375))) * 43758.546875);
}

highp vec2 borderReflect(inout highp vec2 p, inout highp float r)
{
    highp float eps = 9.9999997473787516355514526367188e-05;
    highp vec2 epsx = vec2(eps, 0.0);
    highp vec2 epsy = vec2(0.0, eps);
    highp vec2 b = (vec2(1.0) + vec2(r)) * 0.5;
    r /= 3.0;
    p -= vec2(0.5);
    highp vec2 param = p - epsx;
    highp vec2 param_1 = b;
    highp float param_2 = r;
    highp vec2 param_3 = p + epsx;
    highp vec2 param_4 = b;
    highp float param_5 = r;
    highp vec2 param_6 = p - epsy;
    highp vec2 param_7 = b;
    highp float param_8 = r;
    highp vec2 param_9 = p + epsy;
    highp vec2 param_10 = b;
    highp float param_11 = r;
    highp vec2 normal = vec2(roundSquare(param, param_1, param_2) - roundSquare(param_3, param_4, param_5), roundSquare(param_6, param_7, param_8) - roundSquare(param_9, param_10, param_11)) / vec2(eps);
    highp vec2 param_12 = p;
    highp vec2 param_13 = b;
    highp float param_14 = r;
    highp float d = roundSquare(param_12, param_13, param_14);
    p += vec2(0.5);
    p = vec2(1.0 - p.x, p.y);
    return p + (normal * d);
}

highp vec4 bezelGen(highp sampler2D iChannel0, highp vec2 fragCoord, highp vec4 image)
{
    highp vec4 c = vec4(0.0);
    highp vec2 param = fragCoord;
    highp vec2 param_1;
    highp vec2 param_2;
    highp vec2 param_3;
    highp vec2 _1464 = getCurves(param, param_1, param_2, param_3);
    highp vec2 uvC = param_1;
    highp vec2 uvS = param_2;
    highp vec2 uvE = param_3;
    uvC = _1464;
    highp vec4 c1 = vec4(0.0);
    highp vec4 c2 = vec4(0.0);
    highp float ambient = 0.100000001490116119384765625;
    highp vec2 param_4 = fragCoord;
    highp float param_5 = 1.0;
    highp vec2 _1476 = crtCurvS(param_4, param_5);
    highp vec2 uvSh = _1476;
    highp vec2 param_6 = uvS + vec2(0.0, 0.02999999932944774627685546875);
    highp float param_7 = 0.0;
    c1 += vec4(max(0.0, (0.660000026226043701171875 * global.shine) - distance(uvSh, vec2(0.5, 1.0))) * smoothstep((0.0040000001899898052215576171875 * global.smoothness) / 2.0, ((-0.0040000001899898052215576171875) * global.smoothness) / 2.0, stdRS(param_6, param_7)));
    highp vec2 param_8 = uvS;
    highp float param_9 = 0.0;
    c1 += vec4(max(0.0, ambient - (0.5 * distance(uvS, vec2(0.5)))) * smoothstep(0.0040000001899898052215576171875 * global.smoothness, (-0.0040000001899898052215576171875) * global.smoothness, stdRS(param_8, param_9)));
    highp vec2 param_10 = fragCoord;
    highp float param_11 = 1.25;
    highp vec2 _1532 = crtCurvS(param_10, param_11);
    uvSh = _1532;
    highp vec4 b = vec4(0.0);
    for (int i = 0; i < 12; i++)
    {
        highp vec2 param_12 = uvSh + vec2(float(i));
        highp vec2 param_13 = (uvE + vec2(1.0)) + vec2(float(i));
        b += ((clamp((vec4(0.800000011920928955078125, 0.800000011920928955078125, 0.60000002384185791015625, 0.0) + vec4(rand(param_12) * 0.0500000007450580596923828125)) - vec4(0.02500000037252902984619140625), vec4(0.0), vec4(1.0)) + vec4((rand(param_13) * 0.25) * cos(((uvSh.x - 0.5) * 3.141499996185302734375) * 1.5))) / vec4(12.0));
    }
    highp float HHW = ((0.1500000059604644775390625 * global.height) / 0.4799999892711639404296875) * global.width;
    highp vec2 param_14 = uvS;
    highp float param_15 = 0.0;
    highp vec2 param_16 = uvE;
    highp float param_17 = 0.0500000007450580596923828125;
    c1 += ((((b / vec4(3.0)) * ((1.0 + smoothstep(HHW - 0.02500000037252902984619140625, HHW + 0.02500000037252902984619140625, abs(atan(uvS.x - 0.5, uvS.y - 0.5)) / 3.141499996185302734375)) + smoothstep(HHW + 0.02500000037252902984619140625, HHW - 0.02500000037252902984619140625, abs(atan(uvS.x - 0.5, 0.5 - uvS.y)) / 3.141499996185302734375))) * smoothstep((-0.0040000001899898052215576171875) * global.smoothness, 0.0040000001899898052215576171875 * global.smoothness, stdRS(param_14, param_15))) * smoothstep(0.0040000001899898052215576171875 * global.smoothness, (-0.0040000001899898052215576171875) * global.smoothness, stdRS(param_16, param_17)));
    highp vec2 param_18 = uvE - vec2(0.5, 0.50499999523162841796875);
    highp vec2 param_19 = vec2(0.4799999892711639404296875 * global.width, 0.300000011920928955078125 * global.height) + vec2(0.0500000007450580596923828125);
    highp float param_20 = 0.0500000007450580596923828125;
    highp vec2 param_21 = uvE - vec2(0.5, 0.49500000476837158203125);
    highp vec2 param_22 = vec2(0.4799999892711639404296875 * global.width, 0.300000011920928955078125 * global.height) + vec2(0.0500000007450580596923828125);
    highp float param_23 = 0.0500000007450580596923828125;
    c1 += (((b - vec4(0.4000000059604644775390625)) * smoothstep(((-0.0040000001899898052215576171875) * global.smoothness) * 2.0, (0.0040000001899898052215576171875 * global.smoothness) * 2.0, roundSquare(param_18, param_19, param_20))) * smoothstep((0.0040000001899898052215576171875 * global.smoothness) * 2.0, ((-0.0040000001899898052215576171875) * global.smoothness) * 2.0, roundSquare(param_21, param_22, param_23)));
    highp vec2 param_24 = uvE - vec2(0.5);
    highp vec2 param_25 = vec2(0.4799999892711639404296875 * global.width, 0.300000011920928955078125 * global.height) + vec2(0.0500000007450580596923828125);
    highp float param_26 = 0.0500000007450580596923828125;
    highp vec2 param_27 = uvE - vec2(0.5);
    highp vec2 param_28 = vec2(0.4799999892711639404296875 * global.width, 0.300000011920928955078125 * global.height) + vec2(0.1500000059604644775390625);
    highp float param_29 = 0.0500000007450580596923828125;
    c1 += ((b * smoothstep((-0.0040000001899898052215576171875) * global.smoothness, 0.0040000001899898052215576171875 * global.smoothness, roundSquare(param_24, param_25, param_26))) * smoothstep(0.0040000001899898052215576171875 * global.smoothness, (-0.0040000001899898052215576171875) * global.smoothness, roundSquare(param_27, param_28, param_29)));
    highp vec2 param_30 = uvE - vec2(0.5, 0.49500000476837158203125);
    highp vec2 param_31 = vec2(0.4799999892711639404296875 * global.width, 0.300000011920928955078125 * global.height) + vec2(0.1500000059604644775390625);
    highp float param_32 = 0.0500000007450580596923828125;
    highp vec2 param_33 = uvE - vec2(0.5, 0.50499999523162841796875);
    highp vec2 param_34 = vec2(0.4799999892711639404296875 * global.width, 0.300000011920928955078125 * global.height) + vec2(0.1500000059604644775390625);
    highp float param_35 = 0.0500000007450580596923828125;
    c1 += (((b - vec4(0.4000000059604644775390625)) * smoothstep(((-0.0040000001899898052215576171875) * global.smoothness) * 2.0, (0.0040000001899898052215576171875 * global.smoothness) * 2.0, roundSquare(param_30, param_31, param_32))) * smoothstep((0.0040000001899898052215576171875 * global.smoothness) * 2.0, ((-0.0040000001899898052215576171875) * global.smoothness) * 2.0, roundSquare(param_33, param_34, param_35)));
    highp vec2 param_36 = uvC - vec2(0.5, -0.20000000298023223876953125);
    highp vec2 param_37 = vec2((0.4799999892711639404296875 * global.width) + 0.25, (0.300000011920928955078125 * global.height) - 0.1500000059604644775390625);
    highp float param_38 = 0.100000001490116119384765625;
    highp vec2 param_39 = uvE - vec2(0.5);
    highp vec2 param_40 = vec2(0.4799999892711639404296875 * global.width, 0.300000011920928955078125 * global.height) + vec2(0.1500000059604644775390625);
    highp float param_41 = 0.0500000007450580596923828125;
    c1 += (((vec4(1.0, 1.0, 1.0, 0.0) * max(0.0, 1.0 - ((2.0 * fragCoord.y) / params.OutputSize.y))) * smoothstep(-0.25, 0.25, roundSquare(param_36, param_37, param_38))) * smoothstep(((-0.0040000001899898052215576171875) * global.smoothness) * 2.0, (0.0040000001899898052215576171875 * global.smoothness) * 2.0, roundSquare(param_39, param_40, param_41)));
    ambient = 0.20000000298023223876953125;
    highp vec2 param_42 = uvS;
    highp float param_43 = 0.0;
    c2 += vec4(max(0.0, ambient - (0.300000011920928955078125 * distance(uvS, vec2(0.5)))) * smoothstep(0.0040000001899898052215576171875 * global.smoothness, (-0.0040000001899898052215576171875) * global.smoothness, stdRS(param_42, param_43)));
    highp vec2 param_44 = uvS;
    highp float param_45 = 0.0;
    highp vec2 param_46 = uvE;
    highp float param_47 = 0.0500000007450580596923828125;
    c2 += ((((vec4(0.800000011920928955078125, 0.800000011920928955078125, 0.60000002384185791015625, 0.0) * ambient) * 0.699999988079071044921875) * smoothstep((-0.0040000001899898052215576171875) * global.smoothness, 0.0040000001899898052215576171875 * global.smoothness, stdRS(param_44, param_45))) * smoothstep(0.0040000001899898052215576171875 * global.smoothness, (-0.0040000001899898052215576171875) * global.smoothness, stdRS(param_46, param_47)));
    highp vec2 param_48 = uvE;
    highp float param_49 = 0.0500000007450580596923828125;
    highp vec2 param_50 = uvE;
    highp float param_51 = 0.0500000007450580596923828125;
    c2 -= ((vec4(0.800000011920928955078125, 0.800000011920928955078125, 0.60000002384185791015625, 0.0) * smoothstep(((-0.0040000001899898052215576171875) * global.smoothness) * 2.0, (0.0040000001899898052215576171875 * global.smoothness) * 10.0, stdRS(param_48, param_49))) * smoothstep((0.0040000001899898052215576171875 * global.smoothness) * 2.0, ((-0.0040000001899898052215576171875) * global.smoothness) * 2.0, stdRS(param_50, param_51)));
    highp vec2 param_52 = uvE;
    highp float param_53 = 0.0500000007450580596923828125;
    highp vec2 param_54 = uvE;
    highp float param_55 = 0.1500000059604644775390625;
    c2 += (((vec4(0.800000011920928955078125, 0.800000011920928955078125, 0.60000002384185791015625, 0.0) * ambient) * smoothstep((-0.0040000001899898052215576171875) * global.smoothness, 0.0040000001899898052215576171875 * global.smoothness, stdRS(param_52, param_53))) * smoothstep(0.0040000001899898052215576171875 * global.smoothness, (-0.0040000001899898052215576171875) * global.smoothness, stdRS(param_54, param_55)));
    for (int i_1 = 0; i_1 < 5; i_1++)
    {
        highp vec2 param_56 = uvC + vec2(float(i_1));
        highp vec2 param_57 = (uvC + vec2(float(i_1))) + vec2(0.100000001490116119384765625);
        highp vec2 param_58 = uvC + (((vec2(rand(param_56), rand(param_57)) - vec2(0.5)) * 0.039999999105930328369140625) * global.blur_size);
        highp float param_59 = 0.0500000007450580596923828125;
        highp vec2 _2027 = borderReflect(param_58, param_59);
        highp vec2 uvR = _2027;
        highp vec2 param_60 = uvS;
        highp float param_61 = 0.0;
        highp vec2 param_62 = uvE;
        highp float param_63 = 0.0500000007450580596923828125;
        c2 += (((((vec4(0.75, 0.75, 0.75, 0.0) - (vec4(0.800000011920928955078125, 0.800000011920928955078125, 0.60000002384185791015625, 0.0) * ambient)) * texture(iChannel0, vec2(1.0) - vec2(uvR.x, uvR.y))) / vec4(5.0)) * smoothstep((-0.0040000001899898052215576171875) * global.smoothness, 0.0040000001899898052215576171875 * global.smoothness, stdRS(param_60, param_61))) * smoothstep(0.0040000001899898052215576171875 * global.smoothness, (-0.0040000001899898052215576171875) * global.smoothness, stdRS(param_62, param_63)));
    }
    c = mix(c2, c1, vec4(global.dimmer));
    bool _2081 = uvC.x > 0.0;
    bool _2087;
    if (_2081)
    {
        _2087 = uvC.x < 1.0;
    }
    else
    {
        _2087 = _2081;
    }
    bool _2093;
    if (_2087)
    {
        _2093 = uvC.y > 0.0;
    }
    else
    {
        _2093 = _2087;
    }
    bool _2099;
    if (_2093)
    {
        _2099 = uvC.y < 1.0;
    }
    else
    {
        _2099 = _2093;
    }
    if (_2099)
    {
        c += image;
    }
    return c;
}

void main()
{
    mask_picker = int(global.mask);
    omega = vec2(3.1415927410125732421875 * params.OutputSize.x, 6.283185482025146484375 * params.SourceSize.y);
    highp vec2 fragCoord = vec2(vTexCoord.x, 1.0 - vTexCoord.y) * params.OutputSize.xy;
    highp vec2 param = fragCoord;
    highp vec2 param_1;
    highp vec2 param_2;
    highp vec2 param_3;
    highp vec2 _2130 = getCurves(param, param_1, param_2, param_3);
    highp vec2 uvC = param_1;
    highp vec2 uvS = param_2;
    highp vec2 uvE = param_3;
    uvC = _2130;
    highp vec3 _2138;
    if (global.ntsc_toggle > 0.5)
    {
        _2138 = texture(Source, vec2(uvC.x, 1.0 - uvC.y)).xyz;
    }
    else
    {
        _2138 = texture(vt220_refpass, vec2(uvC.x, 1.0 - uvC.y)).xyz;
    }
    highp vec3 sample_image = _2138;
    highp vec2 param_4 = uvC;
    highp float _2167 = corner(param_4);
    highp vec2 param_5 = gl_FragCoord.xy;
    highp float param_6 = global.mask_strength;
    int param_7 = mask_picker;
    highp vec4 image = vec4((sample_image * _2167) * mask_weights(param_5, param_6, param_7), 1.0);
    highp vec4 _2185 = image;
    highp vec3 _2189 = pow(_2185.xyz, vec3(1.13636362552642822265625));
    image.x = _2189.x;
    image.y = _2189.y;
    image.z = _2189.z;
    highp vec3 param_8 = image.xyz;
    highp vec2 param_9 = uvC;
    highp vec3 _2201 = scanline(param_8, param_9);
    image.x = _2201.x;
    image.y = _2201.y;
    image.z = _2201.z;
    highp vec4 _2213;
    if (global.ntsc_toggle > 0.5)
    {
        highp vec2 param_10 = fragCoord;
        highp vec4 param_11 = image;
        _2213 = bezelGen(Source, param_10, param_11);
    }
    else
    {
        highp vec2 param_12 = fragCoord;
        highp vec4 param_13 = image;
        _2213 = bezelGen(vt220_refpass, param_12, param_13);
    }
    FragColor = _2213;
}

