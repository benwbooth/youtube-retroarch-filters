#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp float blurx;
    highp float blury;
    highp float warpx;
    highp float warpy;
    highp float corner;
    highp float smoothness;
    highp float scanlow;
    highp float scanhigh;
    highp float beamlow;
    highp float beamhigh;
    highp float brightboost1;
    highp float brightboost2;
    highp float Shadowmask;
    highp float masksize;
    highp float MaskDark;
    highp float MaskLight;
    highp float slotmask;
    highp float slotwidth;
    highp float double_slot;
    highp float slotms;
    highp float GAMMA_OUT;
    highp float glow;
    highp float glow_str;
    highp float sat;
    highp float contrast;
    highp float nois;
    highp float WP;
    highp float inter;
    highp float vignette;
    highp float vpower;
    highp float vstr;
    highp float alloff;
    highp float postbr;
    highp float PRE_SCALE;
    highp float preserve;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float rg;
    highp float rb;
    highp float gr;
    highp float gb;
    highp float br;
    highp float bg;
    highp float Downscale;
    highp float quality;
    highp float palette_fix;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec2 Warp(inout highp vec2 pos)
{
    pos = (pos * 2.0) - vec2(1.0);
    pos *= vec2(1.0 + ((pos.y * pos.y) * global.warpx), 1.0 + ((pos.x * pos.x) * global.warpy));
    return (pos * 0.5) + vec2(0.5);
}

highp float sw(highp float y, highp float l)
{
    highp float beam = mix(global.scanlow, global.scanhigh, y);
    highp float scan = mix(global.beamlow, global.beamhigh, l);
    highp float ex = y * scan;
    return exp2(((-beam) * ex) * ex);
}

