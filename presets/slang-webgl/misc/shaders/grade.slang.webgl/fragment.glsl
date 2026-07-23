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
    highp float g_vignette;
    highp float g_Dark_to_Dim;
    highp float g_GCompress;
    highp float wp_temperature;
    highp float g_analog;
    highp float g_digital;
    highp float g_sfixes;
    highp float g_MD_Pal;
    highp float g_SMS_bl;
    highp float g_CRT_br;
    highp float g_CRT_bg;
    highp float g_CRT_bb;
    highp float g_CRT_rf;
    highp float g_CRT_sl;
    highp float g_satr;
    highp float g_satg;
    highp float g_satb;
    highp float LUT_Size1;
    highp float LUT1_toggle;
    highp float LUT_Size2;
    highp float LUT2_toggle;
};

uniform UBO global;

struct Push
{
    highp float g_signal_type;
    highp float g_crtgamut;
    highp float g_space_out;
    highp float g_hue_degrees;
    highp float g_U_SHIFT;
    highp float g_V_SHIFT;
    highp float g_U_MUL;
    highp float g_V_MUL;
    highp float g_CRT_b;
    highp float g_CRT_c;
    highp float g_CRT_l;
    highp float g_lum_fix;
    highp float g_vstr;
    highp float g_vpower;
    highp float g_sat;
    highp float g_vibr;
    highp float g_lum;
    highp float g_cntrst;
    highp float g_mid;
    highp float g_lift;
    highp float blr;
    highp float blg;
    highp float blb;
    highp float wlr;
    highp float wlg;
    highp float wlb;
    highp float rg;
    highp float rb;
    highp float gr;
    highp float gb;
    highp float br;
    highp float bg;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D SamplerLUT1;
uniform highp sampler2D SamplerLUT2;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float contrast_sigmoid_inv(inout highp float color, inout highp float cont, highp float pivot)
{
    cont = pow(cont - 1.0, 3.0);
    highp float knee = 1.0 / (1.0 + exp(cont * pivot));
    highp float shldr = 1.0 / (1.0 + exp(cont * (pivot - 1.0)));
    color = pivot - (log((1.0 / ((color * (shldr - knee)) + knee)) - 1.0) / cont);
    return color;
}

highp float Quantize8(inout highp float col)
{
    col = min(255.0, floor((col * 255.0) + 0.5));
    return col;
}

highp vec3 r601_YUV(highp vec3 RGB, highp float NTSC_U)
{
    highp mat3 conv_mat = mat3(vec3(0.298911988735198974609375, 0.586602985858917236328125, 0.114485003054141998291015625), vec3(-0.147111594676971435546875, -0.28870069980621337890625, 0.435812294483184814453125), vec3(0.61585772037506103515625, -0.5152904987335205078125, -0.100567214190959930419921875));
    highp vec3 YUV = RGB * conv_mat;
    highp float _1328;
    if (NTSC_U == 1.0)
    {
        _1328 = (YUV.x * 219.0) + 16.0;
    }
    else
    {
        _1328 = YUV.x * 235.0;
    }
    YUV.x = _1328;
    return vec3(YUV.x / 255.0, YUV.yz);
}

highp vec3 Quantize8_f3(inout highp vec3 col)
{
    highp float param = col.x;
    highp float _1393 = Quantize8(param);
    col.x = _1393;
    highp float param_1 = col.y;
    highp float _1398 = Quantize8(param_1);
    col.y = _1398;
    highp float param_2 = col.z;
    highp float _1403 = Quantize8(param_2);
    col.z = _1403;
    return col;
}

highp vec3 YUV_r601(inout highp vec3 YUV, highp float NTSC_U)
{
    YUV.x = (YUV.x - ((NTSC_U == 1.0) ? 0.062745101749897003173828125 : 0.0)) * (255.0 / ((NTSC_U == 1.0) ? 219.0 : 235.0));
    return YUV * mat3(vec3(1.0, -2.9378826482684416987467557191849e-08, 1.13839280605316162109375), vec3(1.0, -0.396552562713623046875, -0.580084383487701416015625), vec3(1.0, 2.0318725109100341796875, 0.0));
}

highp vec3 mixfix(highp vec3 a, highp vec3 b, highp float c)
{
    highp vec3 _835;
    if (a.z < 1.0)
    {
        _835 = mix(a, b, vec3(c));
    }
    else
    {
        _835 = a;
    }
    return _835;
}

highp float EOTF_1886a(inout highp float color, highp float bl, highp float brightness, highp float contrast)
{
    highp float b = pow(bl, 0.4166666567325592041015625);
    highp float a = 6.81292057037353515625 - b;
    b = ((brightness - 50.0) / 250.0) + (b / a);
    highp float _425;
    if (contrast != 50.0)
    {
        _425 = pow(2.0, (contrast - 50.0) / 50.0);
    }
    else
    {
        _425 = 1.0;
    }
    a = _425;
    highp float Lw = 1.0 * a;
    highp float Lb = min(b * a, 0.3499999940395355224609375);
    highp float k = Lw / pow(1.0 + Lb, 2.599999904632568359375);
    highp float sl = k * pow(0.3499999940395355224609375 + Lb, -0.4000000059604644775390625);
    highp float _459;
    if (color >= 0.3499999940395355224609375)
    {
        _459 = k * pow(color + Lb, 2.599999904632568359375);
    }
    else
    {
        _459 = sl * pow(color + Lb, 3.0);
    }
    color = _459;
    highp float bc = 0.00446395017206668853759765625 * pow(bl, 1.234859943389892578125);
    color = min(max(color - bc, 0.0) * (1.0 / (1.0 - bc)), 1.0);
    color = pow(color, 1.0 - (0.00843282975256443023681640625 * pow(bl, 1.22743999958038330078125)));
    return color;
}

highp vec3 EOTF_1886a_f3(inout highp vec3 color, highp float BlackLevel, highp float brightness, highp float contrast)
{
    highp float param = color.x;
    highp float param_1 = BlackLevel;
    highp float param_2 = brightness;
    highp float param_3 = contrast;
    highp float _511 = EOTF_1886a(param, param_1, param_2, param_3);
    color.x = _511;
    highp float param_4 = color.y;
    highp float param_5 = BlackLevel;
    highp float param_6 = brightness;
    highp float param_7 = contrast;
    highp float _522 = EOTF_1886a(param_4, param_5, param_6, param_7);
    color.y = _522;
    highp float param_8 = color.z;
    highp float param_9 = BlackLevel;
    highp float param_10 = brightness;
    highp float param_11 = contrast;
    highp float _533 = EOTF_1886a(param_8, param_9, param_10, param_11);
    color.z = _533;
    return color;
}

highp mat3 RGB_to_XYZ_mat(highp mat3 primaries)
{
    highp vec3 T = vec3(0.950457394123077392578125, 1.0, 1.089436054229736328125) * inverse(primaries);
    highp mat3 TB = mat3(vec3(T.x, 0.0, 0.0), vec3(0.0, T.y, 0.0), vec3(0.0, 0.0, T.z));
    return TB * primaries;
}

highp vec3 wp_adjust(highp vec3 RGB, highp float temperature, highp mat3 primaries, highp mat3 display)
{
    highp float temp3 = 1000.0 / temperature;
    highp float temp6 = 1000000.0 / pow(temperature, 2.0);
    highp float temp9 = 1000000000.0 / pow(temperature, 3.0);
    highp vec3 wp = vec3(1.0);
    highp float _262;
    if (temperature < 5500.0)
    {
        _262 = ((0.24405799806118011474609375 + (0.09899710118770599365234375 * temp3)) + (2.9654500484466552734375 * temp6)) - (4.59673023223876953125 * temp9);
    }
    else
    {
        highp float _282;
        if (temperature < 8000.0)
        {
            _282 = ((0.20003299415111541748046875 + (0.95456302165985107421875 * temp3)) - (2.5316898822784423828125 * temp6)) + (7.08578014373779296875 * temp9);
        }
        else
        {
            _282 = ((0.23704500496387481689453125 + (0.24374400079250335693359375 * temp3)) + (1.940619945526123046875 * temp6)) - (2.1100399494171142578125 * temp9);
        }
        _262 = _282;
    }
    wp.x = _262;
    wp.y = (((-0.2752749919891357421875) + (2.873960018157958984375 * wp.x)) - (3.0203399658203125 * pow(wp.x, 2.0))) + (0.0297407992184162139892578125 * pow(wp.x, 3.0));
    wp.z = (1.0 - wp.x) - wp.y;
    highp vec3 VKV = (vec3(wp.x / wp.y, 1.0, wp.z / wp.y) * mat3(vec3(0.4012880027294158935546875, -0.2502680122852325439453125, -0.00207899999804794788360595703125), vec3(0.650173008441925048828125, 1.20441401004791259765625, 0.04895199835300445556640625), vec3(-0.0514609999954700469970703125, 0.0458539985120296478271484375, 0.95312702655792236328125))) / vec3(0.1288742125034332275390625, 1.87570583820343017578125, 1.0353133678436279296875);
    highp mat3 VK = mat3(vec3(VKV.x, 0.0, 0.0), vec3(0.0, VKV.y, 0.0), vec3(0.0, 0.0, VKV.z));
    highp mat3 _385 = inverse(mat3(vec3(0.4012880027294158935546875, -0.2502680122852325439453125, -0.00207899999804794788360595703125), vec3(0.650173008441925048828125, 1.20441401004791259765625, 0.04895199835300445556640625), vec3(-0.0514609999954700469970703125, 0.0458539985120296478271484375, 0.95312702655792236328125)));
    highp mat3 CAM = mat3(vec3(0.4012880027294158935546875, -0.2502680122852325439453125, -0.00207899999804794788360595703125), vec3(0.650173008441925048828125, 1.20441401004791259765625, 0.04895199835300445556640625), vec3(-0.0514609999954700469970703125, 0.0458539985120296478271484375, 0.95312702655792236328125)) * (VK * _385);
    highp mat3 param = primaries;
    highp mat3 mata = RGB_to_XYZ_mat(param);
    highp mat3 param_1 = display;
    highp mat3 matb = RGB_to_XYZ_mat(param_1);
    return RGB * ((mata * CAM) * inverse(matb));
}

highp vec3 RGB_to_XYZ(highp vec3 RGB, highp mat3 primaries)
{
    highp mat3 param = primaries;
    return RGB * RGB_to_XYZ_mat(param);
}

highp float SatMask(highp float color_r, highp float color_g, highp float color_b)
{
    highp float max_rgb = max(color_r, max(color_g, color_b));
    highp float min_rgb = min(color_r, min(color_g, color_b));
    highp float msk = clamp((max_rgb - min_rgb) / (max_rgb + min_rgb), 0.0, 1.0);
    return msk;
}

highp vec3 GamutCompression(highp vec3 rgb, highp float grey)
{
    highp vec3 beam = max(vec3(0.0), vec3(global.g_CRT_bg, (global.g_CRT_bb + global.g_CRT_br) / 2.0, (global.g_CRT_br + global.g_CRT_bg) / 2.0));
    highp vec3 sat = max(vec3(0.0), vec3(global.g_satg, (global.g_satb + global.g_satr) / 2.0, (global.g_satr + global.g_satg) / 2.0) + vec3(1.0));
    highp float temp = (max(0.0, abs(global.wp_temperature - 7000.0) - 1000.0) / 825.0) + 1.0;
    highp vec3 _914;
    if (global.wp_temperature < 7000.0)
    {
        _914 = vec3(1.0, temp, ((temp - 1.0) / 2.0) + 1.0);
    }
    else
    {
        _914 = vec3(((temp - 1.0) / 2.0) + 1.0, temp, 1.0);
    }
    highp vec3 WPD = _914;
    sat = ((sat * beam) * max(0.0, params.g_sat + 1.0)) * WPD;
    highp mat2x3 LimThres = mat2x3(vec3(0.100000001490116119384765625), vec3(0.125));
    if (params.g_space_out < 1.0)
    {
        highp mat2x3 _963;
        if (params.g_crtgamut == 3.0)
        {
            _963 = mat2x3(vec3(0.0, 0.044064998626708984375, 0.0), vec3(0.0, 0.095637999475002288818359375, 0.0));
        }
        else
        {
            highp mat2x3 _975;
            if (params.g_crtgamut == 2.0)
            {
                _975 = mat2x3(vec3(0.0069099999964237213134765625, 0.09213300049304962158203125, 0.0), vec3(0.0398360006511211395263671875, 0.12138999998569488525390625, 0.0));
            }
            else
            {
                highp mat2x3 _989;
                if (params.g_crtgamut == 1.0)
                {
                    _989 = mat2x3(vec3(0.01808300055563449859619140625, 0.0594890005886554718017578125, 0.01791100017726421356201171875), vec3(0.06656999886035919189453125, 0.10599599778652191162109375, 0.06627599895000457763671875));
                }
                else
                {
                    highp mat2x3 _1006;
                    if (params.g_crtgamut == (-1.0))
                    {
                        _1006 = mat2x3(vec3(0.014946999959647655487060546875, 0.098571002483367919921875, 0.01791100017726421356201171875), vec3(0.0608029998838901519775390625, 0.123792998492717742919921875, 0.06627599895000457763671875));
                    }
                    else
                    {
                        highp mat2x3 _1021;
                        if (params.g_crtgamut == (-2.0))
                        {
                            _1021 = mat2x3(vec3(0.0040730000473558902740478515625, 0.03030700050294399261474609375, 0.0126970000565052032470703125), vec3(0.02822200022637844085693359375, 0.08307500183582305908203125, 0.056028999388217926025390625));
                        }
                        else
                        {
                            highp mat2x3 _1038;
                            if (params.g_crtgamut == (-3.0))
                            {
                                _1038 = mat2x3(vec3(0.0184240005910396575927734375, 0.0534689985215663909912109375, 0.01684099994599819183349609375), vec3(0.067146003246307373046875, 0.1022939980030059814453125, 0.06439299881458282470703125));
                            }
                            else
                            {
                                _1038 = LimThres;
                            }
                            _1021 = _1038;
                        }
                        _1006 = _1021;
                    }
                    _989 = _1006;
                }
                _975 = _989;
            }
            _963 = _975;
        }
        LimThres = _963;
    }
    else
    {
        if (params.g_space_out == 1.0)
        {
            highp mat2x3 _1067;
            if (params.g_crtgamut == 3.0)
            {
                _1067 = mat2x3(vec3(0.0, 0.2342289984226226806640625, 0.007679999805986881256103515625), vec3(0.0, 0.15498299896717071533203125, 0.0424459986388683319091796875));
            }
            else
            {
                highp mat2x3 _1081;
                if (params.g_crtgamut == 2.0)
                {
                    _1081 = mat2x3(vec3(0.078525997698307037353515625, 0.108432002365589141845703125, 0.0061429999768733978271484375), vec3(0.1157310009002685546875, 0.12719400227069854736328125, 0.0370390005409717559814453125));
                }
                else
                {
                    highp mat2x3 _1097;
                    if (params.g_crtgamut == 1.0)
                    {
                        _1097 = mat2x3(vec3(0.02153100073337554931640625, 0.23718400299549102783203125, 0.013465999625623226165771484375), vec3(0.0720179975032806396484375, 0.155438005924224853515625, 0.0577309988439083099365234375));
                    }
                    else
                    {
                        highp mat2x3 _1113;
                        if (params.g_crtgamut == (-1.0))
                        {
                            _1113 = mat2x3(vec3(0.0516400001943111419677734375, 0.10333199799060821533203125, 0.01355000026524066925048828125), vec3(0.101092003285884857177734375, 0.1254740059375762939453125, 0.057911999523639678955078125));
                        }
                        else
                        {
                            highp mat2x3 _1129;
                            if (params.g_crtgamut == (-2.0))
                            {
                                _1129 = mat2x3(vec3(0.0327170006930828094482421875, 0.525361001491546630859375, 0.02392799966037273406982421875), vec3(0.085608996450901031494140625, 0.18449099361896514892578125, 0.075381003320217132568359375));
                            }
                            else
                            {
                                highp mat2x3 _1145;
                                if (params.g_crtgamut == (-3.0))
                                {
                                    _1145 = mat2x3(vec3(0.0, 0.377521991729736328125, 0.043076001107692718505859375), vec3(0.0, 0.17238999903202056884765625, 0.094873003661632537841796875));
                                }
                                else
                                {
                                    _1145 = LimThres;
                                }
                                _1129 = _1145;
                            }
                            _1113 = _1129;
                        }
                        _1097 = _1113;
                    }
                    _1081 = _1097;
                }
                _1067 = _1081;
            }
            LimThres = _1067;
        }
    }
    highp vec3 th = vec3(1.0) - (LimThres[1] * ((sat * 0.4000000059604644775390625) + vec3(0.300000011920928955078125)));
    highp vec3 dl = vec3(1.0) + (LimThres[0] * sat);
    highp vec3 s = (vec3(1.0) - th) / sqrt(max(vec3(1.00100004673004150390625), dl) - vec3(1.0));
    highp float ac = max(rgb.x, max(rgb.y, rgb.z));
    highp vec3 _1206;
    if (ac == 0.0)
    {
        _1206 = vec3(0.0);
    }
    else
    {
        _1206 = (vec3(ac) - rgb) / vec3(abs(ac));
    }
    highp vec3 d = _1206;
    highp vec3 sf = ((s * sqrt((d - th) + ((s * s) / vec3(4.0)))) - (s * sqrt((s * s) / vec3(4.0)))) + th;
    highp float _1250;
    if (d.x < th.x)
    {
        _1250 = d.x;
    }
    else
    {
        _1250 = sf.x;
    }
    highp vec3 cd;
    cd.x = _1250;
    highp float _1265;
    if (d.y < th.y)
    {
        _1265 = d.y;
    }
    else
    {
        _1265 = sf.y;
    }
    cd.y = _1265;
    highp float _1280;
    if (d.z < th.z)
    {
        _1280 = d.z;
    }
    else
    {
        _1280 = sf.z;
    }
    cd.z = _1280;
    return mix(rgb, vec3(ac) - (cd * abs(ac)), vec3(pow(grey, 1.0 / params.g_CRT_l)));
}

highp vec3 XYZtoYxy(highp vec3 XYZ)
{
    highp float XYZrgb = (XYZ.x + XYZ.y) + XYZ.z;
    highp float _177;
    if (XYZrgb <= 0.0)
    {
        _177 = 0.3804999887943267822265625;
    }
    else
    {
        _177 = XYZ.x / XYZrgb;
    }
    highp float Yxyg = _177;
    highp float _190;
    if (XYZrgb <= 0.0)
    {
        _190 = 0.3768999874591827392578125;
    }
    else
    {
        _190 = XYZ.y / XYZrgb;
    }
    highp float Yxyb = _190;
    return vec3(XYZ.y, Yxyg, Yxyb);
}

highp float moncurve_r(inout highp float color, highp float gamma, highp float offs)
{
    color = clamp(color, 0.0, 1.0);
    highp float yb = pow((offs * gamma) / ((gamma - 1.0) * (1.0 + offs)), gamma);
    highp float rs = pow((gamma - 1.0) / offs, gamma - 1.0) * pow((1.0 + offs) / gamma, gamma);
    highp float _616;
    if (color > yb)
    {
        _616 = ((1.0 + offs) * pow(color, 1.0 / gamma)) - offs;
    }
    else
    {
        _616 = color * rs;
    }
    color = _616;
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
    highp float _565;
    if (color > xb)
    {
        _565 = pow((color + offs) / (1.0 + offs), gamma);
    }
    else
    {
        _565 = color * fs;
    }
    color = _565;
    return color;
}

highp vec3 YxytoXYZ(highp vec3 Yxy)
{
    highp float Xs = Yxy.x * (Yxy.y / Yxy.z);
    highp float Xsz = (Yxy.x <= 0.0) ? 0.0 : 1.0;
    highp vec3 XYZ = vec3(Xsz) * vec3(Xs, Yxy.x, ((Xs / Yxy.y) - Xs) - Yxy.x);
    return XYZ;
}

highp vec3 XYZ_to_RGB(highp vec3 XYZ, highp mat3 primaries)
{
    highp mat3 param = primaries;
    return XYZ * inverse(RGB_to_XYZ_mat(param));
}

highp float rolled_gain(inout highp float color, highp float gain)
{
    highp float gx = abs(gain) + 0.001000000047497451305389404296875;
    highp float _744;
    if (gain > 0.0)
    {
        _744 = 0.5 / (gx / 2.0);
    }
    else
    {
        _744 = 0.5 / gx;
    }
    highp float anch = _744;
    highp float _757;
    if (gain > 0.0)
    {
        _757 = color * ((color - anch) / (1.0 - anch));
    }
    else
    {
        _757 = (color * ((1.0 - anch) / (color - anch))) * (1.0 - gain);
    }
    color = _757;
    return color;
}

highp vec3 rolled_gain_v3(inout highp vec3 color, highp float gain)
{
    highp float param = color.x;
    highp float param_1 = gain;
    highp float _789 = rolled_gain(param, param_1);
    color.x = _789;
    highp float param_2 = color.y;
    highp float param_3 = gain;
    highp float _796 = rolled_gain(param_2, param_3);
    color.y = _796;
    highp float param_4 = color.z;
    highp float param_5 = gain;
    highp float _803 = rolled_gain(param_4, param_5);
    color.z = _803;
    return color;
}

highp vec3 moncurve_r_f3(inout highp vec3 color, highp float gamma, highp float offs)
{
    highp float param = color.x;
    highp float param_1 = gamma;
    highp float param_2 = offs;
    highp float _643 = moncurve_r(param, param_1, param_2);
    color.x = _643;
    highp float param_3 = color.y;
    highp float param_4 = gamma;
    highp float param_5 = offs;
    highp float _652 = moncurve_r(param_3, param_4, param_5);
    color.y = _652;
    highp float param_6 = color.z;
    highp float param_7 = gamma;
    highp float param_8 = offs;
    highp float _661 = moncurve_r(param_6, param_7, param_8);
    color.z = _661;
    return color;
}

void main()
{
    highp float lum_exp = (params.g_lum_fix == 1.0) ? 1.066945552825927734375 : 1.0;
    highp vec3 src = texture(Source, vTexCoord).xyz * lum_exp;
    highp vec3 _1432;
    if (global.g_SMS_bl > 0.0)
    {
        _1432 = pow(src, vec3(1.0, 1.0, 0.862068951129913330078125));
    }
    else
    {
        _1432 = src;
    }
    src = _1432;
    highp vec3 _1446;
    if (global.g_MD_Pal > 0.0)
    {
        highp float param = src.x;
        highp float param_1 = 2.5784199237823486328125;
        highp float param_2 = 0.5206739902496337890625;
        highp float _1456 = contrast_sigmoid_inv(param, param_1, param_2);
        highp float param_3 = src.y;
        highp float param_4 = 2.5784199237823486328125;
        highp float param_5 = 0.5206739902496337890625;
        highp float _1462 = contrast_sigmoid_inv(param_3, param_4, param_5);
        highp float param_6 = src.z;
        highp float param_7 = 2.5784199237823486328125;
        highp float param_8 = 0.5206739902496337890625;
        highp float _1468 = contrast_sigmoid_inv(param_6, param_7, param_8);
        _1446 = vec3(_1456, _1462, _1468);
    }
    else
    {
        _1446 = src;
    }
    src = _1446;
    bool NTSC_U = params.g_crtgamut < 2.0;
    highp float param_9 = 0.435812294483184814453125;
    highp float _1481 = Quantize8(param_9);
    highp float param_10 = 0.61585772037506103515625;
    highp float _1483 = Quantize8(param_10);
    highp vec2 UVmax = vec2(_1481, _1483);
    bvec2 _1490 = bvec2(NTSC_U);
    highp vec2 Ymax = vec2(_1490.x ? vec2(16.0, 235.0).x : vec2(0.0, 235.0).x, _1490.y ? vec2(16.0, 235.0).y : vec2(0.0, 235.0).y);
    highp vec3 param_11 = src;
    highp float param_12 = float(NTSC_U);
    highp vec3 param_13 = r601_YUV(param_11, param_12);
    highp vec3 _1500 = Quantize8_f3(param_13);
    highp vec3 col = clamp(_1500, vec3(Ymax.x, -UVmax.x, -UVmax.y), vec3(Ymax.y, UVmax.x, UVmax.y)) / vec3(255.0);
    highp float hue_radians = (params.g_hue_degrees * 3.1415927410125732421875) / 180.0;
    bool _1532 = col.z == 0.0;
    bool _1538;
    if (_1532)
    {
        _1538 = col.y == 0.0;
    }
    else
    {
        _1538 = _1532;
    }
    highp float _1539;
    if (_1538)
    {
        _1539 = 0.0;
    }
    else
    {
        _1539 = atan(col.z, col.y);
    }
    highp float hue = hue_radians + _1539;
    highp float chroma = sqrt((col.z * col.z) + (col.y * col.y));
    col.y = (mod(((chroma * cos(hue)) + 1.0) + params.g_U_SHIFT, 2.0) - 1.0) * params.g_U_MUL;
    col.z = (mod(((chroma * sin(hue)) + 1.0) + params.g_V_SHIFT, 2.0) - 1.0) * params.g_V_MUL;
    highp vec3 _1598;
    if (params.g_signal_type > 0.0)
    {
        highp vec3 param_14 = col;
        highp float param_15 = float(NTSC_U);
        highp vec3 _1606 = YUV_r601(param_14, param_15);
        highp vec3 param_16 = _1606;
        highp vec3 _1608 = Quantize8_f3(param_16);
        _1598 = max(_1608 / vec3(255.0), vec3(0.0));
    }
    else
    {
        _1598 = src;
    }
    col = _1598;
    highp float red = ((col.x * (global.LUT_Size1 - 1.0)) + 0.4999000132083892822265625) / (global.LUT_Size1 * global.LUT_Size1);
    highp float green = ((col.y * (global.LUT_Size1 - 1.0)) + 0.4999000132083892822265625) / global.LUT_Size1;
    highp float blue1 = (floor(col.z * (global.LUT_Size1 - 1.0)) / global.LUT_Size1) + red;
    highp float blue2 = (ceil(col.z * (global.LUT_Size1 - 1.0)) / global.LUT_Size1) + red;
    highp float mixer = clamp(max((col.z - blue1) / (blue2 - blue1), 0.0), 0.0, 32.0);
    highp vec3 color1 = texture(SamplerLUT1, vec2(blue1, green)).xyz;
    highp vec3 color2 = texture(SamplerLUT1, vec2(blue2, green)).xyz;
    highp vec3 _1701;
    if (global.LUT1_toggle == 0.0)
    {
        _1701 = col;
    }
    else
    {
        highp vec3 param_17 = color1;
        highp vec3 param_18 = color2;
        highp float param_19 = mixer;
        _1701 = mixfix(param_17, param_18, param_19);
    }
    highp vec3 vcolor = _1701;
    highp vec3 param_20 = vcolor;
    highp float param_21 = (-(100000.0 * log((72981.0 - (500000.0 / (3.0 * max(2.2999999523162841796875, params.g_CRT_l)))) / 9058.0))) / 945461.0;
    highp float param_22 = params.g_CRT_b;
    highp float param_23 = params.g_CRT_c;
    highp vec3 _1741 = EOTF_1886a_f3(param_20, param_21, param_22, param_23);
    col = _1741;
    highp vec4 screen = vec4(max(col, vec3(0.0)), 1.0);
    highp mat4 color = mat4(vec4(params.wlr, params.rg, params.rb, 0.0), vec4(params.gr, params.wlg, params.gb, 0.0), vec4(params.br, params.bg, params.wlb, 0.0), vec4(params.blr / 20.0, params.blg / 20.0, params.blb / 20.0, 0.0));
    screen *= transpose(color);
    highp mat3 m_in;
    if (params.g_crtgamut == (-3.0))
    {
        m_in = mat3(vec3(0.62999999523162841796875, 0.310000002384185791015625, 0.1550000011920928955078125), vec3(0.3400000035762786865234375, 0.5950000286102294921875, 0.070000000298023223876953125), vec3(0.02999999932944774627685546875, 0.0949999988079071044921875, 0.77499997615814208984375));
    }
    else
    {
        if (params.g_crtgamut == (-2.0))
        {
            m_in = mat3(vec3(0.63999998569488525390625, 0.3409999907016754150390625, 0.1500000059604644775390625), vec3(0.3350000083446502685546875, 0.586000025272369384765625, 0.070000000298023223876953125), vec3(0.02500000037252902984619140625, 0.07299999892711639404296875, 0.7799999713897705078125));
        }
        else
        {
            if (params.g_crtgamut == (-1.0))
            {
                m_in = mat3(vec3(0.647000014781951904296875, 0.282000005245208740234375, 0.14720000326633453369140625), vec3(0.342999994754791259765625, 0.62000000476837158203125, 0.06419999897480010986328125), vec3(0.00999999977648258209228515625, 0.097999997437000274658203125, 0.788600027561187744140625));
            }
            else
            {
                if (params.g_crtgamut == 1.0)
                {
                    m_in = mat3(vec3(0.666100025177001953125, 0.3134000003337860107421875, 0.14720000326633453369140625), vec3(0.332899987697601318359375, 0.630999982357025146484375, 0.06419999897480010986328125), vec3(0.001000000047497451305389404296875, 0.0555999986827373504638671875, 0.788600027561187744140625));
                }
                else
                {
                    if (params.g_crtgamut == 2.0)
                    {
                        m_in = mat3(vec3(0.625, 0.2800000011920928955078125, 0.15199999511241912841796875), vec3(0.3499999940395355224609375, 0.605000019073486328125, 0.061999998986721038818359375), vec3(0.02500000037252902984619140625, 0.115000002086162567138671875, 0.7860000133514404296875));
                    }
                    else
                    {
                        if (params.g_crtgamut == 3.0)
                        {
                            m_in = mat3(vec3(0.63999998569488525390625, 0.2899999916553497314453125, 0.1500000059604644775390625), vec3(0.3300000131130218505859375, 0.60000002384185791015625, 0.0599999986588954925537109375), vec3(0.02999999932944774627685546875, 0.10999999940395355224609375, 0.790000021457672119140625));
                        }
                        else
                        {
                            m_in = mat3(vec3(0.63999998569488525390625, 0.300000011920928955078125, 0.1500000059604644775390625), vec3(0.3300000131130218505859375, 0.60000002384185791015625, 0.0599999986588954925537109375), vec3(0.02999999932944774627685546875, 0.100000001490116119384765625, 0.790000021457672119140625));
                        }
                    }
                }
            }
        }
    }
    highp mat3 _1909;
    if (global.LUT1_toggle == 0.0)
    {
        _1909 = m_in;
    }
    else
    {
        _1909 = mat3(vec3(0.63999998569488525390625, 0.300000011920928955078125, 0.1500000059604644775390625), vec3(0.3300000131130218505859375, 0.60000002384185791015625, 0.0599999986588954925537109375), vec3(0.02999999932944774627685546875, 0.100000001490116119384765625, 0.790000021457672119140625));
    }
    m_in = _1909;
    highp mat3 m_ou;
    if (params.g_space_out == 1.0)
    {
        m_ou = mat3(vec3(0.680000007152557373046875, 0.26499998569488525390625, 0.1500000059604644775390625), vec3(0.319999992847442626953125, 0.689999997615814208984375, 0.0599999986588954925537109375), vec3(0.0, 0.04500000178813934326171875, 0.790000021457672119140625));
    }
    else
    {
        if (params.g_space_out == 2.0)
        {
            m_ou = mat3(vec3(0.70791780948638916015625, 0.17023719847202301025390625, 0.1313706338405609130859375), vec3(0.29202711582183837890625, 0.7965185642242431640625, 0.0458759777247905731201171875), vec3(5.5099000746849924325942993164062e-05, 0.0332442633807659149169921875, 0.822753369808197021484375));
        }
        else
        {
            if (params.g_space_out == 3.0)
            {
                m_ou = mat3(vec3(0.63999998569488525390625, 0.20999999344348907470703125, 0.1500000059604644775390625), vec3(0.3300000131130218505859375, 0.709999978542327880859375, 0.0599999986588954925537109375), vec3(0.02999999932944774627685546875, 0.07999999821186065673828125, 0.790000021457672119140625));
            }
            else
            {
                m_ou = mat3(vec3(0.63999998569488525390625, 0.300000011920928955078125, 0.1500000059604644775390625), vec3(0.3300000131130218505859375, 0.60000002384185791015625, 0.0599999986588954925537109375), vec3(0.02999999932944774627685546875, 0.100000001490116119384765625, 0.790000021457672119140625));
            }
        }
    }
    bool _1983 = (params.g_signal_type == 0.0) && ((all(equal(m_in[0], m_ou[0])) && all(equal(m_in[1], m_ou[1]))) && all(equal(m_in[2], m_ou[2])));
    bool _1990;
    if (_1983)
    {
        _1990 = 6499.0 < global.wp_temperature;
    }
    else
    {
        _1990 = _1983;
    }
    bool _1997;
    if (_1990)
    {
        _1997 = global.wp_temperature < 6505.0;
    }
    else
    {
        _1997 = _1990;
    }
    highp vec3 _1998;
    if (_1997)
    {
        _1998 = screen.xyz;
    }
    else
    {
        highp vec3 param_24 = screen.xyz;
        highp float param_25 = global.wp_temperature;
        highp mat3 param_26 = m_in;
        highp mat3 param_27 = m_ou;
        _1998 = wp_adjust(param_24, param_25, param_26, param_27);
    }
    col = _1998;
    highp mat3 param_28 = m_in;
    highp vec3 coeff = RGB_to_XYZ_mat(param_28)[1];
    highp vec3 param_29 = screen.xyz;
    highp mat3 param_30 = m_in;
    highp vec3 src_h = RGB_to_XYZ(param_29, param_30) * mat3(vec3(0.40020000934600830078125, 0.707499980926513671875, -0.080700002610683441162109375), vec3(-0.22800000011920928955078125, 1.14999997615814208984375, 0.061200000345706939697265625), vec3(0.0, 0.0, 0.918399989604949951171875));
    highp float _2043;
    if (src_h.x >= 0.0)
    {
        _2043 = pow(src_h.x, 0.430000007152557373046875);
    }
    else
    {
        _2043 = -pow(-src_h.x, 0.430000007152557373046875);
    }
    src_h.x = _2043;
    highp float _2061;
    if (src_h.y >= 0.0)
    {
        _2061 = pow(src_h.y, 0.430000007152557373046875);
    }
    else
    {
        _2061 = -pow(-src_h.y, 0.430000007152557373046875);
    }
    src_h.y = _2061;
    highp float _2078;
    if (src_h.z >= 0.0)
    {
        _2078 = pow(src_h.z, 0.430000007152557373046875);
    }
    else
    {
        _2078 = -pow(-src_h.z, 0.430000007152557373046875);
    }
    src_h.z = _2078;
    src_h *= mat3(vec3(0.4000000059604644775390625, 0.4000000059604644775390625, 0.20000000298023223876953125), vec3(4.4549999237060546875, -4.8509998321533203125, 0.3959999978542327880859375), vec3(0.805599987506866455078125, 0.3571999967098236083984375, -1.16279995441436767578125));
    highp float hue_at = atan(src_h.z, src_h.y);
    chroma = sqrt((src_h.z * src_h.z) + (src_h.y * src_h.y));
    highp float hue_radians_r = 5.58505344390869140625;
    highp float hue_r = cos(hue_at + hue_radians_r);
    highp float hue_radians_g = 3.8397243022918701171875;
    highp float hue_g = cos(hue_at + hue_radians_g);
    highp float hue_radians_b = 1.74532926082611083984375;
    highp float hue_b = cos(hue_at + hue_radians_b);
    highp float msk = dot(clamp((vec3(hue_r, hue_g, hue_b) * chroma) * 2.0, vec3(0.0), vec3(1.0)), -vec3(global.g_satr, global.g_satg, global.g_satb));
    src_h = mix(col, vec3(dot(coeff, col)), vec3(msk));
    highp float _2176;
    if (params.g_vibr < 0.0)
    {
        highp float param_31 = src_h.x;
        highp float param_32 = src_h.y;
        highp float param_33 = src_h.z;
        _2176 = 1.0 - (abs(SatMask(param_31, param_32, param_33) - 1.0) * abs(params.g_vibr));
    }
    else
    {
        highp float param_34 = src_h.x;
        highp float param_35 = src_h.y;
        highp float param_36 = src_h.z;
        _2176 = 1.0 - (SatMask(param_34, param_35, param_36) * params.g_vibr);
    }
    highp float sat_msk = _2176;
    highp float sat = params.g_sat + 1.0;
    highp float msat = 1.0 - sat;
    highp float msatx = msat * coeff.x;
    highp float msaty = msat * coeff.y;
    highp float msatz = msat * coeff.z;
    highp mat3 adjust = mat3(vec3(msatx + sat, msatx, msatx), vec3(msaty, msaty + sat, msaty), vec3(msatz, msatz, msatz + sat));
    src_h = mix(src_h, adjust * src_h, vec3(clamp(sat_msk, 0.0, 1.0)));
    src_h *= vec3(global.g_CRT_br, global.g_CRT_bg, global.g_CRT_bb);
    highp mat3 param_37 = m_ou;
    coeff = RGB_to_XYZ_mat(param_37)[1];
    highp vec3 _2276;
    if (global.g_GCompress == 1.0)
    {
        highp vec3 param_38 = src_h;
        highp float param_39 = dot(coeff, src_h);
        _2276 = clamp(GamutCompression(param_38, param_39), vec3(0.0), vec3(1.0));
    }
    else
    {
        _2276 = clamp(src_h, vec3(0.0), vec3(1.0));
    }
    src_h = _2276;
    highp vec3 param_40 = src_h;
    highp mat3 param_41 = m_ou;
    highp vec3 param_42 = RGB_to_XYZ(param_40, param_41);
    highp vec3 Yxy = XYZtoYxy(param_42);
    highp float param_43 = Yxy.x;
    highp float param_44 = 2.400000095367431640625;
    highp float param_45 = 0.054999999701976776123046875;
    highp float _2311 = moncurve_r(param_43, param_44, param_45);
    highp float toGamma = clamp(_2311, 0.0, 1.0);
    highp float _2316;
    if (Yxy.x > 0.5)
    {
        highp float param_46 = toGamma;
        highp float param_47 = 2.2999999523162841796875;
        highp float param_48 = 0.5;
        highp float _2323 = contrast_sigmoid_inv(param_46, param_47, param_48);
        _2316 = _2323;
    }
    else
    {
        _2316 = toGamma;
    }
    toGamma = _2316;
    highp float _2332;
    if (params.g_cntrst > 0.0)
    {
        highp float param_49 = toGamma;
        highp float param_50 = params.g_cntrst;
        highp float param_51 = params.g_mid;
        highp float _2344 = contrast_sigmoid(param_49, param_50, param_51);
        _2332 = _2344;
    }
    else
    {
        highp float param_52 = toGamma;
        highp float param_53 = params.g_cntrst;
        highp float param_54 = params.g_mid;
        highp float _2354 = contrast_sigmoid_inv(param_52, param_53, param_54);
        _2332 = _2354;
    }
    highp float sigmoid = _2332;
    highp float param_55 = sigmoid;
    highp float param_56 = 2.400000095367431640625;
    highp float param_57 = 0.054999999701976776123046875;
    highp float _2361 = moncurve_f(param_55, param_56, param_57);
    highp vec3 contrast = vec3(_2361, Yxy.y, Yxy.z);
    highp vec3 param_58 = contrast;
    highp vec3 param_59 = YxytoXYZ(param_58);
    highp mat3 param_60 = m_ou;
    highp vec3 XYZsrgb = XYZ_to_RGB(param_59, param_60);
    bvec3 _2380 = bvec3(params.g_cntrst == 0.0);
    contrast = vec3(_2380.x ? src_h.x : XYZsrgb.x, _2380.y ? src_h.y : XYZsrgb.y, _2380.z ? src_h.z : XYZsrgb.z);
    highp vec3 param_61 = contrast;
    highp float param_62 = clamp(params.g_lum, -0.4900000095367431640625, 0.9900000095367431640625);
    highp vec3 _2390 = rolled_gain_v3(param_61, param_62);
    src_h = clamp(_2390, vec3(0.0), vec3(1.0));
    highp float _2397;
    if (params.g_space_out == 0.0)
    {
        highp float param_63 = abs(params.g_lift) / 255.0;
        highp float param_64 = 2.400000095367431640625;
        highp float param_65 = 0.054999999701976776123046875;
        highp float _2407 = moncurve_f(param_63, param_64, param_65);
        _2397 = _2407;
    }
    else
    {
        _2397 = pow(abs(params.g_lift) / 255.0, (params.g_space_out == 3.0) ? 2.198999881744384765625 : 2.400000095367431640625);
    }
    src_h += ((vec3(1.0) - contrast) * (_2397 * sign(params.g_lift)));
    highp vec2 vpos = vTexCoord * (global.OriginalSize.xy / global.SourceSize.xy);
    vpos *= (vec2(1.0) - vpos);
    highp float vig = (vpos.x * vpos.y) * params.g_vstr;
    vig = min(pow(vig, params.g_vpower), 1.0);
    highp float _2462;
    if (vig >= 0.5)
    {
        _2462 = smoothstep(0.0, 1.0, vig);
    }
    else
    {
        _2462 = vig;
    }
    vig = _2462;
    src_h *= ((global.g_vignette == 1.0) ? vig : 1.0);
    highp float DtD = (global.g_Dark_to_Dim > 0.0) ? 1.01926410198211669921875 : 1.0;
    highp vec3 _2487;
    if (params.g_space_out == 3.0)
    {
        _2487 = clamp(pow(src_h, vec3(0.4547069370746612548828125)), vec3(0.0), vec3(1.0));
    }
    else
    {
        highp vec3 _2501;
        if (params.g_space_out == 0.0)
        {
            highp vec3 param_66 = src_h;
            highp float param_67 = 2.400000095367431640625;
            highp float param_68 = 0.054999999701976776123046875;
            highp vec3 _2508 = moncurve_r_f3(param_66, param_67, param_68);
            _2501 = _2508;
        }
        else
        {
            _2501 = clamp(pow(src_h, vec3(1.0 / (2.400000095367431640625 * DtD))), vec3(0.0), vec3(1.0));
        }
        _2487 = _2501;
    }
    highp vec3 TRC = _2487;
    highp vec3 Flare = vec3(1.12001645565032958984375, 1.0, 0.3148389756679534912109375) * ((0.00999999977648258209228515625 * (global.g_CRT_rf / 5.0)) * ((0.049433000385761260986328125 * global.g_CRT_sl) - 0.18836699426174163818359375));
    highp vec3 _2541;
    if (global.g_CRT_sl > 0.0)
    {
        _2541 = min(TRC + Flare, vec3(1.0));
    }
    else
    {
        _2541 = TRC;
    }
    TRC = _2541;
    highp float red_2 = ((TRC.x * (global.LUT_Size2 - 1.0)) + 0.4999000132083892822265625) / (global.LUT_Size2 * global.LUT_Size2);
    highp float green_2 = ((TRC.y * (global.LUT_Size2 - 1.0)) + 0.4999000132083892822265625) / global.LUT_Size2;
    highp float blue1_2 = (floor(TRC.z * (global.LUT_Size2 - 1.0)) / global.LUT_Size2) + red_2;
    highp float blue2_2 = (ceil(TRC.z * (global.LUT_Size2 - 1.0)) / global.LUT_Size2) + red_2;
    highp float mixer_2 = clamp(max((TRC.z - blue1_2) / (blue2_2 - blue1_2), 0.0), 0.0, 32.0);
    highp vec3 color1_2 = texture(SamplerLUT2, vec2(blue1_2, green_2)).xyz;
    highp vec3 color2_2 = texture(SamplerLUT2, vec2(blue2_2, green_2)).xyz;
    highp vec3 param_69 = color1_2;
    highp vec3 param_70 = color2_2;
    highp float param_71 = mixer_2;
    highp vec3 LUT2_output = mixfix(param_69, param_70, param_71);
    bvec3 _2642 = bvec3(global.LUT2_toggle == 0.0);
    LUT2_output = vec3(_2642.x ? TRC.x : LUT2_output.x, _2642.y ? TRC.y : LUT2_output.y, _2642.z ? TRC.z : LUT2_output.z);
    FragColor = vec4(LUT2_output, 1.0);
}

