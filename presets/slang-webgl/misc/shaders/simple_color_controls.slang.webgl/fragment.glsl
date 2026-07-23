#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    highp float sc_sat;
    highp float sc_black;
    highp float sc_temp;
    highp float sc_sega;
    highp float sc_brightness;
    highp float sc_postbr;
    highp float sc_contrast;
    highp float RETROTUBE_FIELD_7_sc_gamma;
    highp float RETROTUBE_FIELD_8_sc_gamma_in;
    highp float sc_mono;
    highp float sc_r;
    highp float sc_g;
    highp float sc_b;
    highp float sc_cs;
    highp float sc_rg;
    highp float sc_rb;
    highp float sc_gb;
    highp float r_out;
    highp float g_out;
    highp float b_out;
    highp float sc_postdk;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp mat3 PAL;
highp mat3 NTSC;
highp mat3 NTSC_J;

highp float saturate(highp float v)
{
    return clamp(v, 0.0, 1.0);
}

highp vec3 ColorTemp(inout highp float temperatureInKelvins)
{
    temperatureInKelvins = clamp(temperatureInKelvins, 1000.0, 40000.0) / 100.0;
    highp vec3 retColor;
    if (temperatureInKelvins <= 66.0)
    {
        retColor.x = 1.0;
        highp float param = (0.390081584453582763671875 * log(temperatureInKelvins)) - 0.6318414211273193359375;
        retColor.y = saturate(param);
    }
    else
    {
        highp float t = temperatureInKelvins - 60.0;
        highp float param_1 = 1.29293620586395263671875 * pow(t, -0.133204758167266845703125);
        retColor.x = saturate(param_1);
        highp float param_2 = 1.129890918731689453125 * pow(t, -0.075514845550060272216796875);
        retColor.y = saturate(param_2);
    }
    if (temperatureInKelvins >= 66.0)
    {
        retColor.z = 1.0;
    }
    else
    {
        if (temperatureInKelvins <= 19.0)
        {
            retColor.z = 0.0;
        }
        else
        {
            highp float param_3 = (0.54320681095123291015625 * log(temperatureInKelvins - 10.0)) - 1.19625413417816162109375;
            retColor.z = saturate(param_3);
        }
    }
    return retColor;
}

highp vec3 toGrayscale(highp vec3 color)
{
    highp float average = dot(vec3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375), color);
    if (params.sc_cs == 0.0)
    {
        average = dot(vec3(0.2199999988079071044921875, 0.709999978542327880859375, 0.070000000298023223876953125), color);
    }
    return vec3(average);
}

highp vec3 colorize(highp vec3 grayscale, highp vec3 color)
{
    return grayscale * color;
}

highp mat4 contrastMatrix(highp float contr)
{
    highp float t = (1.0 - contr) / 2.0;
    return mat4(vec4(contr, 0.0, 0.0, 0.0), vec4(0.0, contr, 0.0, 0.0), vec4(0.0, 0.0, contr, 0.0), vec4(t, t, t, 1.0));
}

highp vec3 huePreserveClipDesaturate(inout highp float r, inout highp float g, inout highp float b)
{
    highp float l = ((0.2989999949932098388671875 * r) + (0.58700001239776611328125 * g)) + (0.114000000059604644775390625 * b);
    bool ovr = false;
    highp float ratio = 1.0;
    if (((r > 1.0) || (g > 1.0)) || (b > 1.0))
    {
        ovr = true;
        highp float _max = r;
        if (g > _max)
        {
            _max = g;
        }
        if (b > _max)
        {
            _max = b;
        }
        ratio = 1.0 / _max;
    }
    if (ovr)
    {
        r -= 1.0;
        g -= 1.0;
        b -= 1.0;
        r *= ratio;
        g *= ratio;
        b *= ratio;
        r += 1.0;
        g += 1.0;
        b += 1.0;
    }
    r = clamp(r, 0.0, 1.0);
    g = clamp(g, 0.0, 1.0);
    b = clamp(b, 0.0, 1.0);
    return vec3(r, g, b);
}

