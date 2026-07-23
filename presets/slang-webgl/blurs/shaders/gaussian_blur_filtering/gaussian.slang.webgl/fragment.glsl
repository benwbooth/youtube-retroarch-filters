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
    highp float gbf_SIZEV;
    highp float gbf_SIGMA_V;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float invsqrsigma_h;
highp float invsqrsigma_v;

highp float gaussian_h(highp float x)
{
    return exp(((-x) * x) * invsqrsigma_h);
}

highp float gaussian_v(highp float x)
{
    return exp(((-x) * x) * invsqrsigma_v);
}

void main()
{
    invsqrsigma_h = 1.0 / ((2.0 * params.gbf_SIGMA_H) * params.gbf_SIGMA_H);
    invsqrsigma_v = 1.0 / ((2.0 * params.gbf_SIGMA_V) * params.gbf_SIGMA_V);
    highp vec2 f = fract(params.SourceSize.xy * vTexCoord);
    f = vec2(0.5) - f;
    highp vec2 tex = (floor(params.SourceSize.xy * vTexCoord) * params.SourceSize.zw) + (params.SourceSize.zw * 0.5);
    highp vec2 dx = vec2(params.SourceSize.z, 0.0);
    highp vec2 dy = vec2(0.0, params.SourceSize.w);
    highp vec3 colorx = vec3(0.0);
    highp vec3 colory = vec3(0.0);
    highp float wsumy = 0.0;
    highp float _115 = -params.gbf_SIZEV;
    highp float y = _115;
    do
    {
        highp float wsumx = 0.0;
        colorx = vec3(0.0);
        highp float _125 = -params.gbf_SIZEH;
        highp float x = _125;
        do
        {
            highp vec3 pixel = texture(Source, (tex + (dx * x)) + (dy * y)).xyz;
            highp float param = x + f.x;
            highp float wx = gaussian_h(param);
            colorx += (pixel * wx);
            wsumx += wx;
            x += 1.0;
        } while (x <= params.gbf_SIZEH);
        colorx /= vec3(wsumx);
        highp float param_1 = y + f.y;
        highp float wy = gaussian_v(param_1);
        colory += (colorx * wy);
        wsumy += wy;
        y += 1.0;
    } while (y <= params.gbf_SIZEV);
    colory /= vec3(wsumy);
    FragColor = vec4(colory, 1.0);
}

