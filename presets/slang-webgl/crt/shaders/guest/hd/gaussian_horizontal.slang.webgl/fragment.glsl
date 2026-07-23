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
    highp vec4 LinearizePassSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float SIZEH;
    highp float SIGMA_H;
    highp float FINE_GLOW;
    highp float m_glow;
    highp float m_glow_cutoff;
    highp float m_glow_low;
    highp float m_glow_high;
    highp float m_glow_dist;
    highp float m_glow_mask;
    highp float auto_res;
};

uniform Push params;

uniform highp sampler2D LinearizePass;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float auto_rez;
highp float FINE_GLOW;
highp float invsqrsigma;

highp vec3 plant(highp vec3 tar, highp float r)
{
    highp float t = max(max(tar.x, tar.y), tar.z) + 9.9999997473787516355514526367188e-06;
    return (tar * r) / vec3(t);
}

highp float gaussian(highp float x)
{
    return exp(((-x) * x) * invsqrsigma);
}

void main()
{
    highp float _35;
    if (params.OriginalSize.y < 375.0)
    {
        _35 = mix(1.0, 2.0, clamp((params.auto_res * round(params.OriginalSize.x / 300.0)) - 1.0, 0.0, 1.0));
    }
    else
    {
        _35 = 1.0;
    }
    auto_rez = _35;
    highp float _62;
    if (params.FINE_GLOW > 0.5)
    {
        _62 = params.FINE_GLOW;
    }
    else
    {
        _62 = mix(0.75, 0.5, -params.FINE_GLOW);
    }
    FINE_GLOW = _62;
    invsqrsigma = 1.0 / ((((2.0 * params.SIGMA_H) * params.SIGMA_H) * auto_rez) * auto_rez);
    highp vec4 SourceSize1 = params.OriginalSize * vec4(FINE_GLOW, FINE_GLOW, 1.0 / FINE_GLOW, 1.0 / FINE_GLOW);
    highp float f = fract(SourceSize1.x * vTexCoord.x);
    f = 0.5 - f;
    highp vec2 tex = (floor(SourceSize1.xy * vTexCoord) * SourceSize1.zw) + (SourceSize1.zw * 0.5);
    highp vec3 color = vec3(0.0);
    highp vec2 dx = vec2(SourceSize1.z, 0.0);
    highp float wsum = 0.0;
    highp float _168 = (-params.SIZEH) * auto_rez;
    highp float n = _168;
    do
    {
        highp vec3 pixel = texture(LinearizePass, tex + (dx * n)).xyz;
        if (params.m_glow > 0.5)
        {
            pixel = max(pixel - vec3(params.m_glow_cutoff), vec3(0.0));
            highp vec3 param = pixel;
            highp float param_1 = max(max(max(pixel.x, pixel.y), pixel.z) - params.m_glow_cutoff, 0.0);
            pixel = plant(param, param_1);
        }
        highp float param_2 = n + f;
        highp float w = gaussian(param_2);
        color += (pixel * w);
        wsum += w;
        n += 1.0;
    } while (n <= (params.SIZEH * auto_rez));
    color /= vec3(wsum);
    FragColor = vec4(color, 1.0);
}