highp vec3 mask(inout highp vec2 x, highp vec3 col, highp float l)
{
    x = floor(x / vec2(global.masksize));
    if (global.Shadowmask == 0.0)
    {
        highp float m = fract(x.x * 0.4999000132083892822265625);
        if (m < 0.4999000132083892822265625)
        {
            return vec3(1.0, global.MaskDark, 1.0);
        }
        else
        {
            return vec3(global.MaskDark, 1.0, global.MaskDark);
        }
    }
    else
    {
        if (global.Shadowmask == 1.0)
        {
            highp vec3 Mask = vec3(global.MaskDark, global.MaskDark, global.MaskDark);
            highp float line = global.MaskLight;
            highp float odd = 0.0;
            if (fract(x.x / 6.0) < 0.5)
            {
                odd = 1.0;
            }
            if (fract((x.y + odd) / 2.0) < 0.5)
            {
                line = global.MaskDark;
            }
            highp float m_1 = fract(x.x / 3.0);
            if (m_1 < 0.333000004291534423828125)
            {
                Mask.z = global.MaskLight;
            }
            else
            {
                if (m_1 < 0.66600000858306884765625)
                {
                    Mask.y = global.MaskLight;
                }
                else
                {
                    Mask.x = global.MaskLight;
                }
            }
            Mask *= line;
            return Mask;
        }
        else
        {
            if (global.Shadowmask == 2.0)
            {
                highp float m_2 = fract(x.x * 0.33329999446868896484375);
                if (m_2 < 0.33329999446868896484375)
                {
                    return vec3(global.MaskDark, global.MaskDark, global.MaskLight);
                }
                if (m_2 < 0.6665999889373779296875)
                {
                    return vec3(global.MaskDark, global.MaskLight, global.MaskDark);
                }
                else
                {
                    return vec3(global.MaskLight, global.MaskDark, global.MaskDark);
                }
            }
        }
    }
    if (global.Shadowmask == 3.0)
    {
        highp float m_3 = fract(x.x * 0.5);
        if (m_3 < 0.5)
        {
            return vec3(1.0);
        }
        else
        {
            return vec3(global.MaskDark, global.MaskDark, global.MaskDark);
        }
    }
    else
    {
        if (global.Shadowmask == 4.0)
        {
            highp vec3 Mask_1 = col;
            highp float line_1 = global.MaskLight;
            highp float odd_1 = 0.0;
            if (fract(x.x / 4.0) < 0.5)
            {
                odd_1 = 1.0;
            }
            if (fract((x.y + odd_1) / 2.0) < 0.5)
            {
                line_1 = global.MaskDark;
            }
            highp float m_4 = fract(x.x / 2.0);
            if (m_4 < 0.5)
            {
                Mask_1.x = 1.0;
                Mask_1.z = 1.0;
            }
            else
            {
                Mask_1.y = 1.0;
            }
            Mask_1 *= line_1;
            return Mask_1;
        }
        else
        {
            if (global.Shadowmask == 5.0)
            {
                highp vec3 Mask_2 = vec3(1.0);
                if (fract(x.x / 4.0) < 0.5)
                {
                    if (fract(x.y / 3.0) < 0.66600000858306884765625)
                    {
                        if (fract(x.x / 2.0) < 0.5)
                        {
                            Mask_2 = vec3(1.0, global.MaskDark, 1.0);
                        }
                        else
                        {
                            Mask_2 = vec3(global.MaskDark, 1.0, global.MaskDark);
                        }
                    }
                    else
                    {
                        Mask_2 *= l;
                    }
                }
                else
                {
                    if (fract(x.x / 4.0) >= 0.5)
                    {
                        if (fract(x.y / 3.0) > 0.333000004291534423828125)
                        {
                            if (fract(x.x / 2.0) < 0.5)
                            {
                                Mask_2 = vec3(1.0, global.MaskDark, 1.0);
                            }
                            else
                            {
                                Mask_2 = vec3(global.MaskDark, 1.0, global.MaskDark);
                            }
                        }
                        else
                        {
                            Mask_2 *= l;
                        }
                    }
                }
                return Mask_2;
            }
            else
            {
                if (global.Shadowmask == 6.0)
                {
                    highp vec3 Mask_3 = vec3(global.MaskDark, global.MaskDark, global.MaskDark);
                    if (fract(x.x / 6.0) < 0.5)
                    {
                        if (fract(x.y / 4.0) < 0.75)
                        {
                            if (fract(x.x / 3.0) < 0.33329999446868896484375)
                            {
                                Mask_3.x = global.MaskLight;
                            }
                            else
                            {
                                if (fract(x.x / 3.0) < 0.6665999889373779296875)
                                {
                                    Mask_3.y = global.MaskLight;
                                }
                                else
                                {
                                    Mask_3.z = global.MaskLight;
                                }
                            }
                        }
                        else
                        {
                        }
                    }
                    else
                    {
                        if (fract(x.x / 6.0) >= 0.5)
                        {
                            bool _513 = fract(x.y / 4.0) >= 0.5;
                            bool _523;
                            if (!_513)
                            {
                                _523 = fract(x.y / 4.0) < 0.25;
                            }
                            else
                            {
                                _523 = _513;
                            }
                            if (_523)
                            {
                                if (fract(x.x / 3.0) < 0.33329999446868896484375)
                                {
                                    Mask_3.x = global.MaskLight;
                                }
                                else
                                {
                                    if (fract(x.x / 3.0) < 0.6665999889373779296875)
                                    {
                                        Mask_3.y = global.MaskLight;
                                    }
                                    else
                                    {
                                        Mask_3.z = global.MaskLight;
                                    }
                                }
                            }
                            else
                            {
                            }
                        }
                    }
                    return Mask_3;
                }
                else
                {
                    if (global.Shadowmask == 7.0)
                    {
                        highp float m_5 = fract(x.x * 0.33329999446868896484375);
                        if (m_5 < 0.33329999446868896484375)
                        {
                            return vec3(global.MaskDark, global.MaskLight, global.MaskLight * col.z);
                        }
                        if (m_5 < 0.6665999889373779296875)
                        {
                            return vec3(global.MaskLight * col.x, global.MaskDark, global.MaskLight);
                        }
                        else
                        {
                            return vec3(global.MaskLight, global.MaskLight * col.y, global.MaskDark);
                        }
                    }
                    else
                    {
                        if (global.Shadowmask == 8.0)
                        {
                            highp vec3 Mask_4 = vec3(global.MaskDark, global.MaskDark, global.MaskDark);
                            highp float bright = global.MaskLight;
                            highp float left = 0.0;
                            if (fract(x.x / 6.0) < 0.5)
                            {
                                left = 1.0;
                            }
                            highp float m_6 = fract(x.x / 3.0);
                            if (m_6 < 0.333000004291534423828125)
                            {
                                Mask_4.z = 0.89999997615814208984375;
                            }
                            else
                            {
                                if (m_6 < 0.66600000858306884765625)
                                {
                                    Mask_4.y = 0.89999997615814208984375;
                                }
                                else
                                {
                                    Mask_4.x = 0.89999997615814208984375;
                                }
                            }
                            bool _662 = (mod(x.y, 2.0) == 1.0) && (left == 1.0);
                            bool _673;
                            if (!_662)
                            {
                                _673 = (mod(x.y, 2.0) == 0.0) && (left == 0.0);
                            }
                            else
                            {
                                _673 = _662;
                            }
                            if (_673)
                            {
                                Mask_4 *= bright;
                            }
                            return Mask_4;
                        }
                        else
                        {
                            return vec3(1.0);
                        }
                    }
                }
            }
        }
    }
}

