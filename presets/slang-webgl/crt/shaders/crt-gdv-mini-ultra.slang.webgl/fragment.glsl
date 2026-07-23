#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 FinalViewportSize;
    highp vec4 OutputSize;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
};

uniform UBO global;

struct Push
{
    highp float brightboost;
    highp float sat;
    highp float glow;
    highp float Size;
    highp float scanline;
    highp float beam_min;
    highp float beam_max;
    highp float h_sharp;
    highp float shadowMask;
    highp float masksize;
    highp float mcut;
    highp float maskDark;
    highp float maskLight;
    highp float CGWG;
    highp float csize;
    highp float warpX;
    highp float warpY;
    highp float gamma_out_red;
    highp float gamma_out_green;
    highp float gamma_out_blue;
    highp float vignette;
    highp float gdv_mono;
    highp float gdv_R;
    highp float gdv_G;
    highp float gdv_B;
    highp float thres;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
in highp float maskFade;

highp vec2 Warp(inout highp vec2 pos)
{
    pos = (pos * 2.0) - vec2(1.0);
    pos *= vec2(1.0 + ((pos.y * pos.y) * params.warpX), 1.0 + ((pos.x * pos.x) * params.warpY));
    return (pos * 0.5) + vec2(0.5);
}

highp vec3 Mask(inout highp vec2 pos, highp vec3 c)
{
    pos = floor(pos / vec2(params.masksize));
    highp vec3 mask = vec3(params.maskDark, params.maskDark, params.maskDark);
    if (params.shadowMask == (-1.0))
    {
        mask = vec3(1.0);
    }
    else
    {
        if (params.shadowMask == 0.0)
        {
            pos.x = fract(pos.x * 0.5);
            highp float mc = 1.0 - params.CGWG;
            if (pos.x < 0.5)
            {
                mask.x = 1.10000002384185791015625;
                mask.y = mc;
                mask.z = 1.10000002384185791015625;
            }
            else
            {
                mask.x = mc;
                mask.y = 1.10000002384185791015625;
                mask.z = mc;
            }
        }
        else
        {
            if (params.shadowMask == 1.0)
            {
                highp float line = params.maskLight;
                highp float odd = 0.0;
                if (fract(pos.x / 6.0) < 0.5)
                {
                    odd = 1.0;
                }
                if (fract((pos.y + odd) / 2.0) < 0.5)
                {
                    line = params.maskDark;
                }
                pos.x = fract(pos.x / 3.0);
                if (pos.x < 0.333000004291534423828125)
                {
                    mask.z = params.maskLight;
                }
                else
                {
                    if (pos.x < 0.66600000858306884765625)
                    {
                        mask.y = params.maskLight;
                    }
                    else
                    {
                        mask.x = params.maskLight;
                    }
                }
                mask *= line;
            }
            else
            {
                if (params.shadowMask == 2.0)
                {
                    pos.x = fract(pos.x / 3.0);
                    if (pos.x < 0.333000004291534423828125)
                    {
                        mask.z = params.maskLight;
                    }
                    else
                    {
                        if (pos.x < 0.66600000858306884765625)
                        {
                            mask.y = params.maskLight;
                        }
                        else
                        {
                            mask.x = params.maskLight;
                        }
                    }
                }
                else
                {
                    if (params.shadowMask == 3.0)
                    {
                        pos.x += (pos.y * 3.0);
                        pos.x = fract(pos.x / 6.0);
                        if (pos.x < 0.333000004291534423828125)
                        {
                            mask.z = params.maskLight;
                        }
                        else
                        {
                            if (pos.x < 0.66600000858306884765625)
                            {
                                mask.y = params.maskLight;
                            }
                            else
                            {
                                mask.x = params.maskLight;
                            }
                        }
                    }
                    else
                    {
                        if (params.shadowMask == 4.0)
                        {
                            pos = floor(pos * vec2(1.0, 0.5));
                            pos.x += (pos.y * 3.0);
                            pos.x = fract(pos.x / 6.0);
                            if (pos.x < 0.333000004291534423828125)
                            {
                                mask.z = params.maskLight;
                            }
                            else
                            {
                                if (pos.x < 0.66600000858306884765625)
                                {
                                    mask.y = params.maskLight;
                                }
                                else
                                {
                                    mask.x = params.maskLight;
                                }
                            }
                        }
                        else
                        {
                            if (params.shadowMask == 5.0)
                            {
                                highp float mx = max(max(c.x, c.y), c.z);
                                highp vec3 maskTmp = vec3(min((1.25 * max(mx - params.mcut, 0.0)) / (1.0 - params.mcut), params.maskDark + ((0.20000000298023223876953125 * (1.0 - params.maskDark)) * mx)));
                                highp float adj = ((0.800000011920928955078125 * params.maskLight) - ((0.5 * ((0.800000011920928955078125 * params.maskLight) - 1.0)) * mx)) + (0.75 * (1.0 - mx));
                                mask = maskTmp;
                                pos.x = fract(pos.x / 2.0);
                                if (pos.x < 0.5)
                                {
                                    mask.x = adj;
                                    mask.z = adj;
                                }
                                else
                                {
                                    mask.y = adj;
                                }
                            }
                            else
                            {
                                if (params.shadowMask == 6.0)
                                {
                                    highp float mx_1 = max(max(c.x, c.y), c.z);
                                    highp vec3 maskTmp_1 = vec3(min((1.33000004291534423828125 * max(mx_1 - params.mcut, 0.0)) / (1.0 - params.mcut), params.maskDark + ((0.2249999940395355224609375 * (1.0 - params.maskDark)) * mx_1)));
                                    highp float adj_1 = ((0.800000011920928955078125 * params.maskLight) - ((0.5 * ((0.800000011920928955078125 * params.maskLight) - 1.0)) * mx_1)) + (0.75 * (1.0 - mx_1));
                                    mask = maskTmp_1;
                                    pos.x = fract(pos.x / 3.0);
                                    if (pos.x < 0.333000004291534423828125)
                                    {
                                        mask.x = adj_1;
                                    }
                                    else
                                    {
                                        if (pos.x < 0.66600000858306884765625)
                                        {
                                            mask.y = adj_1;
                                        }
                                        else
                                        {
                                            mask.z = adj_1;
                                        }
                                    }
                                }
                                else
                                {
                                    if (params.shadowMask == 7.0)
                                    {
                                        highp float mc_1 = 1.0 - params.CGWG;
                                        highp float mx_2 = max(max(c.x, c.y), c.z);
                                        highp float maskTmp_2 = min((1.60000002384185791015625 * max(mx_2 - params.mcut, 0.0)) / (1.0 - params.mcut), mc_1);
                                        mask = vec3(maskTmp_2);
                                        pos.x = fract(pos.x / 2.0);
                                        if (pos.x < 0.5)
                                        {
                                            mask = vec3(1.0 + (0.60000002384185791015625 * (1.0 - mx_2)));
                                        }
                                    }
                                    else
                                    {
                                        if (params.shadowMask == 8.0)
                                        {
                                            highp float line_1 = params.maskLight;
                                            highp float odd_1 = 0.0;
                                            if (fract(pos.x / 4.0) < 0.5)
                                            {
                                                odd_1 = 1.0;
                                            }
                                            if (fract((pos.y + odd_1) / 2.0) < 0.5)
                                            {
                                                line_1 = params.maskDark;
                                            }
                                            pos.x = fract(pos.x / 2.0);
                                            if (pos.x < 0.5)
                                            {
                                                mask.x = params.maskLight;
                                                mask.z = params.maskLight;
                                            }
                                            else
                                            {
                                                mask.y = params.maskLight;
                                            }
                                            mask *= line_1;
                                        }
                                        else
                                        {
                                            if (params.shadowMask == 9.0)
                                            {
                                                highp vec3 Mask_1 = vec3(params.maskDark);
                                                highp float bright = params.maskLight;
                                                highp float left = 0.0;
                                                if (fract(pos.x / 6.0) < 0.5)
                                                {
                                                    left = 1.0;
                                                }
                                                highp float m = fract(pos.x / 3.0);
                                                if (m < 0.33329999446868896484375)
                                                {
                                                    Mask_1.z = 0.89999997615814208984375;
                                                }
                                                else
                                                {
                                                    if (m < 0.6665999889373779296875)
                                                    {
                                                        Mask_1.y = 0.89999997615814208984375;
                                                    }
                                                    else
                                                    {
                                                        Mask_1.x = 0.89999997615814208984375;
                                                    }
                                                }
                                                bool _647 = (mod(pos.y, 2.0) == 1.0) && (left == 1.0);
                                                bool _658;
                                                if (!_647)
                                                {
                                                    _658 = (mod(pos.y, 2.0) == 0.0) && (left == 0.0);
                                                }
                                                else
                                                {
                                                    _658 = _647;
                                                }
                                                if (_658)
                                                {
                                                    Mask_1 *= bright;
                                                }
                                                return Mask_1;
                                            }
                                            else
                                            {
                                                if (params.shadowMask == 10.0)
                                                {
                                                    highp vec3 Mask_2 = vec3(params.maskDark);
                                                    highp float line_2 = params.maskLight;
                                                    highp float odd_2 = 0.0;
                                                    if (fract(pos.x / 6.0) < 0.5)
                                                    {
                                                        odd_2 = 1.0;
                                                    }
                                                    if (fract((pos.y + odd_2) / 2.0) < 0.5)
                                                    {
                                                        line_2 = 1.0;
                                                    }
                                                    highp float m_1 = fract(pos.x / 3.0);
                                                    highp float y = fract(pos.y / 2.0);
                                                    if (m_1 > 0.33329999446868896484375)
                                                    {
                                                        Mask_2.x = 1.0;
                                                        Mask_2.z = 1.0;
                                                    }
                                                    else
                                                    {
                                                        if (m_1 > 0.6665999889373779296875)
                                                        {
                                                            Mask_2.y = 1.0;
                                                        }
                                                        else
                                                        {
                                                            Mask_2 = vec3(params.mcut);
                                                        }
                                                    }
                                                    if (m_1 > 0.333000004291534423828125)
                                                    {
                                                        Mask_2 *= line_2;
                                                    }
                                                    return Mask_2;
                                                }
                                                else
                                                {
                                                    if (params.shadowMask == 11.0)
                                                    {
                                                        highp vec3 Mask_3 = vec3(params.maskDark);
                                                        pos.x = fract(pos.x / 3.0);
                                                        if (pos.x > 0.333000004291534423828125)
                                                        {
                                                            Mask_3 = vec3(1.0);
                                                        }
                                                        return Mask_3;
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
    return mask;
}

highp float sw(highp float x, highp float l)
{
    highp float d = x;
    highp float bm = params.scanline;
    highp float b = mix(params.beam_min, params.beam_max, l);
    d = exp2((-bm) * pow(d, b));
    return d;
}

highp vec3 glow0(highp vec2 texcoord, highp vec3 col)
{
    highp vec3 sum = vec3(0.0);
    highp vec2 blurSize = global.SourceSize.zw;
    highp vec3 c20 = texture(Source, vec2(texcoord.x - (2.0 * blurSize.x), texcoord.y)).xyz;
    highp vec3 c10 = texture(Source, vec2(texcoord.x - blurSize.x, texcoord.y)).xyz;
    highp vec3 c11 = texture(Source, vec2(texcoord.x, texcoord.y)).xyz;
    highp vec3 c12 = texture(Source, vec2(texcoord.x + blurSize.x, texcoord.y)).xyz;
    highp vec3 c21 = texture(Source, vec2(texcoord.x + (2.0 * blurSize.x), texcoord.y)).xyz;
    highp vec3 c22 = texture(Source, vec2(texcoord.x - (2.0 * blurSize.x), texcoord.y - blurSize.y)).xyz;
    highp vec3 c23 = texture(Source, vec2(texcoord.x - blurSize.x, texcoord.y - (2.0 * blurSize.y))).xyz;
    highp vec3 c13 = texture(Source, vec2(texcoord.x - blurSize.x, texcoord.y - blurSize.y)).xyz;
    highp vec3 c14 = texture(Source, vec2(texcoord.x + blurSize.x, texcoord.y + blurSize.y)).xyz;
    highp vec3 c24 = texture(Source, vec2(texcoord.x + blurSize.x, texcoord.y + (2.0 * blurSize.y))).xyz;
    highp vec3 c25 = texture(Source, vec2(texcoord.x + (2.0 * blurSize.x), texcoord.y + blurSize.y)).xyz;
    highp vec3 c26 = texture(Source, vec2(texcoord.x - (2.0 * blurSize.x), texcoord.y + blurSize.y)).xyz;
    highp vec3 c27 = texture(Source, vec2(texcoord.x - blurSize.x, texcoord.y + (2.0 * blurSize.y))).xyz;
    highp vec3 c15 = texture(Source, vec2(texcoord.x - blurSize.x, texcoord.y + blurSize.y)).xyz;
    highp vec3 c16 = texture(Source, vec2(texcoord.x + blurSize.x, texcoord.y - blurSize.y)).xyz;
    highp vec3 c28 = texture(Source, vec2(texcoord.x + blurSize.x, texcoord.y - (2.0 * blurSize.y))).xyz;
    highp vec3 c29 = texture(Source, vec2(texcoord.x + (2.0 * blurSize.x), texcoord.y - blurSize.y)).xyz;
    highp vec3 c30 = texture(Source, vec2(texcoord.x, texcoord.y - (2.0 * blurSize.y))).xyz;
    highp vec3 c17 = texture(Source, vec2(texcoord.x, texcoord.y - blurSize.y)).xyz;
    highp vec3 c18 = texture(Source, vec2(texcoord.x, texcoord.y + blurSize.y)).xyz;
    highp vec3 c31 = texture(Source, vec2(texcoord.x, texcoord.y + (2.0 * blurSize.y))).xyz;
    sum = (((c11 * 3.0) + ((((((((c10 + c12) + c13) + c14) + c15) + c16) + c17) + c18) * 2.5)) + ((((((((((((c20 + c21) + c22) + c23) + c24) + c25) + c26) + c27) + c28) + c29) + c30) + c31) * 1.5)) / vec3(45.0);
    return sum * params.glow;
}

highp vec3 saturation(highp vec3 textureColor)
{
    highp float lum = length(textureColor) * 0.57749998569488525390625;
    highp vec3 luminanceWeighting = vec3(0.300000011920928955078125, 0.60000002384185791015625, 0.100000001490116119384765625);
    if (lum < 0.5)
    {
        luminanceWeighting = (luminanceWeighting * luminanceWeighting) + (luminanceWeighting * luminanceWeighting);
    }
    highp float luminance = dot(textureColor, luminanceWeighting);
    highp vec3 greyScaleColor = vec3(luminance);
    highp vec3 color1 = mix(greyScaleColor, textureColor, vec3(params.sat));
    return color1;
}

highp mat3 vign(highp float l)
{
    highp vec2 vpos = vTexCoord;
    vpos *= (vec2(1.0) - vpos);
    highp float vig = (vpos.x * vpos.y) * 45.0;
    vig = min(pow(vig, 0.1500000059604644775390625), 1.0);
    if (params.vignette == 0.0)
    {
        vig = 1.0;
    }
    return mat3(vec3(vig, 0.0, 0.0), vec3(0.0, vig, 0.0), vec3(0.0, 0.0, vig));
}

highp vec3 toGrayscale(highp vec3 color)
{
    highp float average = ((color.x + color.y) + color.z) / 3.0;
    return vec3(average);
}

highp vec3 colorize(highp vec3 grayscale, highp vec3 color)
{
    return grayscale * color;
}

void main()
{
    highp vec2 param = vTexCoord;
    highp vec2 _1300 = Warp(param);
    highp vec2 pos = _1300;
    highp vec4 SourceSize = global.SourceSize;
    highp vec2 ps = SourceSize.zw;
    highp vec2 OGL2Pos = pos * SourceSize.xy;
    highp vec2 fp = fract(OGL2Pos);
    highp vec2 dx = vec2(ps.x, 0.0);
    highp vec2 dy = vec2(0.0, ps.y);
    highp vec2 pC4 = (floor(OGL2Pos) * ps) + (ps * 0.5);
    highp vec3 ul = texture(Source, pC4).xyz;
    highp vec3 ur = texture(Source, pC4 + dx).xyz;
    highp vec3 dl = texture(Source, pC4 + dy).xyz;
    highp vec3 dr = texture(Source, pC4 + ps).xyz;
    highp float lx = fp.x;
    lx = pow(lx, params.h_sharp);
    highp float rx = 1.0 - fp.x;
    rx = pow(rx, params.h_sharp);
    highp vec3 color1 = ((ur * lx) + (ul * rx)) / vec3(lx + rx);
    highp vec3 color2 = ((dr * lx) + (dl * rx)) / vec3(lx + rx);
    highp float f = fp.y;
    highp float luma1 = ((color1.x * 0.300000011920928955078125) + (color1.y * 0.60000002384185791015625)) + (color1.z * 0.100000001490116119384765625);
    highp float luma2 = ((color2.x * 0.300000011920928955078125) + (color2.y * 0.60000002384185791015625)) + (color2.z * 0.100000001490116119384765625);
    color1 = (pow(color1, vec3(2.7999999523162841796875)) * 2.0) - pow(color1, vec3(3.599999904632568359375));
    color2 = (pow(color2, vec3(2.7999999523162841796875)) * 2.0) - pow(color2, vec3(3.599999904632568359375));
    highp vec2 param_1 = vTexCoord * global.OutputSize.xy;
    highp vec3 param_2 = color1;
    highp vec3 _1452 = Mask(param_1, param_2);
    color1 *= mix(_1452, vec3(1.0), vec3(luma1 * params.thres));
    highp vec2 param_3 = vTexCoord * global.OutputSize.xy;
    highp vec3 param_4 = color2;
    highp vec3 _1470 = Mask(param_3, param_4);
    color2 *= mix(_1470, vec3(1.0), vec3(luma2 * params.thres));
    highp float param_5 = f;
    highp float param_6 = luma1;
    highp float param_7 = 1.0 - f;
    highp float param_8 = luma2;
    highp vec3 color = (color1 * sw(param_5, param_6)) + (color2 * sw(param_7, param_8));
    highp vec4 OriginalSize = global.OriginalSize;
    if (OriginalSize.y >= 400.0)
    {
        color = (color1 + color2) / vec3(2.0);
    }
    color = min(color, vec3(1.0));
    highp float lum = ((color.x * 0.300000011920928955078125) + (color.y * 0.60000002384185791015625)) + (color.z * 0.100000001490116119384765625);
    color = pow(color, vec3(1.0 / params.gamma_out_red, 1.0, 1.0));
    color = pow(color, vec3(1.0, 1.0 / params.gamma_out_green, 1.0));
    color = pow(color, vec3(1.0, 1.0, 1.0 / params.gamma_out_blue));
    highp vec2 param_9 = pC4;
    highp vec3 param_10 = color;
    color += glow0(param_9, param_10);
    color *= mix(1.0, params.brightboost, lum);
    highp vec3 param_11 = color;
    color = saturation(param_11);
    highp float param_12 = lum;
    color *= vign(param_12);
    if (params.gdv_mono == 1.0)
    {
        highp vec3 param_13 = color;
        highp vec3 col1 = toGrayscale(param_13);
        highp vec3 c = vec3(params.gdv_R, params.gdv_G, params.gdv_B);
        highp vec3 param_14 = col1;
        highp vec3 param_15 = c;
        color = colorize(param_14, param_15);
    }
    else
    {
        color = color;
    }
    FragColor = vec4(color, 1.0);
}

