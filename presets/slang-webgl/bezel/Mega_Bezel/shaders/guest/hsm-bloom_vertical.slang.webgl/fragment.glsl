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
    highp vec4 DerezedPassSize;
    highp float SIZEVB;
    highp float SIGMA_VB;
    highp float FINE_BLOOM;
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
    invsqrsigma = 1.0 / ((2.0 * params.SIGMA_VB) * params.SIGMA_VB);
    highp vec4 SourceSize1 = params.SourceSize;
    SourceSize1.y = params.DerezedPassSize.yw.x;
    SourceSize1.w = params.DerezedPassSize.yw.y;
    SourceSize1 *= mix(vec4(1.0), vec4(params.FINE_BLOOM, params.FINE_BLOOM, 1.0 / params.FINE_BLOOM, 1.0 / params.FINE_BLOOM), vec4(min(params.FINE_BLOOM - 1.0, 1.0)));
    highp float f = fract(SourceSize1.y * vTexCoord.y);
    f = 0.5 - f;
    highp vec2 tex = (floor(SourceSize1.xy * vTexCoord) * SourceSize1.zw) + (SourceSize1.zw * 0.5);
    highp vec4 color = vec4(0.0);
    highp vec2 dy = vec2(0.0, SourceSize1.w);
    highp float wsum = 0.0;
    highp float _117 = -params.SIZEVB;
    highp float n = _117;
    do
    {
        highp vec4 pixel = texture(Source, tex + (dy * n));
        highp float param = n + f;
        highp float w = gaussian(param);
        pixel.w *= (pixel.w * pixel.w);
        color += (pixel * w);
        wsum += w;
        n += 1.0;
    } while (n <= params.SIZEVB);
    color /= vec4(wsum);
    FragColor = vec4(color.xyz, pow(color.w, 0.17499999701976776123046875));
}