highp float SlotMask(inout highp vec2 pos, highp vec3 c)
{
    if (global.slotmask == 0.0)
    {
        return 1.0;
    }
    pos = floor(pos / vec2(global.slotms));
    highp float mx = pow(max(max(c.x, c.y), c.z), 1.33000004291534423828125);
    highp float mlen = global.slotwidth * 2.0;
    highp float px = fract(pos.x / mlen);
    highp float py = floor((fract(pos.y / (2.0 * global.double_slot)) * 2.0) * global.double_slot);
    highp float slot_dark = mix(1.0 - global.slotmask, 1.0 - (0.800000011920928955078125 * global.slotmask), mx);
    highp float slot = 1.0 + ((0.699999988079071044921875 * global.slotmask) * (1.0 - mx));
    if ((py == 0.0) && (px < 0.5))
    {
        slot = slot_dark;
    }
    else
    {
        if ((py == global.double_slot) && (px >= 0.5))
        {
            slot = slot_dark;
        }
    }
    return slot;
}

highp vec3 glow0(highp vec2 texcoord, highp vec3 col)
{
    highp vec2 size = params.SourceSize.zw / vec2(params.quality);
    highp vec3 sum = vec3(0.0);
    highp float _893 = -global.glow;
    for (highp float x = _893; x <= global.glow; x += 1.0)
    {
        highp float factor = 1.0 / global.glow;
        highp float _910 = -global.glow;
        for (highp float y = _910; y <= global.glow; y += 1.0)
        {
            highp vec2 offset = vec2(x, y) * size;
            highp vec3 c01 = texture(Source, texcoord + offset).xyz * factor;
            c01 *= c01;
            sum += c01;
        }
    }
    return (sum * global.glow_str) / vec3(global.glow * global.glow);
}

highp vec3 saturation(highp vec3 textureColor)
{
    highp float luminance = length(textureColor) * 0.57749998569488525390625;
    highp vec3 luminanceWeighting = vec3(0.4000000059604644775390625, 0.5, 0.100000001490116119384765625);
    if (luminance < 0.5)
    {
        luminanceWeighting = (luminanceWeighting * luminanceWeighting) + (luminanceWeighting * luminanceWeighting);
    }
    luminance = dot(textureColor, luminanceWeighting);
    highp vec3 greyScaleColor = vec3(luminance);
    highp vec3 res = mix(greyScaleColor, textureColor, vec3(global.sat));
    return res;
}

highp float corner0(inout highp vec2 coord)
{
    coord = ((coord - vec2(0.5)) * 1.0) + vec2(0.5);
    coord = min(coord, vec2(1.0) - coord) * vec2(1.0, params.SourceSize.y / params.SourceSize.x);
    highp vec2 cdist = vec2(global.corner, global.corner);
    coord = cdist - min(coord, cdist);
    highp float dist = sqrt(dot(coord, coord));
    return clamp((cdist.x - dist) * global.smoothness, 0.0, 1.0);
}

highp float _noise(highp vec2 co)
{
    return fract(sin((float(params.FrameCount) / 60.0) * dot(co, vec2(12.98980045318603515625, 78.233001708984375))) * 43758.546875);
}

