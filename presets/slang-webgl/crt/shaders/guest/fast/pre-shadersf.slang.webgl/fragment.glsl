#version 300 es
precision highp float;
precision highp int;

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
    highp float TNTC;
    highp float LS;
    highp float LUTLOW;
    highp float LUTBR;
    highp float WP;
    highp float wp_saturation;
    highp float BP;
    highp float vigstr;
    highp float vigdef;
    highp float sega_fix;
    highp float pre_bb;
    highp float contr;
    highp float pre_gc;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D SamplerLUT1;
uniform highp sampler2D SamplerLUT2;
uniform highp sampler2D SamplerLUT3;
uniform highp sampler2D SamplerLUT4;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 fix_lut(highp vec3 lutcolor, inout highp vec3 ref)
{
    highp float r = length(ref);
    highp float l = length(lutcolor);
    highp float m = max(max(ref.x, ref.y), ref.z);
    ref = normalize(lutcolor + vec3(1.0000000116860974230803549289703e-07)) * mix(r, l, pow(m, 1.25));
    return mix(lutcolor, ref, vec3(1.0));
}

highp vec3 plant(highp vec3 tar, highp float r)
{
    highp float t = max(max(tar.x, tar.y), tar.z) + 9.9999997473787516355514526367188e-06;
    return (tar * r) / vec3(t);
}

highp float contrast(highp float x)
{
    return max(mix(x, smoothstep(0.0, 1.0, x), params.contr), 0.0);
}

highp vec3 pgc(highp vec3 c)
{
    highp float mc = max(max(c.x, c.y), c.z);
    highp float mg = pow(mc, 1.0 / params.pre_gc);
    return (c * mg) / vec3(mc + 9.9999999392252902907785028219223e-09);
}

highp float vignette(inout highp vec2 pos)
{
    highp vec2 b = (vec2(params.vigdef, params.vigdef) * vec2(1.0, params.OriginalSize.x / params.OriginalSize.y)) * 0.125;
    pos = clamp(pos, vec2(0.0), vec2(1.0));
    pos = abs((pos - vec2(0.5)) * 2.0);
    highp vec2 res = mix(vec2(0.0), vec2(1.0), smoothstep(vec2(1.0), vec2(1.0) - b, sqrt(pos)));
    res = pow(res, vec2(0.699999988079071044921875));
    return max(mix(1.0, sqrt(res.x * res.y), params.vigstr), 0.0);
}

