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
    highp float Gamma;
    highp float Brightness;
    highp float Contrast;
    highp float Saturation;
    highp float HueShift;
    highp float HueRotation;
    highp float Ywidth;
    highp float Uwidth;
    highp float Vwidth;
    highp float TV_Pixels;
    highp float SizeX;
    highp float SizeY;
    highp float dark_scanline;
    highp float Phase_Y;
    highp float Phase_One;
    highp float Phase_Two;
    highp float USE_RAW_param;
    highp float USE_LUT_param;
};

uniform Push params;

uniform highp sampler2D nes_lut;
uniform highp sampler2D Source;

in highp float DeltaV;
in highp float Voltage_0;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
in highp float Voltage_1;
bool USE_RAW;
bool USE_LUT;
highp float RGB_y;
highp float RGB_u;
highp float RGB_v;
highp mat3 YUV_to_RGB;

bool InColorPhase(int color, highp float phase)
{
    return mod((float(color) * 2.0) + phase, 24.0) < 12.0;
}

highp float NTSCsignal(highp vec3 pixel, highp float phase)
{
    highp float NTSC_out = texture(nes_lut, vec2(dot(pixel, vec3(0.234375, 0.75, 0.013671875)) + 0.0009765625, fract(phase / 24.0))).x;
    if (USE_LUT)
    {
        return NTSC_out;
    }
    int color = int(pixel.x * 15.0);
    int level = int(pixel.y * 3.0);
    int emphasis = int((pixel.z * 7.0) + 0.100000001490116119384765625);
    if (color > 13)
    {
        level = 1;
    }
    highp float low = 0.3499999940395355224609375;
    highp float high = 1.09399998188018798828125;
    if (level == 1)
    {
        low = 0.51800000667572021484375;
        high = 1.506000041961669921875;
    }
    if (level == 2)
    {
        low = 0.96200001239776611328125;
        high = 1.96200001239776611328125;
    }
    if (level == 3)
    {
        low = 1.5499999523162841796875;
        high = 1.96200001239776611328125;
    }
    if (color == 0)
    {
        low = high;
    }
    if (color > 12)
    {
        high = low;
    }
    highp vec2 e = mod(vec2(float(emphasis)), vec2(2.0, 4.0));
    int param = color;
    highp float param_1 = phase;
    highp float signal = InColorPhase(param, param_1) ? high : low;
    bool _216 = e.x != 0.0;
    bool _223;
    if (_216)
    {
        int param_2 = 0;
        highp float param_3 = phase;
        _223 = InColorPhase(param_2, param_3);
    }
    else
    {
        _223 = _216;
    }
    bool _241;
    if (!_223)
    {
        bool _232 = (e.y - e.x) != 0.0;
        bool _240;
        if (_232)
        {
            int param_4 = 4;
            highp float param_5 = phase;
            _240 = InColorPhase(param_4, param_5);
        }
        else
        {
            _240 = _232;
        }
        _241 = _240;
    }
    else
    {
        _241 = _223;
    }
    bool _259;
    if (!_241)
    {
        bool _250 = (float(emphasis) - e.y) != 0.0;
        bool _258;
        if (_250)
        {
            int param_6 = 8;
            highp float param_7 = phase;
            _258 = InColorPhase(param_6, param_7);
        }
        else
        {
            _258 = _250;
        }
        _259 = _258;
    }
    else
    {
        _259 = _241;
    }
    if (_259)
    {
        NTSC_out = signal * 0.745999991893768310546875;
    }
    else
    {
        NTSC_out = signal;
    }
    return NTSC_out;
}

highp float sinn(highp float x)
{
    return sin(x * 0.261799395084381103515625);
}

highp float coss(highp float x)
{
    return cos(x * 0.261799395084381103515625);
}

