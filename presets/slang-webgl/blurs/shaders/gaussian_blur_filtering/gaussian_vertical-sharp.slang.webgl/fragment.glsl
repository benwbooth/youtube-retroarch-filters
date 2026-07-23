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
    highp float gbf_SIZEV;
    highp float gbf_SIGMA_V;
    highp float gbf_VSHARP0;
    highp float gbf_VAR;
    highp float gbf_VSHAR;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float invsqrsigma;

highp float gaussian(highp float x)
{
    return exp(((-x) * x) * invsqrsigma);
}

void main()
{
    invsqrsigma = 1.0 / ((2.0 * params.gbf_SIGMA_V) * params.gbf_SIGMA_V);
    highp float f = fract(params.SourceSize.y * vTexCoord.y);
    f = 0.5 - f;
    highp vec2 tex = (floor(params.SourceSize.xy * vTexCoord) * params.SourceSize.zw) + (params.SourceSize.zw * 0.5);
    highp vec3 color = vec3(0.0);
    highp vec2 dy = vec2(0.0, params.SourceSize.w);
    highp float wsum = 0.0;
    highp float n = -params.gbf_SIZEV;
    highp vec3 cmax = texture(Source, tex).xyz;
    highp vec3 cmin = cmax;
    highp float _108;
    if (params.gbf_VSHARP0 > 0.85000002384185791015625)
    {
        highp float param = params.gbf_VSHARP0;
        _108 = gaussian(param);
    }
    else
    {
        _108 = 0.0;
    }
    highp float sharp = _108;
    highp float FPR = params.gbf_VSHARP0;
    highp float wnorm = 1.0 / (1.0 - sharp);
    highp float fpx = 0.0;
    highp vec3 pixel;
    do
    {
        highp float param_1 = n + f;
        highp float w = (gaussian(param_1) - sharp) * wnorm;
        if (params.gbf_VSHARP0 > 0.85000002384185791015625)
        {
            if (abs(n + f) > FPR)
            {
                if (n < 0.0)
                {
                    fpx = (-((n + f) + FPR)) / FPR;
                }
                else
                {
                    fpx = ((n + f) - FPR) / FPR;
                }
                fpx = min(fpx, 1.0);
            }
            if (abs(n) <= (2.0 * FPR))
            {
                cmax = max(cmax, pixel);
                cmin = min(cmin, pixel);
            }
            if (w < 0.0)
            {
                w = clamp(w, mix(-0.180000007152557373046875, 0.0, pow(fpx, params.gbf_VSHAR)), 0.0);
            }
        }
        pixel = texture(Source, tex + (dy * n)).xyz;
        color += (pixel * w);
        wsum += w;
        n += 1.0;
    } while (n <= params.gbf_SIZEV);
    color /= vec3(wsum);
    if (params.gbf_VSHARP0 > 0.85000002384185791015625)
    {
        color = mix(clamp(color, vec3(0.0), vec3(1.0)), clamp(color, cmin, cmax), vec3(params.gbf_VAR));
    }
    FragColor = vec4(color, 1.0);
}

