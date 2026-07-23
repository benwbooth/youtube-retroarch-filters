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
    highp float SIGMA_VER;
    highp float VSHARPNESS;
    highp float internal_res;
    highp float auto_res;
    highp float MAXS;
};

uniform Push params;

uniform highp sampler2D LinearizePass;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float internal_res;
highp float invsqrsigma;

highp float gaussian(highp float x)
{
    return exp(((-x) * x) * invsqrsigma);
}

void main()
{
    highp float _28;
    if (params.OriginalSize.y < 375.0)
    {
        _28 = mix(params.internal_res, 1.85000002384185791015625 * params.internal_res, clamp((params.auto_res * round(params.OriginalSize.x / 300.0)) - 1.0, 0.0, 1.0));
    }
    else
    {
        _28 = params.internal_res;
    }
    internal_res = _28;
    invsqrsigma = 1.0 / ((((2.0 * params.SIGMA_HOR) * params.SIGMA_HOR) * internal_res) * internal_res);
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
    highp float hsharpness = params.HSHARPNESS * internal_res;
    highp vec3 cmax = vec3(0.0);
    highp vec3 cmin = vec3(1.0);
    highp float param = hsharpness;
    highp float sharp = gaussian(param) * params.S_SHARP;
    highp float maxsharp = params.MAXS;
    highp float FPR = hsharpness;
    highp float FPRi = 1.0 / hsharpness;
    highp float fpx = 0.0;
    highp float sp = 0.0;
    highp float sw = 0.0;
    highp float ts = 0.02500000037252902984619140625;
    highp vec3 luma = vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875);
    highp float _192 = ceil(2.0 * FPR);
    highp float _195 = -_192;
    highp float LOOPSIZE = _192;
    highp float n = _195;
    do
    {
        highp vec3 pixel = texture(LinearizePass, tex + (dx * n)).xyz;
        highp float param_1 = n + f;
        w = gaussian(param_1) - sharp;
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

