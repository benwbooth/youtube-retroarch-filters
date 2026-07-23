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
    highp float g_csize;
    highp float g_bsize;
    highp float g_flicker;
    highp float g_shaker;
    highp float g_refltog;
    highp float g_reflstr;
    highp float g_reflgrain;
    highp float g_fresnel;
    highp float g_reflblur;
    highp float gz;
    highp float gx;
    highp float gy;
    highp float gzr;
    highp float gzg;
    highp float gzb;
    highp float goxr;
    highp float goyr;
    highp float goxg;
    highp float goyg;
    highp float goxb;
    highp float goyb;
    highp float TO;
    highp float PH;
    highp float PER;
    highp float ASAT;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D OriginalHistory1;
uniform highp sampler2D OriginalHistory2;
uniform highp sampler2D OriginalHistory3;
uniform highp sampler2D OriginalHistory4;
uniform highp sampler2D OriginalHistory5;
uniform highp sampler2D OriginalHistory6;

in highp vec2 vTexCoord;
in highp vec4 t1;
in highp vec4 t2;
in highp vec4 t3;
layout(location = 0) out highp vec4 FragColor;

highp float rand(highp float co, highp float size)
{
    return fract(sin(co * 12.98980045318603515625) * size);
}

highp vec3 afterglow(highp float Pho, highp vec3 decay)
{
    highp vec3 RGB = vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625);
    highp vec3 NTSC = vec3(0.310000002384185791015625, 0.5950000286102294921875, 0.0949999988079071044921875);
    highp vec3 NTSC_J = vec3(0.2800000011920928955078125, 0.605000019073486328125, 0.115000002086162567138671875);
    highp vec3 PAL = vec3(0.2899999916553497314453125, 0.60000002384185791015625, 0.10999999940395355224609375);
    highp vec3 p_in;
    if (Pho == 0.0)
    {
        p_in = RGB;
    }
    else
    {
        if (Pho == 1.0)
        {
            p_in = NTSC;
        }
        else
        {
            if (Pho == 2.0)
            {
                p_in = NTSC_J;
            }
            else
            {
                if (Pho == 3.0)
                {
                    p_in = PAL;
                }
            }
        }
    }
    highp vec3 p_res = (p_in / vec3(0.2125999033451080322265625, 0.715178966522216796875, 0.0722211897373199462890625)) / vec3(10.0);
    highp float decr = clamp((log(1.0 / p_res.x) + 0.20000000298023223876953125) / decay.x, 0.0, 1.0);
    highp float decg = clamp((log(1.0 / p_res.y) + 0.20000000298023223876953125) / decay.y, 0.0, 1.0);
    highp float decb = clamp((log(1.0 / p_res.z) + 0.20000000298023223876953125) / decay.z, 0.0, 1.0);
    return vec3(decr, decg, decb);
}

highp vec3 sRGB_to_linear(inout highp vec3 color, highp float gamma)
{
    color = clamp(color, vec3(0.0), vec3(1.0));
    highp float _147;
    if (color.x <= 0.040449999272823333740234375)
    {
        _147 = color.x / 12.9200000762939453125;
    }
    else
    {
        _147 = pow((color.x + 0.054999999701976776123046875) / 1.05499994754791259765625, gamma);
    }
    color.x = _147;
    highp float _165;
    if (color.y <= 0.040449999272823333740234375)
    {
        _165 = color.y / 12.9200000762939453125;
    }
    else
    {
        _165 = pow((color.y + 0.054999999701976776123046875) / 1.05499994754791259765625, gamma);
    }
    color.y = _165;
    highp float _183;
    if (color.z <= 0.040449999272823333740234375)
    {
        _183 = color.z / 12.9200000762939453125;
    }
    else
    {
        _183 = pow((color.z + 0.054999999701976776123046875) / 1.05499994754791259765625, gamma);
    }
    color.z = _183;
    return color;
}

