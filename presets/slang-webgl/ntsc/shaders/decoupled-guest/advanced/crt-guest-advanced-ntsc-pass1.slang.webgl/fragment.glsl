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
    highp float SIGMA_HOR;
    highp float HSHARPNESS;
    highp float S_SHARP;
    highp float HARNG;
    highp float HSHARP;
    highp float spike;
    highp float filter_res;
    highp float MAXS;
    highp float ntsc_pseudo;
    highp float auto_res;
};

uniform Push params;

uniform highp sampler2D LinearizePass;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float auto_rez;

highp float gaussian(highp float x, highp float xscale)
{
    return exp(((-x) * x) * xscale);
}

void main()
{
    highp float _28;
    if (params.ntsc_pseudo == 1.0)
    {
        _28 = mix(1.0, 1.85000002384185791015625, clamp((0.0 * round(params.OriginalSize.x / 300.0)) - 1.0, 0.0, 1.0));
    }
    else
    {
        bool _48 = params.ntsc_pseudo == 2.0;
        bool _58;
        if (_48)
        {
            _58 = (params.OriginalSize.x / params.OriginalSize.y) >= 2.0;
        }
        else
        {
            _58 = _48;
        }
        bool _73;
        if (!_58)
        {
            bool _65 = params.ntsc_pseudo == 3.0;
            bool _72;
            if (_65)
            {
                _72 = params.OriginalSize.x >= 480.0;
            }
            else
            {
                _72 = _65;
            }
            _73 = _72;
        }
        else
        {
            _73 = _58;
        }
        highp float _74;
        if (_73)
        {
            _74 = mix(1.0, 1.85000002384185791015625, clamp((1.0 * round(params.OriginalSize.x / 300.0)) - 1.0, 0.0, 1.0));
        }
        else
        {
            _74 = 1.0;
        }
        _28 = _74;
    }
    auto_rez = _28;
    highp vec2 prescalex = vec2(textureSize(LinearizePass, 0)) / params.OriginalSize.xy;
    highp vec4 SourceSize = params.OriginalSize * vec4(prescalex.x, prescalex.y, 1.0 / prescalex.x, 1.0 / prescalex.y);
    highp float f = fract(SourceSize.x * vTexCoord.x);
    f = 0.5 - f;
    highp vec2 tex = (floor(SourceSize.xy * vTexCoord) * SourceSize.zw) + (SourceSize.zw * 0.5);
    highp vec3 color = vec3(0.0);
    highp float scolor = 0.0;
    highp vec2 dx = vec2(SourceSize.z, 0.0);
    highp float w = 0.0;
    highp float swsum = 0.0;
    highp float wsum = 0.0;
    highp vec3 cmax = vec3(0.0);
    highp vec3 cmin = vec3(1.0);
    highp float xscale = max(prescalex.x * 0.4000000059604644775390625, 1.0) * auto_rez;
    highp float hsharpness = (params.HSHARPNESS * xscale) * params.filter_res;
    xscale = 1.0 / ((((((2.0 * params.SIGMA_HOR) * params.SIGMA_HOR) * xscale) * xscale) * params.filter_res) * params.filter_res);
    highp float param = hsharpness;
    highp float param_1 = xscale;
    highp float sharp = gaussian(param, param_1) * params.S_SHARP;
    highp float maxsharp = params.MAXS;
    highp float FPR = hsharpness;
    highp float FPRi = 1.0 / hsharpness;
    highp float fpx = 0.0;
    highp float sp = 0.0;
    highp float sw = 0.0;
    highp float ts = 0.02500000037252902984619140625;
    highp vec3 luma = vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875);
    highp float _241 = ceil(2.0 * FPR);
    highp float _244 = -_241;
    highp float LOOPSIZE = _241;
    highp float n = _244;
    do
    {
        highp vec3 pixel = texture(LinearizePass, tex + (dx * n)).xyz;
        highp float param_2 = n + f;
        highp float param_3 = xscale;
        w = gaussian(param_2, param_3) - sharp;
        fpx = (abs(n + f) - FPR) * FPRi;
        if (w < 0.0)
        {
            w = max(w, mix(-maxsharp, 0.0, pow(clamp(fpx, 0.0, 1.0), params.HSHARP)));
        }
        else
        {
            cmax = max(cmax, pixel);
            cmin = min(cmin, pixel);
            sw = w * (dot(pixel, luma) + ts);
            sp = max(max(pixel.x, pixel.y), pixel.z);
            scolor += (sw * sp);
            swsum += sw;
        }
        color += (pixel * w);
        wsum += w;
        n += 1.0;
    } while (n <= LOOPSIZE);
    color /= vec3(wsum);
    scolor /= swsum;
    color = clamp(mix(clamp(color, cmin, cmax), color, vec3(params.HARNG)), vec3(0.0), vec3(1.0));
    scolor = clamp(mix(max(max(color.x, color.y), color.z), scolor, params.spike), 0.0, 1.0);
    FragColor = vec4(color, scolor);
}

