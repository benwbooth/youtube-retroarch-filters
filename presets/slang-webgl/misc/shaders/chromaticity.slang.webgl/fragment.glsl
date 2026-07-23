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
    highp float COLOR_MODE;
    highp float Dx;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp mat3 XYZ_TO_sRGB;

highp mat3 colorspace_rgb()
{
    return XYZ_TO_sRGB;
}

highp float sdr_linear(highp float x)
{
    highp float CRT_TR1;
    highp float CRT_TR2;
    highp float CRT_TR3;
    highp float GAMMAIN;
    if (params.COLOR_MODE == 0.0)
    {
        CRT_TR1 = 0.040449999272823333740234375;
        CRT_TR2 = 0.054999999701976776123046875;
        CRT_TR3 = 12.9200000762939453125;
        GAMMAIN = 2.400000095367431640625;
    }
    else
    {
        bool _356 = params.COLOR_MODE == 1.0;
        bool _363;
        if (!_356)
        {
            _363 = params.COLOR_MODE == 2.0;
        }
        else
        {
            _363 = _356;
        }
        if (_363)
        {
            CRT_TR1 = 0.0810000002384185791015625;
            CRT_TR2 = 0.098999999463558197021484375;
            CRT_TR3 = 4.5;
            GAMMAIN = 2.2000000476837158203125;
        }
        else
        {
            if (params.COLOR_MODE == 3.0)
            {
                CRT_TR1 = 0.017999999225139617919921875;
                CRT_TR2 = 0.098999999463558197021484375;
                CRT_TR3 = 4.5;
                GAMMAIN = 2.2000000476837158203125;
            }
            else
            {
                if (params.COLOR_MODE == 4.0)
                {
                    CRT_TR1 = 0.091300003230571746826171875;
                    CRT_TR2 = 0.111500002443790435791015625;
                    CRT_TR3 = 4.0;
                    GAMMAIN = 2.2000000476837158203125;
                }
                else
                {
                    bool _388 = params.COLOR_MODE == 5.0;
                    bool _395;
                    if (!_388)
                    {
                        _395 = params.COLOR_MODE == 6.0;
                    }
                    else
                    {
                        _395 = _388;
                    }
                    if (_395)
                    {
                        CRT_TR1 = 0.0810000002384185791015625;
                        CRT_TR2 = 0.098999999463558197021484375;
                        CRT_TR3 = 4.5;
                        GAMMAIN = 2.2000000476837158203125;
                    }
                }
            }
        }
    }
    highp float _400;
    if (x < CRT_TR1)
    {
        _400 = x / CRT_TR3;
    }
    else
    {
        _400 = pow((x + CRT_TR2) / (1.0 + CRT_TR2), GAMMAIN);
    }
    return _400;
}

highp vec3 sdr_linear(highp vec3 x)
{
    return vec3(sdr_linear(x.x), sdr_linear(x.y), sdr_linear(x.z));
}

highp vec3 luminance()
{
    bool _279 = params.COLOR_MODE == 0.0;
    bool _286;
    if (!_279)
    {
        _286 = params.COLOR_MODE == 1.0;
    }
    else
    {
        _286 = _279;
    }
    bool _293;
    if (!_286)
    {
        _293 = params.COLOR_MODE == 5.0;
    }
    else
    {
        _293 = _286;
    }
    bool _300;
    if (!_293)
    {
        _300 = params.COLOR_MODE == 6.0;
    }
    else
    {
        _300 = _293;
    }
    highp float CHROMA_A_WEIGHT;
    highp float CHROMA_B_WEIGHT;
    highp float CHROMA_C_WEIGHT;
    if (_300)
    {
        CHROMA_A_WEIGHT = 0.2989999949932098388671875;
        CHROMA_B_WEIGHT = 0.58700001239776611328125;
        CHROMA_C_WEIGHT = 0.114000000059604644775390625;
    }
    else
    {
        bool _312 = params.COLOR_MODE == 2.0;
        bool _319;
        if (!_312)
        {
            _319 = params.COLOR_MODE == 4.0;
        }
        else
        {
            _319 = _312;
        }
        if (_319)
        {
            CHROMA_A_WEIGHT = 0.2125999927520751953125;
            CHROMA_B_WEIGHT = 0.715200006961822509765625;
            CHROMA_C_WEIGHT = 0.072200000286102294921875;
        }
        else
        {
            if (params.COLOR_MODE == 3.0)
            {
                CHROMA_A_WEIGHT = 0.2626999914646148681640625;
                CHROMA_B_WEIGHT = 0.677999973297119140625;
                CHROMA_C_WEIGHT = 0.0593000017106533050537109375;
            }
        }
    }
    return vec3(CHROMA_A_WEIGHT, CHROMA_B_WEIGHT, CHROMA_C_WEIGHT);
}

