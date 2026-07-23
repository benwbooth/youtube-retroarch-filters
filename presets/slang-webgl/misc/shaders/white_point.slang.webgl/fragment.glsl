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
    highp float temperature;
    highp float luma_preserve;
    highp float wp_red;
    highp float wp_green;
    highp float wp_blue;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 sRGB_to_linear(inout highp vec3 color, highp float gamma)
{
    color = clamp(color, vec3(0.0), vec3(1.0));
    highp float _382;
    if (color.x <= 0.040449999272823333740234375)
    {
        _382 = color.x / 12.9200000762939453125;
    }
    else
    {
        _382 = pow((color.x + 0.054999999701976776123046875) / 1.05499994754791259765625, gamma);
    }
    color.x = _382;
    highp float _400;
    if (color.y <= 0.040449999272823333740234375)
    {
        _400 = color.y / 12.9200000762939453125;
    }
    else
    {
        _400 = pow((color.y + 0.054999999701976776123046875) / 1.05499994754791259765625, gamma);
    }
    color.y = _400;
    highp float _418;
    if (color.z <= 0.040449999272823333740234375)
    {
        _418 = color.z / 12.9200000762939453125;
    }
    else
    {
        _418 = pow((color.z + 0.054999999701976776123046875) / 1.05499994754791259765625, gamma);
    }
    color.z = _418;
    return color;
}

highp vec3 wp_adjust(highp vec3 color)
{
    highp float temp = params.temperature / 100.0;
    highp float k = params.temperature / 10000.0;
    highp float lk = log(k);
    highp vec3 wp = vec3(1.0);
    highp float _63;
    if (temp <= 65.0)
    {
        _63 = 1.0;
    }
    else
    {
        _63 = (0.3206836283206939697265625 + (0.1966873109340667724609375 * pow(k - 0.2129861414432525634765625, -1.513901233673095703125))) + ((-0.01388343237340450286865234375) * lk);
    }
    wp.x = _63;
    highp float mg = (1.22691619396209716796875 + (((-1.31094825267791748046875) * pow(k - 0.4426706135272979736328125, 3.0)) * exp((-5.089297771453857421875) * (k - 0.4426706135272979736328125)))) + (0.6453936100006103515625 * lk);
    highp float pg = (0.48601758480072021484375 + (0.18021397292613983154296875 * pow(k - 0.14573068916797637939453125, -1.397716522216796875))) + ((-0.008036988787353038787841796875) * lk);
    highp float _120;
    if (temp <= 65.5)
    {
        _120 = (temp <= 8.0) ? 0.0 : mg;
    }
    else
    {
        _120 = pg;
    }
    wp.y = _120;
    highp float _137;
    if (temp <= 19.0)
    {
        _137 = 0.0;
    }
    else
    {
        highp float _144;
        if (temp >= 66.0)
        {
            _144 = 1.0;
        }
        else
        {
            _144 = (1.6774990558624267578125 + (((-0.02313593961298465728759765625) * pow(k - 1.1367244720458984375, 3.0)) * exp((-4.221279621124267578125) * (k - 1.1367244720458984375)))) + (1.6550276279449462890625 * lk);
        }
        _137 = _144;
    }
    wp.z = _137;
    wp = clamp(wp, vec3(0.0), vec3(1.0));
    wp += vec3(params.wp_red, params.wp_green, params.wp_blue);
    return color * wp;
}

highp vec3 sRGB_to_XYZ(highp vec3 RGB)
{
    return RGB * mat3(vec3(0.41245639324188232421875, 0.3575761020183563232421875, 0.180437505245208740234375), vec3(0.21267290413379669189453125, 0.715152204036712646484375, 0.072175003588199615478515625), vec3(0.01933390088379383087158203125, 0.119191996753215789794921875, 0.950304090976715087890625));
}

highp vec3 XYZtoYxy(highp vec3 XYZ)
{
    highp float XYZrgb = (XYZ.x + XYZ.y) + XYZ.z;
    highp float Yxyr = XYZ.y;
    highp float _223;
    if (XYZrgb <= 0.0)
    {
        _223 = 0.3804999887943267822265625;
    }
    else
    {
        _223 = XYZ.x / XYZrgb;
    }
    highp float Yxyg = _223;
    highp float _236;
    if (XYZrgb <= 0.0)
    {
        _236 = 0.3768999874591827392578125;
    }
    else
    {
        _236 = XYZ.y / XYZrgb;
    }
    highp float Yxyb = _236;
    return vec3(Yxyr, Yxyg, Yxyb);
}

highp vec3 YxytoXYZ(highp vec3 Yxy)
{
    highp float Xs = Yxy.x * (Yxy.y / Yxy.z);
    highp float Xsz = float((Yxy.x <= 0.0) ? 0 : 1);
    highp vec3 XYZ = vec3(Xsz) * vec3(Xs, Yxy.x, ((Xs / Yxy.y) - Xs) - Yxy.x);
    return XYZ;
}

highp vec3 XYZ_to_sRGB(highp vec3 XYZ)
{
    return XYZ * mat3(vec3(3.240454196929931640625, -1.537138462066650390625, -0.498531401157379150390625), vec3(-0.969265997409820556640625, 1.87601077556610107421875, 0.04155600070953369140625), vec3(0.0556433983147144317626953125, -0.2040258944034576416015625, 1.05722522735595703125));
}

highp vec3 linear_to_sRGB(inout highp vec3 color, highp float gamma)
{
    color = clamp(color, vec3(0.0), vec3(1.0));
    highp float _314;
    if (color.x <= 0.00313066854141652584075927734375)
    {
        _314 = color.x * 12.9200000762939453125;
    }
    else
    {
        _314 = (1.05499994754791259765625 * pow(color.x, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    color.x = _314;
    highp float _336;
    if (color.y <= 0.00313066854141652584075927734375)
    {
        _336 = color.y * 12.9200000762939453125;
    }
    else
    {
        _336 = (1.05499994754791259765625 * pow(color.y, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    color.y = _336;
    highp float _355;
    if (color.z <= 0.00313066854141652584075927734375)
    {
        _355 = color.z * 12.9200000762939453125;
    }
    else
    {
        _355 = (1.05499994754791259765625 * pow(color.z, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    color.z = _355;
    return color;
}

void main()
{
    highp vec3 param = texture(Source, vTexCoord).xyz;
    highp float param_1 = 2.400000095367431640625;
    highp vec3 _451 = sRGB_to_linear(param, param_1);
    highp vec3 original = _451;
    highp vec3 param_2 = original;
    highp vec3 adjusted = wp_adjust(param_2);
    highp vec3 param_3 = original;
    highp vec3 param_4 = sRGB_to_XYZ(param_3);
    highp vec3 base_luma = XYZtoYxy(param_4);
    highp vec3 param_5 = adjusted;
    highp vec3 param_6 = sRGB_to_XYZ(param_5);
    highp vec3 adjusted_luma = XYZtoYxy(param_6);
    highp vec3 _472;
    if (params.luma_preserve == 1.0)
    {
        _472 = adjusted_luma + (vec3(base_luma.x, 0.0, 0.0) - vec3(adjusted_luma.x, 0.0, 0.0));
    }
    else
    {
        _472 = adjusted_luma;
    }
    adjusted = _472;
    highp vec3 param_7 = adjusted;
    highp vec3 param_8 = YxytoXYZ(param_7);
    highp vec3 param_9 = XYZ_to_sRGB(param_8);
    highp float param_10 = 2.400000095367431640625;
    highp vec3 _496 = linear_to_sRGB(param_9, param_10);
    FragColor = vec4(_496, 1.0);
}

