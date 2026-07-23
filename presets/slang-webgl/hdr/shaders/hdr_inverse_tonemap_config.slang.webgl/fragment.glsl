#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    uint HDRMode;
};

uniform UBO global;

struct Push
{
    highp float PaperWhiteNits;
    highp float PeakNits;
    highp float ExpandGamut;
    highp float DisplayGamma;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 ST2084ToLinear(highp vec3 ST2084)
{
    highp vec3 normalizedLinear = pow(abs(max(pow(abs(ST2084), vec3(0.0126833133399486541748046875)) - vec3(0.8359375), vec3(0.0)) / (vec3(18.8515625) - (pow(abs(ST2084), vec3(0.0126833133399486541748046875)) * 18.6875))), vec3(6.277394771575927734375));
    return normalizedLinear;
}

highp vec3 ConvertHDR10_To_scRGB(highp vec3 hdr10Color)
{
    highp vec3 param = hdr10Color;
    highp vec3 linear10k = ST2084ToLinear(param);
    highp vec3 linear709 = linear10k * mat3(vec3(1.66049098968505859375, -0.5876410007476806640625, -0.072849996387958526611328125), vec3(-0.12454999983310699462890625, 1.1328999996185302734375, -0.00834899954497814178466796875), vec3(-0.01815100014209747314453125, -0.100579001009464263916015625, 1.11872994899749755859375));
    return linear709 * 125.0;
}

highp vec3 InverseTonemap(highp vec3 sdr_linear, highp float max_nits, highp float paper_white_nits)
{
    highp float input_val = max(sdr_linear.x, max(sdr_linear.y, sdr_linear.z));
    if (input_val < 9.9999997473787516355514526367188e-05)
    {
        return sdr_linear;
    }
    highp float peak_ratio = max_nits / paper_white_nits;
    highp float numerator = input_val;
    highp float denominator = 1.0 - (input_val * (1.0 - (1.0 / peak_ratio)));
    highp float tonemapped_val = numerator / max(denominator, 9.9999997473787516355514526367188e-05);
    return sdr_linear * (tonemapped_val / input_val);
}

highp float LinearToST2084_1(highp float channel)
{
    highp float ST2084 = pow((0.8359375 + (18.8515625 * pow(channel, 0.1593017578125))) / (1.0 + (18.6875 * pow(channel, 0.1593017578125))), 78.84375);
    return ST2084;
}

highp vec3 LinearToST2084(highp vec3 colour)
{
    highp vec3 positive = max(colour, vec3(0.0));
    return vec3(LinearToST2084_1(positive.x), LinearToST2084_1(positive.y), LinearToST2084_1(positive.z));
}

void main()
{
    highp vec4 source = texture(Source, vTexCoord);
    if (global.HDRMode == 3u)
    {
        highp vec3 param = source.xyz;
        FragColor = vec4(ConvertHDR10_To_scRGB(param), source.w);
    }
    else
    {
        if (global.HDRMode == 2u)
        {
            highp vec3 linear = pow(abs(source.xyz), vec3(params.DisplayGamma));
            uint gamut = uint(params.ExpandGamut);
            highp vec3 target;
            if (gamut == 0u)
            {
                target = linear * mat3(vec3(0.6274039745330810546875, 0.329281985759735107421875, 0.043313600122928619384765625), vec3(0.06909699738025665283203125, 0.919539988040924072265625, 0.0113612003624439239501953125), vec3(0.01639159955084323883056640625, 0.0880132019519805908203125, 0.895595014095306396484375));
            }
            else
            {
                if (gamut == 1u)
                {
                    target = linear * mat3(vec3(0.6274039745330810546875, 0.329281985759735107421875, 0.043313600122928619384765625), vec3(0.0457456000149250030517578125, 0.9417769908905029296875, 0.012477199546992778778076171875), vec3(-0.001210549962706863880157470703125, 0.01760409958660602569580078125, 0.983606994152069091796875));
                }
                else
                {
                    if (gamut == 2u)
                    {
                        target = linear * mat3(vec3(0.753832995891571044921875, 0.19859699904918670654296875, 0.0475700013339519500732421875), vec3(0.0457439981400966644287109375, 0.9417769908905029296875, 0.012478999793529510498046875), vec3(-0.001210000016726553440093994140625, 0.0176020003855228424072265625, 0.983609020709991455078125));
                    }
                    else
                    {
                        target = linear;
                    }
                }
            }
            target = max(target, vec3(0.0));
            linear = target * mat3(vec3(1.66049098968505859375, -0.5876410007476806640625, -0.072849996387958526611328125), vec3(-0.12454999983310699462890625, 1.1328999996185302734375, -0.00834899954497814178466796875), vec3(-0.01815100014209747314453125, -0.100579001009464263916015625, 1.11872994899749755859375));
            linear *= (params.PeakNits / 80.0);
            FragColor = vec4(linear, source.w);
        }
        else
        {
            if (global.HDRMode >= 1u)
            {
                highp vec3 sdr = pow(abs(source.xyz), vec3(params.DisplayGamma));
                highp vec3 hdr = InverseTonemap(sdr, params.PeakNits, params.PaperWhiteNits);
                uint gamut_1 = uint(params.ExpandGamut);
                highp vec3 rec2020;
                if (gamut_1 == 0u)
                {
                    rec2020 = hdr * mat3(vec3(0.6274039745330810546875, 0.329281985759735107421875, 0.043313600122928619384765625), vec3(0.06909699738025665283203125, 0.919539988040924072265625, 0.0113612003624439239501953125), vec3(0.01639159955084323883056640625, 0.0880132019519805908203125, 0.895595014095306396484375));
                }
                else
                {
                    if (gamut_1 == 1u)
                    {
                        rec2020 = hdr * mat3(vec3(0.6274039745330810546875, 0.329281985759735107421875, 0.043313600122928619384765625), vec3(0.0457456000149250030517578125, 0.9417769908905029296875, 0.012477199546992778778076171875), vec3(-0.001210549962706863880157470703125, 0.01760409958660602569580078125, 0.983606994152069091796875));
                    }
                    else
                    {
                        if (gamut_1 == 2u)
                        {
                            rec2020 = hdr * mat3(vec3(0.753832995891571044921875, 0.19859699904918670654296875, 0.0475700013339519500732421875), vec3(0.0457439981400966644287109375, 0.9417769908905029296875, 0.012478999793529510498046875), vec3(-0.001210000016726553440093994140625, 0.0176020003855228424072265625, 0.983609020709991455078125));
                        }
                        else
                        {
                            rec2020 = hdr;
                        }
                    }
                }
                rec2020 = max(rec2020, vec3(0.0));
                highp vec3 pq = LinearToST2084(rec2020 * (params.PaperWhiteNits / 10000.0));
                FragColor = vec4(pq, source.w);
            }
            else
            {
                FragColor = source;
            }
        }
    }
}

