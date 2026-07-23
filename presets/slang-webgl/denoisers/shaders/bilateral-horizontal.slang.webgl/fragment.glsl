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
    highp float FRANGE;
    highp float FBSMOOTH;
    highp float FSIGMA;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float FSIGMA1;

highp float wt(highp vec3 A, highp vec3 B)
{
    return clamp(params.FBSMOOTH - ((2.3299999237060546875 * dot(abs(A - B), vec3(1.0))) / (dot(A + B, vec3(1.0)) + 1.0)), 0.0, 0.25);
}

highp float getw(highp float x, highp vec3 c, highp vec3 p)
{
    highp float y = pow(max(1.0 - x, 0.0), FSIGMA1);
    highp vec3 param = c;
    highp vec3 param_1 = p;
    highp float d = wt(param, param_1);
    return y * d;
}

void main()
{
    FSIGMA1 = 1.0 / params.FSIGMA;
    highp vec2 pos = vTexCoord * params.SourceSize.xy;
    highp float f = 0.5 - fract(pos.x);
    highp vec2 tex = (floor(pos) * params.SourceSize.zw) + (params.SourceSize.zw * 0.5);
    highp vec2 dx = vec2(params.SourceSize.z, 0.0);
    highp float wsum = 0.0;
    highp float FPR = params.FRANGE;
    highp float FPR1 = 1.0 / FPR;
    highp float _123 = -FPR;
    highp vec3 comp = texture(Source, tex).xyz;
    highp vec3 color = vec3(0.0);
    highp float LOOPSIZE = FPR;
    highp float x = _123;
    do
    {
        highp vec3 pixel = texture(Source, tex + (dx * x)).xyz;
        highp float fp = min(abs(x + f), FPR) * FPR1;
        highp float param = fp;
        highp vec3 param_1 = comp;
        highp vec3 param_2 = pixel;
        highp float w = getw(param, param_1, param_2);
        color += (pixel * w);
        wsum += w;
        x += 1.0;
    } while (x <= LOOPSIZE);
    color /= vec3(wsum);
    FragColor = vec4(color, 1.0);
}