highp vec3 wp_adjust(highp vec3 color)
{
    highp float temp = global.temperature / 100.0;
    highp float k = global.temperature / 10000.0;
    highp float lk = log(k);
    highp vec3 wp = vec3(1.0);
    highp float _348;
    if (temp <= 65.0)
    {
        _348 = 1.0;
    }
    else
    {
        _348 = (0.3206836283206939697265625 + (0.1966873109340667724609375 * pow(k - 0.2129861414432525634765625, -1.513901233673095703125))) + ((-0.01388343237340450286865234375) * lk);
    }
    wp.x = _348;
    highp float mg = (1.22691619396209716796875 + (((-1.31094825267791748046875) * pow(k - 0.4426706135272979736328125, 3.0)) * exp((-5.089297771453857421875) * (k - 0.4426706135272979736328125)))) + (0.6453936100006103515625 * lk);
    highp float pg = (0.48601758480072021484375 + (0.18021397292613983154296875 * pow(k - 0.14573068916797637939453125, -1.397716522216796875))) + ((-0.008036988787353038787841796875) * lk);
    highp float _404;
    if (temp <= 65.5)
    {
        _404 = (temp <= 8.0) ? 0.0 : mg;
    }
    else
    {
        _404 = pg;
    }
    wp.y = _404;
    highp float _419;
    if (temp <= 19.0)
    {
        _419 = 0.0;
    }
    else
    {
        highp float _426;
        if (temp >= 66.0)
        {
            _426 = 1.0;
        }
        else
        {
            _426 = (1.6774990558624267578125 + (((-0.02313593961298465728759765625) * pow(k - 1.1367244720458984375, 3.0)) * exp((-4.221279621124267578125) * (k - 1.1367244720458984375)))) + (1.6550276279449462890625 * lk);
        }
        _419 = _426;
    }
    wp.z = _419;
    wp = clamp(wp, vec3(0.0), vec3(1.0));
    wp += vec3(global.wp_red, global.wp_green, global.wp_blue);
    return color * wp;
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

highp vec3 linear_to_sRGB(inout highp vec3 color, highp float gamma)
{
    color = clamp(color, vec3(0.0), vec3(1.0));
    highp float _77;
    if (color.x <= 0.00313066854141652584075927734375)
    {
        _77 = color.x * 12.9200000762939453125;
    }
    else
    {
        _77 = (1.05499994754791259765625 * pow(color.x, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    color.x = _77;
    highp float _100;
    if (color.y <= 0.00313066854141652584075927734375)
    {
        _100 = color.y * 12.9200000762939453125;
    }
    else
    {
        _100 = (1.05499994754791259765625 * pow(color.y, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    color.y = _100;
    highp float _120;
    if (color.z <= 0.00313066854141652584075927734375)
    {
        _120 = color.z * 12.9200000762939453125;
    }
    else
    {
        _120 = (1.05499994754791259765625 * pow(color.z, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    color.z = _120;
    return color;
}

highp vec3 white_point(highp vec3 in_col)
{
    highp vec3 param = in_col;
    highp float param_1 = 2.2000000476837158203125;
    highp vec3 _476 = sRGB_to_linear(param, param_1);
    highp vec3 original = _476;
    highp vec3 param_2 = original;
    highp vec3 adjusted = wp_adjust(param_2);
    highp vec3 param_3 = original;
    highp vec3 _484 = sRGB_to_XYZ(param_3);
    highp vec3 param_4 = _484;
    highp vec3 base_luma = XYZtoYxy(param_4);
    highp vec3 param_5 = adjusted;
    highp vec3 _490 = sRGB_to_XYZ(param_5);
    highp vec3 param_6 = _490;
    highp vec3 adjusted_luma = XYZtoYxy(param_6);
    highp vec3 _498;
    if (global.luma_preserve > 0.5)
    {
        _498 = adjusted_luma + (vec3(base_luma.x, 0.0, 0.0) - vec3(adjusted_luma.x, 0.0, 0.0));
    }
    else
    {
        _498 = adjusted_luma;
    }
    adjusted = _498;
    highp vec3 param_7 = adjusted;
    highp vec3 param_8 = YxytoXYZ(param_7);
    highp vec3 _517 = XYZ_to_sRGB(param_8);
    highp vec3 param_9 = _517;
    highp float param_10 = 2.2000000476837158203125;
    highp vec3 _520 = linear_to_sRGB(param_9, param_10);
    return _520;
}

highp float randg(highp float x)
{
    return fract(x * 0.024390242993831634521484375);
}

highp float mod289(highp float x)
{
    return x - (floor(x / 289.0) * 289.0);
}

highp float permute(highp float x)
{
    highp float param = ((34.0 * x) + 1.0) * x;
    return mod289(param);
}

highp float corner(inout highp vec2 coord)
{
    coord *= (global.OriginalSize.xy / global.SourceSize.xy);
    coord = ((coord - vec2(0.5)) * 1.0) + vec2(0.5);
    coord = min(coord, vec2(1.0) - coord) * vec2(1.0, global.OutputSize.y / global.OutputSize.x);
    highp vec2 cdist = vec2(max(params.g_csize, max((1.0 - smoothstep(100.0, 600.0, params.g_bsize)) * 0.00999999977648258209228515625, 0.00200000009499490261077880859375)));
    coord = cdist - min(coord, cdist);
    highp float dist = sqrt(dot(coord, coord));
    return clamp((cdist.x - dist) * params.g_bsize, 0.0, 1.0);
}

void main()
{
    highp vec2 c_dist = (vec2(0.5) * global.SourceSize.xy) / global.OutputSize.xy;
    highp vec2 ch_dist = (global.SourceSize.xy / global.OutputSize.xy) / vec2(2.0);
    highp vec2 vpos = vTexCoord * (global.OutputSize.xy / global.SourceSize.xy);
    highp float vert_msk = abs(1.0 - vpos.y);
    highp float center_msk = clamp(abs((1.0 - ((vTexCoord.x * global.SourceSize.x) / global.OutputSize.x)) - ch_dist.x), 0.0, 1.0);
    highp float horiz_msk = clamp(max(center_msk - 0.20000000298023223876953125, 0.0) + 0.100000001490116119384765625, 0.0, 1.0);
    highp float zoom = fract(params.gz) / 10.0;
    highp float scale = 2.0 + (params.g_shaker / 0.0500000007450580596923828125);
    highp float prob = 0.5 + (params.g_shaker / 3.0);
    highp float param = float(global.FrameCount);
    highp float param_1 = 43758.546875;
    highp float param_2 = float(global.FrameCount);
    highp float param_3 = 4.3758544921875;
    highp float shaker = (rand(param, param_1) * rand(param_2, param_3)) * params.g_shaker;
    highp float param_4 = float(global.FrameCount);
    highp float param_5 = 53.758544921875;
    shaker += ((((shaker * round(rand(param_4, param_5) * prob)) * scale) * clamp(params.g_shaker, 0.0, 0.00999999977648258209228515625)) * 100.0);
    highp vec2 coords = vec2(params.gx, params.gy + (shaker * 0.5));
    highp vec2 coordsr = vec2(params.goxr, params.goyr + shaker);
    highp vec2 coordsg = vec2(params.goxg, params.goyg + shaker);
    highp vec2 coordsb = vec2(params.goxb, params.goyb + shaker);
    highp float cr = texture(Source, (((vTexCoord - c_dist) / vec2((fract(params.gzr) / 20.0) + 1.0)) + c_dist) + (coordsr / vec2(40.0))).x;
    highp float cg = texture(Source, (((vTexCoord - c_dist) / vec2((fract(params.gzg) / 20.0) + 1.0)) + c_dist) + (coordsg / vec2(40.0))).y;
    highp float cb = texture(Source, (((vTexCoord - c_dist) / vec2((fract(params.gzb) / 20.0) + 1.0)) + c_dist) + (coordsb / vec2(40.0))).z;
    highp vec3 color = vec3(cr, cg, cb);
    highp float param_6 = params.PH;
    highp vec3 param_7 = vec3(params.PER) * 10.0;
    highp vec3 color1 = texture(OriginalHistory1, vTexCoord).xyz * afterglow(param_6, param_7);
    highp float param_8 = params.PH;
    highp vec3 param_9 = vec3(params.PER) * 20.0;
    highp vec3 color2 = texture(OriginalHistory2, vTexCoord).xyz * afterglow(param_8, param_9);
    highp float param_10 = params.PH;
    highp vec3 param_11 = vec3(params.PER) * 30.0;
    highp vec3 color3 = texture(OriginalHistory3, vTexCoord).xyz * afterglow(param_10, param_11);
    highp float param_12 = params.PH;
    highp vec3 param_13 = vec3(params.PER) * 40.0;
    highp vec3 color4 = texture(OriginalHistory4, vTexCoord).xyz * afterglow(param_12, param_13);
    highp float param_14 = params.PH;
    highp vec3 param_15 = vec3(params.PER) * 50.0;
    highp vec3 color5 = texture(OriginalHistory5, vTexCoord).xyz * afterglow(param_14, param_15);
    highp float param_16 = params.PH;
    highp vec3 param_17 = vec3(params.PER) * 60.0;
    highp vec3 color6 = texture(OriginalHistory6, vTexCoord).xyz * afterglow(param_16, param_17);
    highp vec3 glow = max(max(max(max(max(color1, color2), color3), color4), color5), color6);
    glow = normalize(pow(glow + vec3(0.001000000047497451305389404296875), vec3(params.ASAT))) * length(glow);
    highp float glowY = dot(pow(glow, vec3(2.2000000476837158203125)), vec3(0.2125999927520751953125, 0.715179979801177978515625, 0.0722199976444244384765625));
    highp float colorY = dot(pow(color, vec3(2.2000000476837158203125)), vec3(0.2125999927520751953125, 0.715179979801177978515625, 0.0722199976444244384765625));
    bvec3 _1097 = bvec3(colorY > glowY);
    highp vec3 colormax = vec3(_1097.x ? color.x : glow.x, _1097.y ? color.y : glow.y, _1097.z ? color.z : glow.z);
    highp vec3 _1103;
    if (params.TO == 0.0)
    {
        _1103 = color;
    }
    else
    {
        _1103 = clamp(colormax, vec3(0.0), vec3(1.0));
    }
    color = _1103;
    highp float rA = texture(Source, (((t1.xw - c_dist) / vec2(((fract(params.gzr) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsr + coords) / vec2(20.0))).x;
    highp float rB = texture(Source, (((t1.yw - c_dist) / vec2(((fract(params.gzr) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsr + coords) / vec2(20.0))).x;
    highp float rC = texture(Source, (((t1.zw - c_dist) / vec2(((fract(params.gzr) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsr + coords) / vec2(20.0))).x;
    highp float rD = texture(Source, (((t2.xw - c_dist) / vec2(((fract(params.gzr) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsr + coords) / vec2(20.0))).x;
    highp float rE = texture(Source, (((t2.yw - c_dist) / vec2(((fract(params.gzr) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsr + coords) / vec2(20.0))).x;
    highp float rF = texture(Source, (((t2.zw - c_dist) / vec2(((fract(params.gzr) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsr + coords) / vec2(20.0))).x;
    highp float rG = texture(Source, (((t3.xw - c_dist) / vec2(((fract(params.gzr) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsr + coords) / vec2(20.0))).x;
    highp float rH = texture(Source, (((t3.yw - c_dist) / vec2(((fract(params.gzr) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsr + coords) / vec2(20.0))).x;
    highp float rI = texture(Source, (((t3.zw - c_dist) / vec2(((fract(params.gzr) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsr + coords) / vec2(20.0))).x;
    highp float gA = texture(Source, (((t1.xw - c_dist) / vec2(((fract(params.gzg) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsg + coords) / vec2(20.0))).y;
    highp float gB = texture(Source, (((t1.yw - c_dist) / vec2(((fract(params.gzg) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsg + coords) / vec2(20.0))).y;
    highp float gC = texture(Source, (((t1.zw - c_dist) / vec2(((fract(params.gzg) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsg + coords) / vec2(20.0))).y;
    highp float gD = texture(Source, (((t2.xw - c_dist) / vec2(((fract(params.gzg) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsg + coords) / vec2(20.0))).y;
    highp float gE = texture(Source, (((t2.yw - c_dist) / vec2(((fract(params.gzg) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsg + coords) / vec2(20.0))).y;
    highp float gF = texture(Source, (((t2.zw - c_dist) / vec2(((fract(params.gzg) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsg + coords) / vec2(20.0))).y;
    highp float gG = texture(Source, (((t3.xw - c_dist) / vec2(((fract(params.gzg) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsg + coords) / vec2(20.0))).y;
    highp float gH = texture(Source, (((t3.yw - c_dist) / vec2(((fract(params.gzg) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsg + coords) / vec2(20.0))).y;
    highp float gI = texture(Source, (((t3.zw - c_dist) / vec2(((fract(params.gzg) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsg + coords) / vec2(20.0))).y;
    highp float bA = texture(Source, (((t1.xw - c_dist) / vec2(((fract(params.gzb) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsb + coords) / vec2(20.0))).z;
    highp float bB = texture(Source, (((t1.yw - c_dist) / vec2(((fract(params.gzb) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsb + coords) / vec2(20.0))).z;
    highp float bC = texture(Source, (((t1.zw - c_dist) / vec2(((fract(params.gzb) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsb + coords) / vec2(20.0))).z;
    highp float bD = texture(Source, (((t2.xw - c_dist) / vec2(((fract(params.gzb) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsb + coords) / vec2(20.0))).z;
    highp float bE = texture(Source, (((t2.yw - c_dist) / vec2(((fract(params.gzb) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsb + coords) / vec2(20.0))).z;
    highp float bF = texture(Source, (((t2.zw - c_dist) / vec2(((fract(params.gzb) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsb + coords) / vec2(20.0))).z;
    highp float bG = texture(Source, (((t3.xw - c_dist) / vec2(((fract(params.gzb) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsb + coords) / vec2(20.0))).z;
    highp float bH = texture(Source, (((t3.yw - c_dist) / vec2(((fract(params.gzb) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsb + coords) / vec2(20.0))).z;
    highp float bI = texture(Source, (((t3.zw - c_dist) / vec2(((fract(params.gzb) / 10.0) + zoom) + 1.0)) + c_dist) + ((coordsb + coords) / vec2(20.0))).z;
    highp vec3 sumA = vec3(rA, gA, bA);
    highp vec3 sumB = vec3(rB, gB, bB);
    highp vec3 sumC = vec3(rC, gC, bC);
    highp vec3 sumD = vec3(rD, gD, bD);
    highp vec3 sumE = vec3(rE, gE, bE);
    highp vec3 sumF = vec3(rF, gF, bF);
    highp vec3 sumG = vec3(rG, gG, bG);
    highp vec3 sumH = vec3(rH, gH, bH);
    highp vec3 sumI = vec3(rI, gI, bI);
    highp vec3 blurred = ((((((((sumE + sumA) + sumC) + sumD) + sumF) + sumG) + sumI) + sumB) + sumH) / vec3(9.0);
    vpos *= (vec2(1.0) - vpos);
    highp float vig = (vpos.x * vpos.y) * 10.0;
    highp float vig_msk = abs(1.0 - vig) * ((center_msk * 2.0) + 0.300000011920928955078125);
    vig = (abs(1.0 - pow(vig, 0.100000001490116119384765625)) * vert_msk) * ((center_msk * 2.0) + 0.300000011920928955078125);
    blurred *= min(vig_msk + (1.0 - params.g_fresnel), 1.0);
    vig = clamp(vig * params.g_fresnel, 0.001000000047497451305389404296875, 1.0);
    highp vec3 param_18 = vec3(vig);
    highp vec3 vig_c = white_point(param_18);
    highp vec4 reflection = clamp(vec4((vec3(1.0) - ((vec3(1.0) - color) * (vec3(1.0) - (blurred * params.g_reflstr)))) / vec3(1.0 + (params.g_reflstr / 3.0)), 1.0), vec4(0.0), vec4(1.0));
    highp float param_19 = (sin(vTexCoord.x / vTexCoord.y) * mod(float(global.FrameCount), 79.0)) + 22.7590007781982421875;
    highp vec3 m = vec3(vTexCoord, randg(param_19)) + vec3(1.0);
    highp float param_20 = m.x;
    highp float param_21 = permute(param_20) + m.y;
    highp float param_22 = permute(param_21) + m.z;
    highp float h = permute(param_22);
    if (params.g_reflgrain > 0.0)
    {
        highp float param_23 = h;
        highp vec3 _noise;
        _noise.x = randg(param_23);
        highp float param_24 = h;
        h = permute(param_24);
        highp float param_25 = h;
        _noise.y = randg(param_25);
        highp float param_26 = h;
        h = permute(param_26);
        highp float param_27 = h;
        _noise.z = randg(param_27);
        highp float param_28 = h;
        h = permute(param_28);
        vig_c += ((_noise - vec3(0.5)) * params.g_reflgrain);
    }
    reflection = clamp(vec4(vec3(1.0) - ((vec3(1.0) - reflection.xyz) * (vec3(1.0) - (vig_c / vec3(7.0)))), 1.0), vec4(0.0), vec4(1.0));
    vpos *= (global.SourceSize.xy / global.OutputSize.xy);
    highp float _2042;
    if (params.g_flicker == 0.0)
    {
        _2042 = 1.0;
    }
    else
    {
        highp float param_29 = float(global.FrameCount);
        highp float param_30 = 4.3758544921875;
        _2042 = mix(1.0 - (params.g_flicker / 10.0), 1.0, rand(param_29, param_30));
    }
    highp float flicker = _2042;
    highp vec4 _2061;
    if (params.g_refltog == 0.0)
    {
        _2061 = clamp(texture(Source, vTexCoord) * flicker, vec4(0.0), vec4(1.0));
    }
    else
    {
        _2061 = clamp(reflection * flicker, vec4(0.0), vec4(1.0));
    }
    reflection = _2061;
    highp vec2 param_31 = vpos;
    highp float _2084 = corner(param_31);
    FragColor = reflection * _2084;
}