void main()
{
    PAL = mat3(vec3(1.07400000095367431640625, -0.0573999993503093719482421875, -0.011900000274181365966796875), vec3(0.038400001823902130126953125, 0.96990001201629638671875, -0.005900000222027301788330078125), vec3(-0.0078999996185302734375, 0.02040000073611736297607421875, 0.988399982452392578125));
    NTSC = mat3(vec3(0.93180000782012939453125, 0.0412000007927417755126953125, 0.02170000039041042327880859375), vec3(0.013500000350177288055419921875, 0.97109997272491455078125, 0.014800000004470348358154296875), vec3(0.0054999999701976776123046875, -0.0142999999225139617919921875, 1.00849997997283935546875));
    NTSC_J = mat3(vec3(1.01849997043609619140625, -0.01439999975264072418212890625, -0.00289999996311962604522705078125), vec3(0.07320000231266021728515625, 0.93690001964569091796875, -0.005900000222027301788330078125), vec3(-0.0318000018596649169921875, -0.008000000379979610443115234375, 1.0353000164031982421875));
    highp mat3 hue = mat3(vec3(1.0, -params.sc_rg, -params.sc_rb), vec3(params.sc_rg, 1.0, -params.sc_gb), vec3(params.sc_rb, params.sc_gb, 1.0));
    highp vec3 col = texture(Source, vTexCoord).xyz;
    if (params.sc_sega == 1.0)
    {
        col = floor((col * 7.0) + vec3(0.5)) / vec3(7.0);
    }
    if (params.sc_sega == 2.0)
    {
        col = floor((col * 2.0) + vec3(0.5)) / vec3(2.0);
    }
    if (params.sc_sega == 3.0)
    {
        col = floor((col * 15.0) + vec3(0.5)) / vec3(15.0);
    }
    col *= params.sc_brightness;
    col = pow((col + vec3(0.098999999463558197021484375)) / vec3(1.09899997711181640625), vec3(params.RETROTUBE_FIELD_8_sc_gamma_in));
    highp float param = params.sc_temp;
    highp vec3 _389 = ColorTemp(param);
    col *= _389;
    if (params.sc_cs != 0.0)
    {
        if (params.sc_cs == 1.0)
        {
            col *= PAL;
        }
        if (params.sc_cs == 2.0)
        {
            col *= NTSC;
        }
        if (params.sc_cs == 3.0)
        {
            col *= NTSC_J;
        }
        col /= vec3(0.23999999463558197021484375, 0.689999997615814208984375, 0.070000000298023223876953125);
        col *= vec3(params.r_out, params.g_out, params.b_out);
        col = clamp(col, vec3(0.0), vec3(2.0));
    }
    col = pow(col * 1.09899997711181640625, vec3(1.0 / params.RETROTUBE_FIELD_7_sc_gamma)) - vec3(0.098999999463558197021484375);
    col -= vec3(params.sc_black);
    col *= (vec3(1.0) / vec3(1.0 - params.sc_black));
    highp vec3 lumw = vec3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375);
    if (params.sc_cs == 0.0)
    {
        lumw = vec3(0.21240000426769256591796875, 0.70109999179840087890625, 0.086599998176097869873046875);
    }
    highp float l = dot(col, lumw);
    col = mix(vec3(l), col, vec3(params.sc_sat));
    if (params.sc_mono == 1.0)
    {
        highp vec3 param_1 = col;
        highp vec3 col1 = toGrayscale(param_1);
        highp vec3 c = vec3(params.sc_r, params.sc_g, params.sc_b);
        highp vec3 param_2 = col1;
        highp vec3 param_3 = c;
        col = colorize(param_2, param_3);
    }
    col *= hue;
    col *= mix(params.sc_postdk, params.sc_postbr, l);
    highp float param_4 = params.sc_contrast;
    col = (contrastMatrix(param_4) * vec4(col, 1.0)).xyz;
    highp float param_5 = col.x;
    highp float param_6 = col.y;
    highp float param_7 = col.z;
    highp vec3 _548 = huePreserveClipDesaturate(param_5, param_6, param_7);
    col = _548;
    FragColor = vec4(col, 1.0);
}

