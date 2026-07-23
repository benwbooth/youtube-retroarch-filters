#version 300 es
precision highp float;
precision highp int;

const mat3 _155[2] = mat3[](mat3(vec3(0.6274039745330810546875, 0.329281985759735107421875, 0.043313600122928619384765625), vec3(0.06909699738025665283203125, 0.919539988040924072265625, 0.0113612003624439239501953125), vec3(0.01639159955084323883056640625, 0.0880132019519805908203125, 0.895595014095306396484375)), mat3(vec3(0.6274039745330810546875, 0.329281985759735107421875, 0.043313600122928619384765625), vec3(0.0457456000149250030517578125, 0.9417769908905029296875, 0.012477199546992778778076171875), vec3(-0.001210549962706863880157470703125, 0.01760409958660602569580078125, 0.983606994152069091796875)));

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
    highp float hcrt_hdr;
    highp float hcrt_max_nits;
    highp float hcrt_paper_white_nits;
    highp float hcrt_expand_gamut;
    highp float hcrt_colour_accurate;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 InverseTonemap(highp vec3 sdr_linear, highp float max_nits, highp float paper_white_nits)
{
    highp float luma = dot(sdr_linear, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
    highp float max_value = (max_nits / paper_white_nits) + 9.9999997473787516355514526367188e-05;
    highp float elbow = max_value / (max_value - 1.0);
    highp float offset = 1.0 - ((0.5 * elbow) / (elbow - 0.5));
    highp float hdr_luma_inv_tonemap = offset + ((luma * elbow) / (elbow - luma));
    highp float sdr_luma_inv_tonemap = luma / (1.00010001659393310546875 - luma);
    highp float luma_inv_tonemap = (luma > 0.5) ? hdr_luma_inv_tonemap : sdr_luma_inv_tonemap;
    highp vec3 hdr = (sdr_linear / vec3(luma + 9.9999997473787516355514526367188e-05)) * luma_inv_tonemap;
    return hdr;
}

highp vec3 InverseTonemapConditional(highp vec3 linear)
{
    if (params.hcrt_hdr < 1.0)
    {
        return linear;
    }
    else
    {
        return InverseTonemap(linear, params.hcrt_max_nits, params.hcrt_paper_white_nits);
    }
}

void main()
{
    highp vec3 source = texture(Source, vTexCoord).xyz;
    highp vec3 hdr_colour = InverseTonemapConditional(source);
    bool _117 = params.hcrt_hdr >= 1.0;
    bool _124;
    if (_117)
    {
        _124 = params.hcrt_colour_accurate < 1.0;
    }
    else
    {
        _124 = _117;
    }
    highp vec3 transformed_colour;
    if (_124)
    {
        highp vec3 rec2020 = hdr_colour * _155[uint(params.hcrt_expand_gamut)];
        transformed_colour = rec2020 * (params.hcrt_paper_white_nits / 10000.0);
    }
    else
    {
        transformed_colour = hdr_colour;
    }
    FragColor = vec4(transformed_colour, 1.0);
}