highp vec3 monitor(highp sampler2D tex, highp vec2 p)
{
    highp vec2 size = vec2(params.SizeX, params.SizeY);
    highp vec2 uv = vec2(p.x + ((p.x * (params.Ywidth / 8.0)) / size.x), (floor(p.y * params.SourceSize.y) + 0.5) / params.SourceSize.y);
    highp vec2 sh = ((params.SourceSize.xy / params.SourceSize.xy) / size) * vec2(1.39999997615814208984375, -1.0);
    highp vec2 pc = (((uv * params.SourceSize.xy) / params.SourceSize.xy) * size) * vec2(10.0, 1.0);
    highp float alpha = dot(floor(vec2(pc.x, pc.y)), vec2(2.0, params.Phase_Y * 2.0));
    alpha += (params.Phase_One * 2.0);
    highp float ustep = ((params.SourceSize.x / params.SourceSize.x) / size.x) / 10.0;
    highp float border = params.SourceSize.x / params.SourceSize.x;
    highp float ss = 2.0;
    if (mod(((uv.y * params.SourceSize.y) / params.SourceSize.y) * size.y, 2.0) > 1.0)
    {
        alpha = (-alpha) + 12012.0;
        ss = -2.0;
    }
    highp float ysum = 0.0;
    highp float usum = 0.0;
    highp float vsum = 0.0;
    highp float sig = 0.0;
    highp float sig1 = 0.0;
    for (int i = 0; float(i) < 24.0; i++)
    {
        highp vec4 res = texture(tex, uv);
        if (USE_RAW)
        {
            highp vec3 param = res.xyz;
            highp float param_1 = ((params.HueShift * 2.0) + alpha) - ((res.y * ss) * params.HueRotation);
            sig = NTSCsignal(param, param_1) - Voltage_0;
            bool _448 = uv.x <= 0.0;
            bool _456;
            if (!_448)
            {
                _456 = uv.x >= border;
            }
            else
            {
                _456 = _448;
            }
            if (_456)
            {
                sig = 0.0;
            }
            highp vec4 res1 = texture(tex, uv + sh);
            highp vec3 param_2 = res1.xyz;
            highp float param_3 = (((params.HueShift * 2.0) + 12012.0) - alpha) + ((res.y * ss) * params.HueRotation);
            sig1 = NTSCsignal(param_2, param_3) - Voltage_0;
            bool _491 = (uv.x + sh.x) <= 0.0;
            bool _502;
            if (!_491)
            {
                _502 = (uv.x + sh.x) >= border;
            }
            else
            {
                _502 = _491;
            }
            if (_502)
            {
                sig1 = 0.0;
            }
        }
        else
        {
            highp vec3 yuv = res.xyz * mat3(vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(-0.14710800349712371826171875, -0.288803994655609130859375, 0.43591201305389404296875), vec3(0.614777028560638427734375, -0.51479899883270263671875, -0.0999779999256134033203125));
            highp float a1 = (alpha + ((params.HueShift + 2.5) * 2.0)) - ((yuv.x * ss) * params.HueRotation);
            highp float param_4 = a1;
            highp float param_5 = a1;
            sig = yuv.x + dot(yuv.yz, sign(vec2(sinn(param_4), coss(param_5))));
            highp vec4 res1_1 = texture(tex, uv + sh);
            highp vec3 yuv1 = res1_1.xyz * mat3(vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(-0.14710800349712371826171875, -0.288803994655609130859375, 0.43591201305389404296875), vec3(0.614777028560638427734375, -0.51479899883270263671875, -0.0999779999256134033203125));
            highp float a2 = ((((params.HueShift + 2.5) * 2.0) + 12012.0) - alpha) + ((yuv.x * ss) * params.HueRotation);
            highp float param_6 = a2;
            highp float param_7 = a2;
            sig1 = yuv1.x + dot(yuv1.yz, sign(vec2(sinn(param_6), coss(param_7))));
        }
        if (float(i) < params.Ywidth)
        {
            ysum += sig;
        }
        if (float(i) < params.Uwidth)
        {
            highp float param_8 = alpha;
            usum += ((sig + sig1) * sinn(param_8));
        }
        if (float(i) < params.Vwidth)
        {
            highp float param_9 = alpha;
            vsum += ((sig - sig1) * coss(param_9));
        }
        alpha -= ss;
        uv.x -= ustep;
    }
    ysum *= (params.Contrast / params.Ywidth);
    usum *= ((params.Contrast * params.Saturation) / params.Uwidth);
    vsum *= ((params.Contrast * params.Saturation) / params.Vwidth);
    highp vec3 rgb = YUV_to_RGB * vec3(ysum + (params.Brightness * 1.0), usum, vsum);
    highp vec3 rgb1 = clamp(rgb, vec3(0.0), vec3(1.0));
    rgb = pow(rgb1, vec3(params.Gamma, params.Gamma, params.Gamma));
    highp vec3 xyz1 = rgb * mat3(vec3(0.4306190013885498046875, 0.34154188632965087890625, 0.17830909788608551025390625), vec3(0.22203789651393890380859375, 0.706638395786285400390625, 0.0713236033916473388671875), vec3(0.020185299217700958251953125, 0.129550397396087646484375, 0.93909442424774169921875));
    highp vec3 srgb = clamp(xyz1 * mat3(vec3(3.240600109100341796875, -1.53719997406005859375, -0.498600006103515625), vec3(-0.968900024890899658203125, 1.87580001354217529296875, 0.0414999984204769134521484375), vec3(0.0557000003755092620849609375, -0.203999996185302734375, 1.05700004100799560546875)), vec3(0.0), vec3(1.0));
    highp vec3 a1_1 = srgb * 12.9200000762939453125;
    highp vec3 a2_1 = (pow(srgb, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
    highp float _755;
    if (srgb.x < 0.003130800090730190277099609375)
    {
        _755 = a1_1.x;
    }
    else
    {
        _755 = a2_1.x;
    }
    highp vec3 ssrgb;
    ssrgb.x = _755;
    highp float _768;
    if (srgb.y < 0.003130800090730190277099609375)
    {
        _768 = a1_1.y;
    }
    else
    {
        _768 = a2_1.y;
    }
    ssrgb.y = _768;
    highp float _781;
    if (srgb.z < 0.003130800090730190277099609375)
    {
        _781 = a1_1.z;
    }
    else
    {
        _781 = a2_1.z;
    }
    ssrgb.z = _781;
    return ssrgb;
}

void main()
{
    USE_RAW = params.USE_RAW_param != 0.0;
    USE_LUT = params.USE_LUT_param != 0.0;
    RGB_y = 1.0 / DeltaV;
    RGB_u = 2.032520294189453125 / DeltaV;
    RGB_v = 1.14025080204010009765625 / DeltaV;
    YUV_to_RGB = mat3(vec3(vec3(1.0) * RGB_y), vec3(vec3(0.0, -0.19420783221721649169921875, 1.0) * RGB_u), vec3(vec3(1.0, -0.509369671344757080078125, 0.0) * RGB_v));
    highp vec2 param = vTexCoord;
    FragColor = vec4(monitor(Source, param), 1.0);
}