highp mat4 contrastMatrix(highp float contrast)
{
    highp float t = (1.0 - global.contrast) / 2.0;
    return mat4(vec4(global.contrast, 0.0, 0.0, 0.0), vec4(0.0, global.contrast, 0.0, 0.0), vec4(0.0, 0.0, global.contrast, 0.0), vec4(t, t, t, 1.0));
}

highp mat3 vign(highp float l)
{
    highp vec2 vpos = vTexCoord;
    vpos *= (vec2(1.0) - vpos);
    highp float vig = (vpos.x * vpos.y) * global.vstr;
    vig = min(pow(vig, global.vpower), 1.0);
    if (global.vignette == 0.0)
    {
        vig = 1.0;
    }
    return mat3(vec3(vig, 0.0, 0.0), vec3(0.0, vig, 0.0), vec3(0.0, 0.0, vig));
}

void main()
{
    highp vec2 param = vTexCoord;
    highp vec2 _1030 = Warp(param);
    highp vec2 pos = _1030;
    highp vec2 tex_size = params.SourceSize.xy;
    highp vec2 pC4 = pos + (vec2(0.5) / tex_size);
    highp vec2 fp = fract(pos * tex_size);
    bool _1049 = global.inter < 0.5;
    bool _1056;
    if (_1049)
    {
        _1056 = tex_size.y > 400.0;
    }
    else
    {
        _1056 = _1049;
    }
    if (_1056)
    {
        fp.y = fract(((pos.y * tex_size.y) * 1.0) / params.Downscale);
    }
    highp vec4 res = vec4(1.0);
    if (global.alloff == 1.0)
    {
        res = texture(Source, pC4);
    }
    else
    {
        highp vec2 texel = pos * tex_size;
        highp vec2 texel_floored = floor(texel);
        highp float scale = global.PRE_SCALE;
        highp float region_range = 0.5 - (0.5 / scale);
        highp vec2 center_dist = fp - vec2(0.5);
        highp vec2 fpp = ((center_dist - clamp(center_dist, vec2(-region_range), vec2(region_range))) * scale) + vec2(0.5);
        highp vec2 mod_texel = texel_floored + fpp;
        highp vec2 coords = mod_texel / params.SourceSize.xy;
        highp vec3 sample1 = texture(Source, vec2(coords.x + (global.blurx * params.SourceSize.z), coords.y - (global.blury * params.SourceSize.w))).xyz;
        highp vec3 sample2 = texture(Source, coords).xyz;
        highp vec3 sample3 = texture(Source, vec2(coords.x - (global.blurx * params.SourceSize.z), coords.y + (global.blury * params.SourceSize.w))).xyz;
        highp vec3 color = vec3((sample1.x * 0.5) + (sample2.x * 0.5), ((sample1.y * 0.25) + (sample2.y * 0.5)) + (sample3.y * 0.25), (sample2.z * 0.5) + (sample3.z * 0.5));
        if (params.palette_fix != 0.0)
        {
            if (params.palette_fix == 1.0)
            {
                color *= 1.066699981689453125;
            }
            else
            {
                if (params.palette_fix == 2.0)
                {
                    color *= 2.0;
                }
            }
        }
        if (global.WP != 0.0)
        {
            highp vec3 warmer = mat3(vec3(0.4552772939205169677734375, 0.23230250179767608642578125, 0.01454569958150386810302734375), vec3(0.3675499856472015380859375, 0.707795619964599609375, 0.104915402829647064208984375), vec3(0.14139260351657867431640625, 0.059901900589466094970703125, 0.70574891567230224609375)) * color;
            warmer = mat3(vec3(3.062897205352783203125, -0.969265997409820556640625, 0.0678775012493133544921875), vec3(-1.39317905902862548828125, 1.87601077556610107421875, -0.2288548052310943603515625), vec3(-0.475751698017120361328125, 0.04155600070953369140625, 1.0693490505218505859375)) * warmer;
            highp vec3 cooler = mat3(vec3(0.4306190013885498046875, 0.22203789651393890380859375, 0.020185299217700958251953125), vec3(0.34154188632965087890625, 0.706638395786285400390625, 0.129550397396087646484375), vec3(0.17830909788608551025390625, 0.0713236033916473388671875, 0.93909442424774169921875)) * color;
            cooler = mat3(vec3(2.960394382476806640625, -0.978768408298492431640625, 0.084487400949001312255859375), vec3(-1.4678518772125244140625, 1.916141510009765625, -0.25459730625152587890625), vec3(-0.46851050853729248046875, 0.033454000949859619140625, 1.42161738872528076171875)) * cooler;
            highp float m = abs(global.WP) / 100.0;
            bvec3 _1305 = bvec3(global.WP < 0.0);
            highp vec3 comp = vec3(_1305.x ? cooler.x : warmer.x, _1305.y ? cooler.y : warmer.y, _1305.z ? cooler.z : warmer.z);
            comp = clamp(comp, vec3(0.0), vec3(1.0));
            color = mix(color, comp, vec3(m));
        }
        highp mat3 hue = mat3(vec3(1.0, params.rg, params.rb), vec3(params.gr, 1.0, params.gb), vec3(params.br, params.bg, 1.0));
        color = hue * color;
        color = (pow(color, vec3(2.7999999523162841796875)) * 2.0) - pow(color, vec3(3.599999904632568359375));
        highp float lum = ((color.x * 0.300000011920928955078125) + (color.y * 0.60000002384185791015625)) + (color.z * 0.100000001490116119384765625);
        highp float f = fract(fp.y - 0.5);
        bool _1368 = global.inter > 0.5;
        bool _1374;
        if (_1368)
        {
            _1374 = tex_size.y > 400.0;
        }
        else
        {
            _1374 = _1368;
        }
        if (_1374)
        {
            color = color;
        }
        else
        {
            highp float param_1 = f;
            highp float param_2 = lum;
            highp float param_3 = 1.0 - f;
            highp float param_4 = lum;
            color = (color * sw(param_1, param_2)) + (color * sw(param_3, param_4));
        }
        highp float lum1 = ((color.x * 0.300000011920928955078125) + (color.y * 0.60000002384185791015625)) + (color.z * 0.100000001490116119384765625);
        highp vec2 param_5 = vTexCoord * params.OutputSize.xy;
        highp vec3 param_6 = color;
        highp float param_7 = lum1;
        highp vec3 _1417 = mask(param_5, param_6, param_7);
        color *= mix(_1417, vec3(1.0), vec3(lum1 * global.preserve));
        if (global.slotmask != 0.0)
        {
            highp vec2 param_8 = (vTexCoord * params.OutputSize.xy) * 1.00010001659393310546875;
            highp vec3 param_9 = color;
            highp float _1442 = SlotMask(param_8, param_9);
            color *= _1442;
        }
        color *= mix(global.brightboost1, global.brightboost2, max(max(color.x, color.y), color.z));
        color = pow(color, vec3(1.0 / global.GAMMA_OUT));
        if (global.glow_str != 0.0)
        {
            highp vec2 param_10 = coords;
            highp vec3 param_11 = color;
            color += glow0(param_10, param_11);
        }
        if (global.sat != 1.0)
        {
            highp vec3 param_12 = color;
            color = saturation(param_12);
        }
        if (global.corner != 0.0)
        {
            highp vec2 param_13 = pC4;
            highp float _1495 = corner0(param_13);
            color *= _1495;
        }
        if (global.nois != 0.0)
        {
            highp vec2 param_14 = coords * 2.0;
            color *= (1.0 + (_noise(param_14) / global.nois));
        }
        color *= mix(1.0, global.postbr, lum);
        res = vec4(color, 1.0);
        if (global.contrast != 1.0)
        {
            highp float param_15 = global.contrast;
            res = contrastMatrix(param_15) * res;
        }
        bool _1539 = global.inter > 0.5;
        bool _1545;
        if (_1539)
        {
            _1545 = params.SourceSize.y > 400.0;
        }
        else
        {
            _1545 = _1539;
        }
        bool _1554;
        if (_1545)
        {
            _1554 = fract(float(params.FrameCount) / 2.0) < 0.5;
        }
        else
        {
            _1554 = _1545;
        }
        if (_1554)
        {
            res *= 0.949999988079071044921875;
        }
        highp float param_16 = lum;
        highp vec4 _1563 = res;
        highp vec3 _1565 = _1563.xyz * vign(param_16);
        res.x = _1565.x;
        res.y = _1565.y;
        res.z = _1565.z;
    }
    FragColor = res;
}

