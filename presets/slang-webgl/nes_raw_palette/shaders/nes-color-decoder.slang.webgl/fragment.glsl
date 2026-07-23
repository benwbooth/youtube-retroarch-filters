#version 300 es
precision highp float;
precision highp int;

const float _225[8] = float[](0.3499999940395355224609375, 0.51800000667572021484375, 0.96200001239776611328125, 1.5499999523162841796875, 1.09399998188018798828125, 1.506000041961669921875, 1.96200001239776611328125, 1.96200001239776611328125);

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
    highp float nes_saturation;
    highp float nes_hue;
    highp float nes_contrast;
    highp float nes_brightness;
    highp float nes_gamma;
    highp float nes_sony_matrix;
    highp float nes_clip_method;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

bool wave(int p, int color)
{
    return (((color + p) + 8) % 12) < 6;
}

highp float gammafix(highp float f)
{
    highp float _52;
    if (f < 0.0)
    {
        _52 = 0.0;
    }
    else
    {
        _52 = pow(f, 2.2000000476837158203125 / params.nes_gamma);
    }
    return _52;
}

highp vec3 huePreserveClipDarken(inout highp float r, inout highp float g, inout highp float b)
{
    highp float ratio = 1.0;
    if (((r > 1.0) || (g > 1.0)) || (b > 1.0))
    {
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
    r *= ratio;
    g *= ratio;
    b *= ratio;
    r = clamp(r, 0.0, 1.0);
    g = clamp(g, 0.0, 1.0);
    b = clamp(b, 0.0, 1.0);
    return vec3(r, g, b);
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

highp vec3 MakeRGBColor(int emphasis, inout int level, int color)
{
    highp float y = 0.0;
    highp float i = 0.0;
    highp float q = 0.0;
    highp float r = 0.0;
    highp float g = 0.0;
    highp float b = 0.0;
    level = (color < 14) ? level : 1;
    highp float black = 0.51800000667572021484375;
    highp float white = 1.96200001239776611328125;
    highp float attenuation = 0.745999991893768310546875;
    highp float low = _225[level + (4 * int(color == 0))];
    highp float high = _225[level + (4 * int(color < 13))];
    for (int p = 0; p < 12; p++)
    {
        int param = p;
        int param_1 = color;
        highp float spot = wave(param, param_1) ? high : low;
        bool _268 = (emphasis & 1) != int(0u);
        bool _275;
        if (_268)
        {
            int param_2 = p;
            int param_3 = 12;
            _275 = wave(param_2, param_3);
        }
        else
        {
            _275 = _268;
        }
        bool _290;
        if (!_275)
        {
            bool _282 = (emphasis & 2) != int(0u);
            bool _289;
            if (_282)
            {
                int param_4 = p;
                int param_5 = 4;
                _289 = wave(param_4, param_5);
            }
            else
            {
                _289 = _282;
            }
            _290 = _289;
        }
        else
        {
            _290 = _275;
        }
        bool _304;
        if (!_290)
        {
            bool _296 = (emphasis & 4) != int(0u);
            bool _303;
            if (_296)
            {
                int param_6 = p;
                int param_7 = 8;
                _303 = wave(param_6, param_7);
            }
            else
            {
                _303 = _296;
            }
            _304 = _303;
        }
        else
        {
            _304 = _290;
        }
        if (_304)
        {
            spot *= attenuation;
        }
        highp float v = (spot - black) / (white - black);
        v = ((v - 0.5) * params.nes_contrast) + 0.5;
        v *= (params.nes_brightness / 12.0);
        highp float hue_tweak = (params.nes_hue * 12.0) / 360.0;
        y += v;
        i += (v * cos(0.52359879016876220703125 * (float(p) + hue_tweak)));
        q += (v * sin(0.52359879016876220703125 * (float(p) + hue_tweak)));
    }
    i *= params.nes_saturation;
    q *= params.nes_saturation;
    highp float yiq2rgb[6];
    if (params.nes_sony_matrix > 0.5)
    {
        yiq2rgb[0] = 1.62999999523162841796875;
        yiq2rgb[1] = 0.3170000016689300537109375;
        yiq2rgb[2] = -0.3779999911785125732421875;
        yiq2rgb[3] = -0.4659999907016754150390625;
        yiq2rgb[4] = -1.0889999866485595703125;
        yiq2rgb[5] = 1.6770000457763671875;
    }
    else
    {
        yiq2rgb[0] = 0.9468820095062255859375;
        yiq2rgb[1] = 0.62355697154998779296875;
        yiq2rgb[2] = -0.2747879922389984130859375;
        yiq2rgb[3] = -0.635690987110137939453125;
        yiq2rgb[4] = -1.10854494571685791015625;
        yiq2rgb[5] = 1.7090070247650146484375;
    }
    highp float param_8 = (y + (yiq2rgb[0] * i)) + (yiq2rgb[1] * q);
    r = gammafix(param_8);
    highp float param_9 = (y + (yiq2rgb[2] * i)) + (yiq2rgb[3] * q);
    g = gammafix(param_9);
    highp float param_10 = (y + (yiq2rgb[4] * i)) + (yiq2rgb[5] * q);
    b = gammafix(param_10);
    highp vec3 corrected_rgb;
    if (params.nes_clip_method < 0.5)
    {
        r = clamp(r, 0.0, 1.0);
        g = clamp(g, 0.0, 1.0);
        b = clamp(b, 0.0, 1.0);
        corrected_rgb = vec3(r, g, b);
    }
    else
    {
        if (params.nes_clip_method == 1.0)
        {
            highp float param_11 = r;
            highp float param_12 = g;
            highp float param_13 = b;
            highp vec3 _475 = huePreserveClipDarken(param_11, param_12, param_13);
            corrected_rgb = _475;
        }
        else
        {
            if (params.nes_clip_method == 2.0)
            {
                highp float param_14 = r;
                highp float param_15 = g;
                highp float param_16 = b;
                highp vec3 _489 = huePreserveClipDesaturate(param_14, param_15, param_16);
                corrected_rgb = _489;
            }
        }
    }
    return corrected_rgb;
}

void main()
{
    highp vec4 c = texture(Source, vTexCoord);
    int color = int(floor((c.x * 15.0) + 0.5));
    int level = int(floor((c.y * 3.0) + 0.5));
    int emphasis = int(floor((c.z * 7.0) + 0.5));
    int param = emphasis;
    int param_1 = level;
    int param_2 = color;
    highp vec3 _539 = MakeRGBColor(param, param_1, param_2);
    highp vec3 out_color = _539;
    FragColor = vec4(out_color, 1.0);
}

