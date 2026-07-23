#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp float ia_FLIP_HORZ;
    highp float ia_FLIP_VERT;
    highp float ia_overscan_percent_x;
    highp float ia_overscan_percent_y;
    highp float ia_ZOOM;
    highp float ia_XPOS;
    highp float ia_YPOS;
    highp float ia_GRAIN_STR;
    highp float ia_SHARPEN;
    highp float ia_saturation;
    highp float ia_luminance;
    highp float ia_contrast;
    highp float ia_bright_boost;
    highp float ia_black_level;
    highp float ia_target_gamma_r;
    highp float ia_target_gamma_g;
    highp float ia_target_gamma_b;
    highp float ia_monitor_gamma;
    highp float ia_TOPMASK;
    highp float ia_BOTMASK;
    highp float ia_LMASK;
    highp float ia_RMASK;
    highp float ia_rr;
    highp float ia_gg;
    highp float ia_bb;
    highp float ia_rg;
    highp float ia_rb;
    highp float ia_gr;
    highp float ia_gb;
    highp float ia_br;
    highp float ia_bg;
    highp float temperature;
    highp float luma_preserve;
    highp float wp_red;
    highp float wp_green;
    highp float wp_blue;
    highp float ar_num;
    highp float ar_den;
    highp float integer_scale;
    highp float overscale;
    highp float g_hpfix;
    highp float g_cntrst;
    highp float g_mid;
    highp float mask_strength;
    highp float mask_picker;
    highp float LUT_Size1;
    highp float LUT_Size2;
    highp float g_vignette;
    highp float g_vstr;
    highp float g_vpower;
    highp float gamma_in_lvl;
    highp float gamma_out_lvl;
    highp float warpX;
    highp float warpY;
    highp float cornersize;
    highp float cornersmooth;
    highp float Radius;
    highp float Distance;
    highp float x_tilt;
    highp float y_tilt;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    uint FrameCount;
    highp vec4 OutputSize;
};

uniform Push registers;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
int mask;
highp vec2 sinangle;
highp vec2 cosangle;

highp vec2 sharp(highp vec2 in_coord, highp vec4 tex_size)
{
    highp vec2 p = in_coord;
    p = (p * tex_size.xy) + vec2(0.5);
    highp vec2 i = floor(p);
    highp vec2 f = p - i;
    f = ((f * f) * f) * ((f * ((f * 6.0) - vec2(15.0))) + vec2(10.0));
    p = i + f;
    p = (p - vec2(0.5)) * tex_size.zw;
    p = mix(in_coord, p, vec2(global.ia_SHARPEN));
    return p;
}

