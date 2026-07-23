#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    uint HDRMode;
    highp float BrightnessNits;
};

uniform UBO global;

struct Push
{
    highp float hcrt_colour_space;
    highp float hcrt_max_nits;
    highp float hcrt_r709_gamma_out;
    highp float hcrt_srgb_gamma_out;
    highp float hcrt_p3_gamma_out;
    highp float hcrt_adobe_gamma_out;
    highp float hcrt_r709_gamma_cutoff;
    highp float hcrt_srgb_gamma_cutoff;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 To2020(highp vec3 linear_709)
{
    uint space = uint(params.hcrt_colour_space);
    if (space == 4u)
    {
        return max(linear_709, vec3(0.0));
    }
    else
    {
        if (space == 3u)
        {
            return max(linear_709 * mat3(vec3(0.753832995891571044921875, 0.19859699904918670654296875, 0.0475700013339519500732421875), vec3(0.0457439981400966644287109375, 0.9417769908905029296875, 0.012478999793529510498046875), vec3(-0.001210000016726553440093994140625, 0.0176020003855228424072265625, 0.983609020709991455078125)), vec3(0.0));
        }
        else
        {
            if (space == 2u)
            {
                return max(linear_709 * mat3(vec3(0.87733399868011474609375, 0.077494002878665924072265625, 0.045171998441219329833984375), vec3(0.096623003482818603515625, 0.891526997089385986328125, 0.011850000359117984771728515625), vec3(0.0229209996759891510009765625, 0.0430370010435581207275390625, 0.9340419769287109375)), vec3(0.0));
            }
            else
            {
                return max(linear_709 * mat3(vec3(0.6274039745330810546875, 0.329281985759735107421875, 0.043313600122928619384765625), vec3(0.06909699738025665283203125, 0.919539988040924072265625, 0.0113612003624439239501953125), vec3(0.01639159955084323883056640625, 0.0880132019519805908203125, 0.895595014095306396484375)), vec3(0.0));
            }
        }
    }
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

highp vec3 LinearToSignal(highp vec3 linear_colour)
{
    return pow(max(linear_colour, vec3(0.0)), vec3(0.4166666567325592041015625));
}

void main()
{
    highp vec3 hdr_colour = texture(Source, vTexCoord).xyz;
    if (global.HDRMode > 0u)
    {
        hdr_colour = To2020(hdr_colour);
        if (global.HDRMode == 1u)
        {
            hdr_colour = InverseTonemap(hdr_colour, params.hcrt_max_nits, global.BrightnessNits);
        }
    }
    highp vec3 param = hdr_colour;
    highp vec3 signal_colour = LinearToSignal(param);
    FragColor = vec4(signal_colour, 1.0);
}

