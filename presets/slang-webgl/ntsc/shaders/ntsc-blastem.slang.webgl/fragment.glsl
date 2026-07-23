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
    highp float comb_str;
    highp float gamma_corr;
    highp float scan_toggle;
};

uniform Push params;

uniform highp sampler2D Source;

in highp float interlaced;
flat in int curfield;
in highp vec2 texsize;
in highp vec2 texcoord;
in highp float width;
layout(location = 0) out highp vec4 FragColor;
flat in int scanlines;
highp float comb_strength;
highp float gamma_correction;

highp vec3 rgba2yiq(highp vec4 rgba)
{
    return vec3(((rgba.x * 0.300000011920928955078125) + (rgba.y * 0.589999973773956298828125)) + (rgba.z * 0.10999999940395355224609375), ((rgba.x * 0.59899997711181640625) + (rgba.y * (-0.27730000019073486328125))) + (rgba.z * (-0.3217000067234039306640625)), ((rgba.x * 0.212999999523162841796875) + (rgba.y * (-0.5250999927520751953125))) + (rgba.z * 0.312099993228912353515625));
}

highp float yiq2raw(highp vec3 yiq, highp float phase)
{
    return (yiq.x + (yiq.y * sin(phase))) + (yiq.z * cos(phase));
}

highp vec4 yiq2rgba(highp vec3 yiq)
{
    return vec4((yiq.x + (yiq.y * 0.94690001010894775390625)) + (yiq.z * 0.623600006103515625), (yiq.x - (yiq.y * 0.274800002574920654296875)) - (yiq.z * 0.6356999874114990234375), (yiq.x - (yiq.y * 1.10000002384185791015625)) + (yiq.z * 1.7000000476837158203125), 1.0);
}

void main()
{
    comb_strength = params.comb_str;
    gamma_correction = params.gamma_corr;
    highp float y_offset = ((interlaced * float(curfield)) * (-0.5)) / texsize.y;
    highp float y = texcoord.y + y_offset;
    highp float _180 = (((1.0 / texsize.x) / 170.6670074462890625) * 0.5) * width;
    highp float gamma = gamma_correction / 2.2000000476837158203125;
    highp float phase[7];
    highp float raw_y[7];
    highp float raw_iq[7];
    highp float x = texcoord.x;
    highp float factorX = _180;
    int n = 0;
    for (; n < 7; n++, x -= (factorX * 0.5))
    {
        phase[n] = (x / factorX) * 3.141592502593994140625;
        highp float y_above = y - (texcoord.y / texsize.y);
        highp vec4 param = texture(Source, vec2(x, y));
        highp vec3 param_1 = rgba2yiq(param);
        highp float param_2 = phase[n];
        highp float raw1 = yiq2raw(param_1, param_2);
        highp vec4 param_3 = texture(Source, vec2(x, y_above));
        highp vec3 param_4 = rgba2yiq(param_3);
        highp float param_5 = phase[n] + 3.141592502593994140625;
        highp float raw2 = yiq2raw(param_4, param_5);
        raw_y[n] = (raw1 + raw2) * 0.5;
        raw_iq[n] = raw1 - ((raw1 + raw2) * (comb_strength * 0.5));
    }
    highp float y_mix = (((raw_y[0] + raw_y[1]) + raw_y[2]) + raw_y[3]) * 0.25;
    highp float i_mix = (((((((0.125 * raw_iq[0]) * sin(phase[0])) + ((0.25 * raw_iq[1]) * sin(phase[1]))) + ((0.375 * raw_iq[2]) * sin(phase[2]))) + ((0.5 * raw_iq[3]) * sin(phase[3]))) + ((0.375 * raw_iq[4]) * sin(phase[4]))) + ((0.25 * raw_iq[5]) * sin(phase[5]))) + ((0.125 * raw_iq[6]) * sin(phase[6]));
    highp float q_mix = (((((((0.125 * raw_iq[0]) * cos(phase[0])) + ((0.25 * raw_iq[1]) * cos(phase[1]))) + ((0.375 * raw_iq[2]) * cos(phase[2]))) + ((0.5 * raw_iq[3]) * cos(phase[3]))) + ((0.375 * raw_iq[4]) * cos(phase[4]))) + ((0.25 * raw_iq[5]) * cos(phase[5]))) + ((0.125 * raw_iq[6]) * cos(phase[6]));
    highp vec3 param_6 = vec3(y_mix, i_mix, q_mix);
    FragColor = pow(yiq2rgba(param_6), vec4(gamma, gamma, gamma, 1.0));
    if (scanlines != 0)
    {
        highp float mult = sin((y * texsize.y) * 3.141592502593994140625);
        mult = (abs(mult) * 0.5) + 0.64644658565521240234375;
        FragColor *= vec4(mult, mult, mult, 1.0);
    }
}