highp float intersect(highp vec2 xy)
{
    highp float A = dot(xy, xy) + (global.Distance * global.Distance);
    highp float B = 2.0 * ((global.Radius * (dot(xy, sinangle) - ((global.Distance * cosangle.x) * cosangle.y))) - (global.Distance * global.Distance));
    highp float C = (global.Distance * global.Distance) + ((((2.0 * global.Radius) * global.Distance) * cosangle.x) * cosangle.y);
    return ((-B) - sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
}

highp vec2 bkwtrans(highp vec2 xy)
{
    highp vec2 param = xy;
    highp float c = intersect(param);
    highp vec2 point = ((vec2(c) * xy) - (vec2(-global.Radius, -global.Radius) * sinangle)) / vec2(global.Radius, global.Radius);
    highp vec2 poc = point / cosangle;
    highp vec2 tang = sinangle / cosangle;
    highp float A = dot(tang, tang) + 1.0;
    highp float B = (-2.0) * dot(poc, tang);
    highp float C = dot(poc, poc) - 1.0;
    highp float a = ((-B) + sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    highp vec2 uv = (point - (sinangle * a)) / cosangle;
    highp float r = global.Radius * acos(a);
    r = max(abs(r), 9.9999997473787516355514526367188e-06);
    return (uv * r) / vec2(sin(r / global.Radius));
}

highp vec2 fwtrans(inout highp vec2 uv)
{
    highp float r = max(abs(sqrt(dot(uv, uv))), 9.9999997473787516355514526367188e-06);
    uv *= (sin(r / global.Radius) / r);
    highp float x = 1.0 - cos(r / global.Radius);
    highp float D = ((global.Distance / global.Radius) + ((x * cosangle.x) * cosangle.y)) + dot(uv, sinangle);
    return (((uv * cosangle) - (sinangle * x)) * global.Distance) / vec2(D);
}

highp vec3 maxscale()
{
    highp vec2 param = (sinangle * (-global.Radius)) / vec2(1.0 + (((global.Radius / global.Distance) * cosangle.x) * cosangle.y));
    highp vec2 c = bkwtrans(param);
    highp vec2 a = vec2(0.5, 0.375);
    highp vec2 param_1 = vec2(-a.x, c.y);
    highp vec2 _2404 = fwtrans(param_1);
    highp vec2 param_2 = vec2(c.x, -a.y);
    highp vec2 _2413 = fwtrans(param_2);
    highp vec2 lo = vec2(_2404.x, _2413.y) / vec2(1.0, 0.75);
    highp vec2 param_3 = vec2(a.x, c.y);
    highp vec2 _2426 = fwtrans(param_3);
    highp vec2 param_4 = vec2(c.x, a.y);
    highp vec2 _2434 = fwtrans(param_4);
    highp vec2 hi = vec2(_2426.x, _2434.y) / vec2(1.0, 0.75);
    return vec3(((hi + lo) * vec2(1.0, 0.75)) * 0.5, max(hi.x - lo.x, hi.y - lo.y));
}

highp vec2 warp(inout highp vec2 coord)
{
    highp vec3 stretch = maxscale();
    coord = (((coord - vec2(0.5)) * vec2(1.0, 0.75)) * stretch.z) + stretch.xy;
    highp vec2 param = coord;
    return ((bkwtrans(param) / vec2(1.0)) / vec2(1.0, 0.75)) + vec2(0.5);
}

highp vec3 RGBtoYIQ(highp vec3 RGB)
{
    return RGB * mat3(vec3(0.29890000820159912109375, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(0.595899999141693115234375, -0.2743999958038330078125, -0.3215999901294708251953125), vec3(0.21150000393390655517578125, -0.52289998531341552734375, 0.311399996280670166015625));
}

highp vec3 YIQtoRGB(highp vec3 YIQ)
{
    return YIQ * mat3(vec3(1.0, 0.95599997043609619140625, 0.620999991893768310546875), vec3(1.0, -0.272000014781951904296875, -0.64740002155303955078125), vec3(1.0, -1.10599994659423828125, 1.70459997653961181640625));
}

highp vec3 luma_grain(highp vec3 in_col, highp vec2 uv, highp float strength, uint counter)
{
    highp float x = ((uv.x + 4.0) * (uv.y + 4.0)) * ((mod(vec2(float(counter), float(counter)).x, 800.0) + 10.0) * 10.0);
    x = (mod((mod(x, 13.0) + 1.0) * (mod(x, 123.0) + 1.0), 0.00999999977648258209228515625) - 0.004999999888241291046142578125) * strength;
    highp vec3 param = in_col;
    highp vec3 out_col = RGBtoYIQ(param);
    out_col.x += x;
    highp vec3 param_1 = out_col;
    return YIQtoRGB(param_1);
}

highp vec3 sat_lum(highp vec3 in_col)
{
    highp vec3 param = in_col;
    highp vec3 out_col = RGBtoYIQ(param);
    out_col *= vec3(global.ia_luminance, global.ia_saturation, global.ia_saturation);
    highp vec3 param_1 = out_col;
    return YIQtoRGB(param_1);
}

highp vec3 sRGB_to_XYZ(inout highp vec3 x)
{
    x = mix(pow((x + vec3(0.054999999701976776123046875)) / vec3(1.05499994754791259765625), vec3(2.400000095367431640625)), x / vec3(12.9200000762939453125), step(x, vec3(0.040449999272823333740234375)));
    x *= mat3(vec3(0.41245639324188232421875, 0.3575761020183563232421875, 0.180437505245208740234375), vec3(0.21267290413379669189453125, 0.715152204036712646484375, 0.072175003588199615478515625), vec3(0.01933390088379383087158203125, 0.119191996753215789794921875, 0.950304090976715087890625));
    return x;
}

highp vec3 XYZtoYxy(highp vec3 XYZ)
{
    highp float w = (XYZ.x + XYZ.y) + XYZ.z;
    highp vec3 Yxy;
    Yxy.x = XYZ.y;
    Yxy.y = XYZ.x / w;
    Yxy.z = XYZ.y / w;
    return Yxy;
}

highp float moncurve_r(inout highp float color, highp float gamma, highp float offs)
{
    color = clamp(color, 0.0, 1.0);
    highp float yb = pow((offs * gamma) / ((gamma - 1.0) * (1.0 + offs)), gamma);
    highp float rs = pow((gamma - 1.0) / offs, gamma - 1.0) * pow((1.0 + offs) / gamma, gamma);
    highp float _689;
    if (color > yb)
    {
        _689 = ((1.0 + offs) * pow(color, 1.0 / gamma)) - offs;
    }
    else
    {
        _689 = color * rs;
    }
    color = _689;
    return color;
}

highp float contrast_sigmoid_inv(inout highp float color, inout highp float cont, highp float pivot)
{
    cont = pow(cont - 1.0, 3.0);
    highp float knee = 1.0 / (1.0 + exp(cont * pivot));
    highp float shldr = 1.0 / (1.0 + exp(cont * (pivot - 1.0)));
    color = pivot - (log((1.0 / ((color * (shldr - knee)) + knee)) - 1.0) / cont);
    return color;
}

highp float contrast_sigmoid(inout highp float color, inout highp float cont, highp float pivot)
{
    cont = pow(cont + 1.0, 3.0);
    highp float knee = 1.0 / (1.0 + exp(cont * pivot));
    highp float shldr = 1.0 / (1.0 + exp(cont * (pivot - 1.0)));
    color = ((1.0 / (1.0 + exp(cont * (pivot - color)))) - knee) / (shldr - knee);
    return color;
}

highp float moncurve_f(inout highp float color, highp float gamma, highp float offs)
{
    color = clamp(color, 0.0, 1.0);
    highp float fs = ((gamma - 1.0) / offs) * pow((offs * gamma) / ((gamma - 1.0) * (1.0 + offs)), gamma);
    highp float xb = offs / (gamma - 1.0);
    highp float _608;
    if (color > xb)
    {
        _608 = pow((color + offs) / (1.0 + offs), gamma);
    }
    else
    {
        _608 = color * fs;
    }
    color = _608;
    return color;
}

highp vec3 YxytoXYZ(highp vec3 Yxy)
{
    highp vec3 XYZ;
    XYZ.y = Yxy.x;
    XYZ.x = (Yxy.x * Yxy.y) / Yxy.z;
    XYZ.z = (Yxy.x * ((1.0 - Yxy.y) - Yxy.z)) / Yxy.z;
    return XYZ;
}

highp vec3 XYZ_to_sRGB(inout highp vec3 x)
{
    x *= mat3(vec3(3.240454196929931640625, -1.537138462066650390625, -0.498531401157379150390625), vec3(-0.969265997409820556640625, 1.87601077556610107421875, 0.04155600070953369140625), vec3(0.0556433983147144317626953125, -0.2040258944034576416015625, 1.05722522735595703125));
    x = mix((pow(x, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875), x * 12.9200000762939453125, step(x, vec3(0.003130800090730190277099609375)));
    return x;
}

highp vec3 cntrst(highp vec3 in_col)
{
    highp vec3 param = in_col;
    highp vec3 _2017 = sRGB_to_XYZ(param);
    highp vec3 param_1 = _2017;
    highp vec3 Yxy = XYZtoYxy(param_1);
    highp float param_2 = Yxy.x;
    highp float param_3 = 2.400000095367431640625;
    highp float param_4 = 0.054999999701976776123046875;
    highp float _2026 = moncurve_r(param_2, param_3, param_4);
    highp float toGamma = clamp(_2026, 0.0, 1.0);
    highp float _2032;
    if (global.g_hpfix == 0.0)
    {
        _2032 = toGamma;
    }
    else
    {
        highp float _2040;
        if (Yxy.x > 0.5)
        {
            highp float param_5 = toGamma;
            highp float param_6 = 2.2999999523162841796875;
            highp float param_7 = 0.5;
            highp float _2048 = contrast_sigmoid_inv(param_5, param_6, param_7);
            _2040 = _2048;
        }
        else
        {
            _2040 = toGamma;
        }
        _2032 = _2040;
    }
    toGamma = _2032;
    highp float _2058;
    if (global.g_cntrst > 0.0)
    {
        highp float param_8 = toGamma;
        highp float param_9 = global.g_cntrst;
        highp float param_10 = global.g_mid;
        highp float _2070 = contrast_sigmoid(param_8, param_9, param_10);
        _2058 = _2070;
    }
    else
    {
        highp float param_11 = toGamma;
        highp float param_12 = global.g_cntrst;
        highp float param_13 = global.g_mid;
        highp float _2080 = contrast_sigmoid_inv(param_11, param_12, param_13);
        _2058 = _2080;
    }
    highp float sigmoid = _2058;
    highp float param_14 = sigmoid;
    highp float param_15 = 2.400000095367431640625;
    highp float param_16 = 0.054999999701976776123046875;
    highp float _2087 = moncurve_f(param_14, param_15, param_16);
    highp vec3 out_col = vec3(_2087, Yxy.y, Yxy.z);
    highp vec3 param_17 = out_col;
    highp vec3 param_18 = YxytoXYZ(param_17);
    highp vec3 _2098 = XYZ_to_sRGB(param_18);
    highp vec3 XYZsrgb = clamp(_2098, vec3(0.0), vec3(1.0));
    bool _2104 = global.g_cntrst == 0.0;
    bool _2110;
    if (_2104)
    {
        _2110 = global.g_hpfix == 0.0;
    }
    else
    {
        _2110 = _2104;
    }
    highp vec3 _2111;
    if (_2110)
    {
        _2111 = in_col;
    }
    else
    {
        bool _2118 = global.g_cntrst != 0.0;
        bool _2125;
        if (!_2118)
        {
            _2125 = global.g_hpfix != 0.0;
        }
        else
        {
            _2125 = _2118;
        }
        bvec3 _2128 = bvec3(_2125);
        _2111 = vec3(_2128.x ? XYZsrgb.x : in_col.x, _2128.y ? XYZsrgb.y : in_col.y, _2128.z ? XYZsrgb.z : in_col.z);
    }
    out_col = _2111;
    return out_col;
}

highp vec3 moncurve_f_f3(inout highp vec3 color, highp float gamma, highp float offs)
{
    highp float param = color.x;
    highp float param_1 = gamma;
    highp float param_2 = offs;
    highp float _634 = moncurve_f(param, param_1, param_2);
    color.x = _634;
    highp float param_3 = color.y;
    highp float param_4 = gamma;
    highp float param_5 = offs;
    highp float _643 = moncurve_f(param_3, param_4, param_5);
    color.y = _643;
    highp float param_6 = color.z;
    highp float param_7 = gamma;
    highp float param_8 = offs;
    highp float _652 = moncurve_f(param_6, param_7, param_8);
    color.z = _652;
    return color;
}

highp vec3 gamma_in(highp vec3 in_col)
{
    highp vec3 param = in_col;
    highp float param_1 = global.gamma_in_lvl + 0.1500000059604644775390625;
    highp float param_2 = 0.054999999701976776123046875;
    highp vec3 _749 = moncurve_f_f3(param, param_1, param_2);
    highp vec3 out_col = _749;
    return out_col;
}

highp vec3 sRGB_to_linear(inout highp vec3 color, highp float gamma)
{
    color = clamp(color, vec3(0.0), vec3(1.0));
    highp float _255;
    if (color.x <= 0.040449999272823333740234375)
    {
        _255 = color.x / 12.9200000762939453125;
    }
    else
    {
        _255 = pow((color.x + 0.054999999701976776123046875) / 1.05499994754791259765625, gamma);
    }
    color.x = _255;
    highp float _273;
    if (color.y <= 0.040449999272823333740234375)
    {
        _273 = color.y / 12.9200000762939453125;
    }
    else
    {
        _273 = pow((color.y + 0.054999999701976776123046875) / 1.05499994754791259765625, gamma);
    }
    color.y = _273;
    highp float _291;
    if (color.z <= 0.040449999272823333740234375)
    {
        _291 = color.z / 12.9200000762939453125;
    }
    else
    {
        _291 = pow((color.z + 0.054999999701976776123046875) / 1.05499994754791259765625, gamma);
    }
    color.z = _291;
    return color;
}

highp vec3 wp_adjust(highp vec3 color)
{
    highp float temp = global.temperature / 100.0;
    highp float k = global.temperature / 10000.0;
    highp float lk = log(k);
    highp vec3 wp = vec3(1.0);
    highp float _830;
    if (temp <= 65.0)
    {
        _830 = 1.0;
    }
    else
    {
        _830 = (0.3206836283206939697265625 + (0.1966873109340667724609375 * pow(k - 0.2129861414432525634765625, -1.513901233673095703125))) + ((-0.01388343237340450286865234375) * lk);
    }
    wp.x = _830;
    highp float mg = (1.22691619396209716796875 + (((-1.31094825267791748046875) * pow(k - 0.4426706135272979736328125, 3.0)) * exp((-5.089297771453857421875) * (k - 0.4426706135272979736328125)))) + (0.6453936100006103515625 * lk);
    highp float pg = (0.48601758480072021484375 + (0.18021397292613983154296875 * pow(k - 0.14573068916797637939453125, -1.397716522216796875))) + ((-0.008036988787353038787841796875) * lk);
    highp float _886;
    if (temp <= 65.5)
    {
        _886 = (temp <= 8.0) ? 0.0 : mg;
    }
    else
    {
        _886 = pg;
    }
    wp.y = _886;
    highp float _901;
    if (temp <= 19.0)
    {
        _901 = 0.0;
    }
    else
    {
        highp float _908;
        if (temp >= 66.0)
        {
            _908 = 1.0;
        }
        else
        {
            _908 = (1.6774990558624267578125 + (((-0.02313593961298465728759765625) * pow(k - 1.1367244720458984375, 3.0)) * exp((-4.221279621124267578125) * (k - 1.1367244720458984375)))) + (1.6550276279449462890625 * lk);
        }
        _901 = _908;
    }
    wp.z = _901;
    wp = clamp(wp, vec3(0.0), vec3(1.0));
    wp += vec3(global.wp_red, global.wp_green, global.wp_blue);
    return color * wp;
}

highp vec3 linear_to_sRGB(inout highp vec3 color, highp float gamma)
{
    color = clamp(color, vec3(0.0), vec3(1.0));
    highp float _185;
    if (color.x <= 0.00313066854141652584075927734375)
    {
        _185 = color.x * 12.9200000762939453125;
    }
    else
    {
        _185 = (1.05499994754791259765625 * pow(color.x, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    color.x = _185;
    highp float _208;
    if (color.y <= 0.00313066854141652584075927734375)
    {
        _208 = color.y * 12.9200000762939453125;
    }
    else
    {
        _208 = (1.05499994754791259765625 * pow(color.y, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    color.y = _208;
    highp float _228;
    if (color.z <= 0.00313066854141652584075927734375)
    {
        _228 = color.z * 12.9200000762939453125;
    }
    else
    {
        _228 = (1.05499994754791259765625 * pow(color.z, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    color.z = _228;
    return color;
}

highp vec3 white_point(highp vec3 in_col)
{
    highp vec3 param = in_col;
    highp float param_1 = 2.2000000476837158203125;
    highp vec3 _957 = sRGB_to_linear(param, param_1);
    highp vec3 original = _957;
    highp vec3 param_2 = original;
    highp vec3 adjusted = wp_adjust(param_2);
    highp vec3 param_3 = original;
    highp vec3 _965 = sRGB_to_XYZ(param_3);
    highp vec3 param_4 = _965;
    highp vec3 base_luma = XYZtoYxy(param_4);
    highp vec3 param_5 = adjusted;
    highp vec3 _971 = sRGB_to_XYZ(param_5);
    highp vec3 param_6 = _971;
    highp vec3 adjusted_luma = XYZtoYxy(param_6);
    highp vec3 _978;
    if (global.luma_preserve > 0.5)
    {
        _978 = adjusted_luma + (vec3(base_luma.x, 0.0, 0.0) - vec3(adjusted_luma.x, 0.0, 0.0));
    }
    else
    {
        _978 = adjusted_luma;
    }
    adjusted = _978;
    highp vec3 param_7 = adjusted;
    highp vec3 param_8 = YxytoXYZ(param_7);
    highp vec3 _997 = XYZ_to_sRGB(param_8);
    highp vec3 param_9 = _997;
    highp float param_10 = 2.2000000476837158203125;
    highp vec3 _1000 = linear_to_sRGB(param_9, param_10);
    return _1000;
}

highp vec3 black_level(highp vec3 in_col)
{
    highp vec3 out_col = in_col;
    out_col += ((vec3(1.0) - out_col) * (global.ia_black_level / 20.0));
    return out_col;
}

highp vec3 channel_mix(highp vec3 in_col)
{
    highp vec3 out_col = in_col * vec3(global.ia_rr, global.ia_gg, global.ia_bb);
    return out_col;
}

highp vec3 border_mask(highp vec3 in_col, highp vec2 coord)
{
    bool _773 = coord.y > global.ia_TOPMASK;
    bool _783;
    if (_773)
    {
        _783 = coord.y < (1.0 - global.ia_BOTMASK);
    }
    else
    {
        _783 = _773;
    }
    bvec3 _787 = bvec3(_783);
    highp vec3 out_col = vec3(_787.x ? in_col.x : vec3(0.0).x, _787.y ? in_col.y : vec3(0.0).y, _787.z ? in_col.z : vec3(0.0).z);
    bool _794 = coord.x > global.ia_LMASK;
    bool _804;
    if (_794)
    {
        _804 = coord.x < (1.0 - global.ia_RMASK);
    }
    else
    {
        _804 = _794;
    }
    bvec3 _806 = bvec3(_804);
    out_col = vec3(_806.x ? out_col.x : vec3(0.0).x, _806.y ? out_col.y : vec3(0.0).y, _806.z ? out_col.z : vec3(0.0).z);
    return out_col;
}

highp vec3 moncurve_r_f3(inout highp vec3 color, highp float gamma, highp float offs)
{
    highp float param = color.x;
    highp float param_1 = gamma;
    highp float param_2 = offs;
    highp float _716 = moncurve_r(param, param_1, param_2);
    color.x = _716;
    highp float param_3 = color.y;
    highp float param_4 = gamma;
    highp float param_5 = offs;
    highp float _725 = moncurve_r(param_3, param_4, param_5);
    color.y = _725;
    highp float param_6 = color.z;
    highp float param_7 = gamma;
    highp float param_8 = offs;
    highp float _734 = moncurve_r(param_6, param_7, param_8);
    color.z = _734;
    return color;
}

highp vec3 gamma_out(highp vec3 in_col)
{
    highp vec3 param = in_col;
    highp float param_1 = global.gamma_out_lvl + 0.20000000298023223876953125;
    highp float param_2 = 0.054999999701976776123046875;
    highp vec3 _763 = moncurve_r_f3(param, param_1, param_2);
    highp vec3 out_col = _763;
    return out_col;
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

highp float corner(inout highp vec2 coord)
{
    coord = (coord - vec2(0.5)) + vec2(0.5);
    coord = min(coord, vec2(1.0) - coord) * vec2(1.0, 0.75);
    highp vec2 cdist = vec2(global.cornersize);
    coord = cdist - min(coord, cdist);
    highp float dist = sqrt(dot(coord, coord));
    return clamp((cdist.x - dist) * global.cornersmooth, 0.0, 1.0);
}

void main()
{
    mask = int(global.mask_picker);
    sinangle = sin(vec2(global.x_tilt, global.y_tilt));
    cosangle = cos(vec2(global.x_tilt, global.y_tilt));
    highp vec2 coord = vTexCoord;
    highp vec2 param = vTexCoord;
    highp vec4 param_1 = registers.SourceSize;
    coord = sharp(param, param_1);
    highp vec2 param_2 = coord;
    highp vec2 _2529 = warp(param_2);
    coord = _2529;
    highp vec3 res = texture(Source, coord).xyz;
    highp vec3 param_3 = res;
    highp vec2 param_4 = vTexCoord;
    highp float param_5 = global.ia_GRAIN_STR;
    uint param_6 = registers.FrameCount;
    res = luma_grain(param_3, param_4, param_5, param_6);
    highp vec3 param_7 = res;
    res = sat_lum(param_7);
    highp vec3 param_8 = res;
    res = cntrst(param_8);
    highp vec3 param_9 = res;
    res = gamma_in(param_9);
    highp vec3 param_10 = res;
    res = white_point(param_10);
    highp vec3 param_11 = res;
    res = black_level(param_11);
    highp vec3 param_12 = res;
    res = channel_mix(param_12);
    highp vec3 param_13 = res;
    highp vec2 param_14 = coord;
    res = border_mask(param_13, param_14);
    highp vec3 param_15 = res;
    res = gamma_out(param_15);
    highp vec2 param_16 = gl_FragCoord.xy;
    highp float param_17 = global.mask_strength;
    int param_18 = mask;
    res *= mask_weights(param_16, param_17, param_18);
    highp vec2 param_19 = coord;
    highp float _2593 = corner(param_19);
    res *= _2593;
    FragColor = vec4(res, 1.0);
}