highp vec3 xyY_to_XYZ(highp vec3 xyY)
{
    highp float x = xyY.x;
    highp float y = xyY.y;
    highp float Y = xyY.z;
    highp float z = (1.0 - x) - y;
    return vec3((Y * x) / y, Y, (Y * z) / y);
}

highp vec3 Yrgb_to_RGB(highp mat3 toRGB, highp vec3 W, highp vec3 Yrgb)
{
    bool _102 = params.COLOR_MODE == 0.0;
    bool _110;
    if (!_102)
    {
        _110 = params.COLOR_MODE == 2.0;
    }
    else
    {
        _110 = _102;
    }
    highp float CHROMA_A_X;
    highp float CHROMA_A_Y;
    highp float CHROMA_B_X;
    highp float CHROMA_B_Y;
    highp float CHROMA_C_X;
    highp float CHROMA_C_Y;
    if (_110)
    {
        CHROMA_A_X = 0.63999998569488525390625;
        CHROMA_A_Y = 0.3300000131130218505859375;
        CHROMA_B_X = 0.300000011920928955078125;
        CHROMA_B_Y = 0.60000002384185791015625;
        CHROMA_C_X = 0.1500000059604644775390625;
        CHROMA_C_Y = 0.0599999986588954925537109375;
    }
    else
    {
        bool _128 = params.COLOR_MODE == 1.0;
        bool _136;
        if (!_128)
        {
            _136 = params.COLOR_MODE == 4.0;
        }
        else
        {
            _136 = _128;
        }
        if (_136)
        {
            CHROMA_A_X = 0.62999999523162841796875;
            CHROMA_A_Y = 0.3400000035762786865234375;
            CHROMA_B_X = 0.310000002384185791015625;
            CHROMA_B_Y = 0.5950000286102294921875;
            CHROMA_C_X = 0.1550000011920928955078125;
            CHROMA_C_Y = 0.070000000298023223876953125;
        }
        else
        {
            if (params.COLOR_MODE == 3.0)
            {
                CHROMA_A_X = 0.708000004291534423828125;
                CHROMA_A_Y = 0.291999995708465576171875;
                CHROMA_B_X = 0.17000000178813934326171875;
                CHROMA_B_Y = 0.796999990940093994140625;
                CHROMA_C_X = 0.13099999725818634033203125;
                CHROMA_C_Y = 0.0460000000894069671630859375;
            }
            else
            {
                if (params.COLOR_MODE == 5.0)
                {
                    CHROMA_A_X = 0.670000016689300537109375;
                    CHROMA_A_Y = 0.3300000131130218505859375;
                    CHROMA_B_X = 0.20999999344348907470703125;
                    CHROMA_B_Y = 0.709999978542327880859375;
                    CHROMA_C_X = 0.14000000059604644775390625;
                    CHROMA_C_Y = 0.07999999821186065673828125;
                }
                else
                {
                    if (params.COLOR_MODE == 6.0)
                    {
                        CHROMA_A_X = 0.63999998569488525390625;
                        CHROMA_A_Y = 0.3300000131130218505859375;
                        CHROMA_B_X = 0.2899999916553497314453125;
                        CHROMA_B_Y = 0.60000002384185791015625;
                        CHROMA_C_X = 0.1500000059604644775390625;
                        CHROMA_C_Y = 0.0599999986588954925537109375;
                    }
                }
            }
        }
    }
    highp mat3 xyYrgb = mat3(vec3(CHROMA_A_X, CHROMA_A_Y, Yrgb.x), vec3(CHROMA_B_X, CHROMA_B_Y, Yrgb.y), vec3(CHROMA_C_X, CHROMA_C_Y, Yrgb.z));
    highp mat3 XYZrgb = mat3(vec3(xyY_to_XYZ(xyYrgb[0])), vec3(xyY_to_XYZ(xyYrgb[1])), vec3(xyY_to_XYZ(xyYrgb[2])));
    highp mat3 RGBrgb = mat3(vec3(toRGB * XYZrgb[0]), vec3(toRGB * XYZrgb[1]), vec3(toRGB * XYZrgb[2]));
    return vec3(dot(W, vec3(RGBrgb[0].x, RGBrgb[1].x, RGBrgb[2].x)), dot(W, vec3(RGBrgb[0].y, RGBrgb[1].y, RGBrgb[2].y)), dot(W, vec3(RGBrgb[0].z, RGBrgb[1].z, RGBrgb[2].z)));
}