void main()
{
    highp vec4 imgColor = texture(Source, vTexCoord);
    highp float w = float(((imgColor.x + imgColor.y) + imgColor.z) < 0.0058823530562222003936767578125);
    highp float bp = (w * params.BP) / 255.0;
    if (params.sega_fix > 0.5)
    {
        highp vec4 _226 = imgColor;
        highp vec3 _229 = _226.xyz * 1.066945552825927734375;
        imgColor.x = _229.x;
        imgColor.y = _229.y;
        imgColor.z = _229.z;
    }
    highp vec4 _236 = imgColor;
    highp vec3 _239 = min(_236.xyz, vec3(1.0));
    imgColor.x = _239.x;
    imgColor.y = _239.y;
    imgColor.z = _239.z;
    highp vec3 color = imgColor.xyz;
    if (int(params.TNTC) == 0)
    {
        color = imgColor.xyz;
    }
    else
    {
        highp float lutlow = 0.01960784383118152618408203125;
        highp float invLS = 1.0 / params.LS;
        highp vec3 lut_ref = imgColor.xyz + ((vec3(1.0) - pow(imgColor.xyz, vec3(0.333000004291534423828125))) * lutlow);
        highp float lutb = lut_ref.z * (1.0 - (0.5 * invLS));
        highp vec3 _287 = lut_ref;
        highp vec2 _295 = (_287.xy * (1.0 - invLS)) + vec2(0.5 * invLS);
        lut_ref.x = _295.x;
        lut_ref.y = _295.y;
        highp float tile1 = ceil(lutb * (params.LS - 1.0));
        highp float tile0 = max(tile1 - 1.0, 0.0);
        highp float f = fract(lutb * (params.LS - 1.0));
        if (f == 0.0)
        {
            f = 1.0;
        }
        highp vec2 coord0 = vec2(tile0 + lut_ref.x, lut_ref.y) * vec2(invLS, 1.0);
        highp vec2 coord1 = vec2(tile1 + lut_ref.x, lut_ref.y) * vec2(invLS, 1.0);
        highp vec4 color1;
        highp vec4 color2;
        highp vec4 res;
        if (int(params.TNTC) == 1)
        {
            color1 = texture(SamplerLUT1, coord0);
            color2 = texture(SamplerLUT1, coord1);
            res = mix(color1, color2, vec4(f));
        }
        else
        {
            if (int(params.TNTC) == 2)
            {
                color1 = texture(SamplerLUT2, coord0);
                color2 = texture(SamplerLUT2, coord1);
                res = mix(color1, color2, vec4(f));
            }
            else
            {
                if (int(params.TNTC) == 3)
                {
                    color1 = texture(SamplerLUT3, coord0);
                    color2 = texture(SamplerLUT3, coord1);
                    res = mix(color1, color2, vec4(f));
                }
                else
                {
                    if (int(params.TNTC) == 4)
                    {
                        color1 = texture(SamplerLUT4, coord0);
                        color2 = texture(SamplerLUT4, coord1);
                        res = mix(color1, color2, vec4(f));
                    }
                }
            }
        }
        highp vec3 param = res.xyz;
        highp vec3 param_1 = imgColor.xyz;
        highp vec3 _430 = fix_lut(param, param_1);
        res.x = _430.x;
        res.y = _430.y;
        res.z = _430.z;
        color = mix(imgColor.xyz, res.xyz, vec3(min(params.TNTC, 1.0)));
    }
    highp vec3 c = clamp(color, vec3(0.0), vec3(1.0));
    highp vec3 param_2 = pow(color, vec3(params.wp_saturation));
    highp float param_3 = max(max(color.x, color.y), color.z);
    highp vec3 scolor1 = plant(param_2, param_3);
    highp float luma = dot(color, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    highp vec3 scolor2 = mix(vec3(luma), color, vec3(params.wp_saturation));
    bvec3 _490 = bvec3(params.wp_saturation > 1.0);
    color = vec3(_490.x ? scolor1.x : scolor2.x, _490.y ? scolor1.y : scolor2.y, _490.z ? scolor1.z : scolor2.z);
    highp float param_4 = max(max(color.x, color.y), color.z);
    highp vec3 param_5 = color;
    highp float param_6 = contrast(param_4);
    color = plant(param_5, param_6);
    highp float p = 2.2000000476837158203125;
    color = clamp(color, vec3(0.0), vec3(1.0));
    color = pow(color, vec3(p));
    highp vec3 warmer = mat3(vec3(0.485033929347991943359375, 0.2500956058502197265625, 0.0227359645068645477294921875), vec3(0.348895728588104248046875, 0.69779145717620849609375, 0.11629857122898101806640625), vec3(0.13028235733509063720703125, 0.052112944424152374267578125, 0.68615376949310302734375)) * color;
    warmer = mat3(vec3(3.2409698963165283203125, -0.9692440032958984375, 0.0556299984455108642578125), vec3(-1.53738296031951904296875, 1.87596797943115234375, -0.20397700369358062744140625), vec3(-0.4986110031604766845703125, 0.0415549986064434051513671875, 1.056972026824951171875)) * warmer;
    highp vec3 cooler = mat3(vec3(0.341275393962860107421875, 0.175970137119293212890625, 0.01599728502333164215087890625), vec3(0.364617049694061279296875, 0.72923409938812255859375, 0.121539019048213958740234375), vec3(0.2369894087314605712890625, 0.094795763492584228515625, 1.24814426898956298828125)) * color;
    cooler = mat3(vec3(3.2409698963165283203125, -0.9692440032958984375, 0.0556299984455108642578125), vec3(-1.53738296031951904296875, 1.87596797943115234375, -0.20397700369358062744140625), vec3(-0.4986110031604766845703125, 0.0415549986064434051513671875, 1.056972026824951171875)) * cooler;
    highp float m = abs(params.WP) / 100.0;
    bvec3 _579 = bvec3(params.WP < 0.0);
    highp vec3 comp = vec3(_579.x ? cooler.x : warmer.x, _579.y ? cooler.y : warmer.y, _579.z ? cooler.z : warmer.z);
    color = mix(color, comp, vec3(m));
    color = pow(max(color, vec3(0.0)), vec3(1.0 / p));
    highp vec3 param_7 = color;
    color = pgc(param_7);
    if (params.BP > (-0.5))
    {
        color += vec3(bp);
    }
    else
    {
        color = max(color + vec3(params.BP / 255.0), vec3(0.0)) / vec3(1.0 + ((params.BP / 255.0) * step((-params.BP) / 255.0, max(max(color.x, color.y), color.z))));
    }
    color = min(color * params.pre_bb, vec3(1.0));
    highp vec2 param_8 = vTexCoord;
    highp float _647 = vignette(param_8);
    FragColor = vec4(color * _647, 1.0);
}

