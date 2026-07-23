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
    highp float gbf_SIZEH;
    highp float gbf_SIGMA_H;
    highp float gbf_HSHARP0;
    highp float gbf_HAR;
    highp float gbf_SHAR;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float invsqrsigma_h;

highp float gaussian_h(highp float x)
{
    return exp(((-x) * x) * invsqrsigma_h);
}

void main()
{
    invsqrsigma_h = 1.0 / ((2.0 * params.gbf_SIGMA_H) * params.gbf_SIGMA_H);
    highp vec2 f = fract(params.SourceSize.xy * vTexCoord);
    f = vec2(0.5) - f;
    highp vec2 tex = (floor(params.SourceSize.xy * vTexCoord) * params.SourceSize.zw) + (params.SourceSize.zw * 0.5);
    highp vec2 dx = vec2(params.SourceSize.z, 0.0);
    highp vec2 dy = vec2(0.0, params.SourceSize.w);
    highp vec3 colorx = vec3(0.0);
    highp vec3 colory = vec3(0.0);
    highp float wsumy = 0.0;
    highp float y = -params.gbf_SIZEH;
    highp vec3 xcmax = texture(Source, tex).xyz;
    highp vec3 xcmin = xcmax;
    highp vec3 ycmax = xcmax;
    highp vec3 ycmin = xcmax;
    highp float _117;
    if (params.gbf_HSHARP0 > 0.85000002384185791015625)
    {
        highp float param = params.gbf_HSHARP0;
        _117 = gaussian_h(param);
    }
    else
    {
        _117 = 0.0;
    }
    highp float sharp = _117;
    highp float FPR = params.gbf_HSHARP0;
    highp float wnorm = 1.0;
    highp float fpx = 0.0;
    do
    {
        highp float wsumx = 0.0;
        colorx = vec3(0.0);
        highp float _139 = -params.gbf_SIZEH;
        highp float x = _139;
        do
        {
            highp vec3 pixel = texture(Source, (tex + (dx * x)) + (dy * y)).xyz;
            highp float param_1 = x + f.x;
            highp float wx = (gaussian_h(param_1) - sharp) * wnorm;
            if (params.gbf_HSHARP0 > 0.85000002384185791015625)
            {
                if (abs(x + f.x) > FPR)
                {
                    if (x < 0.0)
                    {
                        fpx = (-((x + f.x) + FPR)) / FPR;
                    }
                    else
                    {
                        fpx = ((x + f.x) - FPR) / FPR;
                    }
                    fpx = min(fpx, 1.0);
                }
                if (abs(x) <= (2.0 * FPR))
                {
                    xcmax = max(xcmax, pixel);
                    xcmin = min(xcmin, pixel);
                }
                if (wx < 0.0)
                {
                    wx = clamp(wx, mix(-0.180000007152557373046875, 0.0, pow(fpx, params.gbf_SHAR)), 0.0);
                }
            }
            colorx += (pixel * wx);
            wsumx += wx;
            x += 1.0;
        } while (x <= params.gbf_SIZEH);
        colorx /= vec3(wsumx);
        if (params.gbf_HSHARP0 > 0.85000002384185791015625)
        {
            colorx = mix(clamp(colorx, vec3(0.0), vec3(1.0)), clamp(colorx, xcmin, xcmax), vec3(params.gbf_HAR));
        }
        highp float param_2 = y + f.y;
        highp float wy = (gaussian_h(param_2) - sharp) * wnorm;
        if (params.gbf_HSHARP0 > 0.85000002384185791015625)
        {
            if (abs(y + f.y) > FPR)
            {
                if (y < 0.0)
                {
                    fpx = (-((y + f.y) + FPR)) / FPR;
                }
                else
                {
                    fpx = ((y + f.y) - FPR) / FPR;
                }
                fpx = min(fpx, 1.0);
            }
            if (abs(y) <= (2.0 * FPR))
            {
                ycmax = max(ycmax, colorx);
                ycmin = min(ycmin, colorx);
            }
            if (wy < 0.0)
            {
                wy = clamp(wy, mix(-0.180000007152557373046875, 0.0, pow(fpx, params.gbf_SHAR)), 0.0);
            }
        }
        colory += (colorx * wy);
        wsumy += wy;
        y += 1.0;
    } while (y <= params.gbf_SIZEH);
    colory /= vec3(wsumy);
    if (params.gbf_HSHARP0 > 0.85000002384185791015625)
    {
        colory = mix(clamp(colory, vec3(0.0), vec3(1.0)), clamp(colory, ycmin, ycmax), vec3(params.gbf_HAR));
    }
    FragColor = vec4(colory, 1.0);
}