highp float srgb_gamma(highp float x)
{
    highp float LCD_TR1;
    highp float LCD_TR2;
    highp float LCD_TR3;
    highp float GAMMAOUT;
    if (params.COLOR_MODE == 0.0)
    {
        LCD_TR1 = 0.0031300000846385955810546875;
        LCD_TR2 = 0.054999999701976776123046875;
        LCD_TR3 = 12.9200000762939453125;
        GAMMAOUT = 2.400000095367431640625;
    }
    else
    {
        bool _438 = params.COLOR_MODE == 1.0;
        bool _445;
        if (!_438)
        {
            _445 = params.COLOR_MODE == 2.0;
        }
        else
        {
            _445 = _438;
        }
        if (_445)
        {
            LCD_TR1 = 0.017999999225139617919921875;
            LCD_TR2 = 0.098999999463558197021484375;
            LCD_TR3 = 4.5;
            GAMMAOUT = 2.2000000476837158203125;
        }
        else
        {
            if (params.COLOR_MODE == 3.0)
            {
                LCD_TR1 = 0.017999999225139617919921875;
                LCD_TR2 = 0.098999999463558197021484375;
                LCD_TR3 = 4.5;
                GAMMAOUT = 2.2000000476837158203125;
            }
            else
            {
                if (params.COLOR_MODE == 4.0)
                {
                    LCD_TR1 = 0.02280000038444995880126953125;
                    LCD_TR2 = 0.111500002443790435791015625;
                    LCD_TR3 = 4.0;
                    GAMMAOUT = 2.2000000476837158203125;
                }
                else
                {
                    bool _464 = params.COLOR_MODE == 5.0;
                    bool _471;
                    if (!_464)
                    {
                        _471 = params.COLOR_MODE == 6.0;
                    }
                    else
                    {
                        _471 = _464;
                    }
                    if (_471)
                    {
                        LCD_TR1 = 0.017999999225139617919921875;
                        LCD_TR2 = 0.098999999463558197021484375;
                        LCD_TR3 = 4.5;
                        GAMMAOUT = 2.2000000476837158203125;
                    }
                }
            }
        }
    }
    highp float _476;
    if (x <= LCD_TR1)
    {
        _476 = LCD_TR3 * x;
    }
    else
    {
        _476 = ((1.0 + LCD_TR2) * pow(x, 1.0 / GAMMAOUT)) - LCD_TR2;
    }
    return _476;
}

highp vec3 srgb_gamma(highp vec3 x)
{
    return vec3(srgb_gamma(x.x), srgb_gamma(x.y), srgb_gamma(x.z));
}

highp vec3 TEMP()
{
    if (params.Dx == 0.0)
    {
        return vec3(0.9639999866485595703125, 1.0, 0.825200021266937255859375);
    }
    else
    {
        if (params.Dx == 1.0)
        {
            return vec3(0.956820011138916015625, 1.0, 0.921490013599395751953125);
        }
        else
        {
            if (params.Dx == 2.0)
            {
                return vec3(0.950469970703125, 1.0, 1.088799953460693359375);
            }
            else
            {
                if (params.Dx == 3.0)
                {
                    return vec3(0.94972002506256103515625, 1.0, 1.22637999057769775390625);
                }
                else
                {
                    return vec3(1.0);
                }
            }
        }
    }
}

void main()
{
    XYZ_TO_sRGB = mat3(vec3(3.2406253814697265625, -0.968930721282958984375, 0.055710099637508392333984375), vec3(-1.53720796108245849609375, 1.87585604190826416015625, -0.20402109622955322265625), vec3(-0.4986285865306854248046875, 0.0415174998342990875244140625, 1.056995868682861328125));
    highp mat3 toRGB = colorspace_rgb();
    highp vec3 Yrgb = texture(Source, vTexCoord).xyz;
    Yrgb = sdr_linear(Yrgb);
    highp vec3 W = luminance();
    highp mat3 param = toRGB;
    highp vec3 param_1 = W;
    highp vec3 param_2 = Yrgb;
    highp vec3 RGB = Yrgb_to_RGB(param, param_1, param_2);
    RGB = clamp(RGB, vec3(0.0), vec3(1.0));
    RGB = srgb_gamma(RGB) * TEMP();
    FragColor = vec4(RGB, 1.0);
}

