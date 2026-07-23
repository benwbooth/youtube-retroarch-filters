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
    highp float internal_res;
};

uniform Push params;

uniform highp sampler2D NtscPass;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float invsqrsigma;

highp float gaussian(highp float x)
{
    return exp(((-x) * x) * invsqrsigma);
}

void main()
{
    invsqrsigma = 1.0 / ((2.0 * params.SIGMA_HOR) * params.SIGMA_HOR);
    highp vec2 prescalex = vec2(textureSize(NtscPass, 0)) / params.OriginalSize.xy;
    highp vec4 SourceSize = params.OriginalSize * vec4(2.0 * prescalex.x, prescalex.y, 0.5 / prescalex.x, 1.0 / prescalex.y);
    highp float f = fract(SourceSize.x * vTexCoord.x);
    f = 0.5 - f;
    highp vec2 tex = (floor(SourceSize.xy * vTexCoord) * SourceSize.zw) + (SourceSize.zw * 0.5);
    highp vec3 color = vec3(0.0);
    highp float scolor = 0.0;
    highp vec2 dx = vec2(SourceSize.z, 0.0);
    highp float w = 0.0;
    highp float swsum = 0.0;
    highp float wsum = 0.0;
    highp float hsharpness = params.HSHARPNESS;
    highp vec3 cmax = vec3(0.0);
    highp vec3 cmin = vec3(1.0);
    highp float param = hsharpness;
    highp float sharp = gaussian(param) * params.S_SHARP;
    highp float maxsharp = 0.20000000298023223876953125;
    highp float FPR = hsharpness;
    highp float fpx = 0.0;
    highp float sp = 0.0;
    highp float sw = 0.0;
    highp float ts = 0.02500000037252902984619140625;
    highp vec3 luma = vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875);
    highp float _150 = ceil(2.0 * FPR);
    highp float CLAMPSIZE = round((2.0 * _150) / 3.0);
    highp float _159 = -_150;
    highp float LOOPSIZE = _150;
    highp float n = _159;
    do
    {
        highp vec3 pixel = texture(NtscPass, tex + (dx * n)).xyz;
        sp = max(max(pixel.x, pixel.y), pixel.z);
        highp float param_1 = n + f;
        w = gaussian(param_1) - sharp;
        fpx = abs((n + f) - (sign(n) * FPR)) / FPR;
        if (abs(n) <= CLAMPSIZE)
        {
            cmax = max(cmax, pixel);
            cmin = min(cmin, pixel);
        }
        if (w < 0.0)
        {
            w = clamp(w, mix(-maxsharp, 0.0, pow(clamp(fpx, 0.0, 1.0), params.HSHARP)), 0.0);
        }
        color += (pixel * w);
        wsum += w;
        sw = max(w, 0.0) * (dot(pixel, luma) + ts);
        scolor += (sw * sp);
        swsum += sw;
        n += 1.0;
    } while (n <= LOOPSIZE);
    color /= vec3(wsum);
    scolor /= swsum;
    color = clamp(mix(clamp(color, cmin, cmax), color, vec3(params.HARNG)), vec3(0.0), vec3(1.0));
    scolor = clamp(mix(max(max(color.x, color.y), color.z), scolor, params.spike), 0.0, 1.0);
    FragColor = vec4(color, scolor);
}

