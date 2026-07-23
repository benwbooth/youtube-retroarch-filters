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
    highp float GSHARP_ON;
    highp float SIGMA_HV;
    highp float HSHARP0;
    highp float HAR;
    highp float SHAR;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
highp float invsqrsigma_h;

highp float gaussian(highp float x, highp float y)
{
    return exp((-((x * x) + (y * y))) * invsqrsigma_h);
}

void main()
{
    invsqrsigma_h = 1.0 / ((2.0 * params.SIGMA_HV) * params.SIGMA_HV);
    if (params.GSHARP_ON == 0.0)
    {
        FragColor = texture(Source, vTexCoord);
        return;
    }
    highp vec2 f = fract(params.SourceSize.xy * vTexCoord);
    f = vec2(0.5) - f;
    highp vec2 tex = (floor(params.SourceSize.xy * vTexCoord) * params.SourceSize.zw) + (params.SourceSize.zw * 0.5);
    highp vec2 dx = vec2(params.SourceSize.z, 0.0);
    highp vec2 dy = vec2(0.0, params.SourceSize.w);
    highp vec3 colorx = vec3(0.0);
    highp vec3 colory = vec3(0.0);
    highp float wsumx = 0.0;
    highp float wsumy = 0.0;
    highp vec3 xcmax = vec3(0.0);
    highp vec3 xcmin = vec3(1.0);
    highp float param = params.HSHARP0;
    highp float param_1 = 0.0;
    highp float sharp = gaussian(param, param_1);
    highp float maxsharp = 0.070000000298023223876953125;
    highp float FPR = params.HSHARP0;
    highp float fpx = 1.0;
    highp float LOOPSIZE = ceil(2.0 * FPR);
    highp float _135 = -LOOPSIZE;
    highp float y = _135;
    do
    {
        highp float _142 = -LOOPSIZE;
        highp float x = _142;
        do
        {
            highp vec3 pixel = texture(Source, (tex + (dx * x)) + (dy * y)).xyz;
            highp float param_2 = x + f.x;
            highp float param_3 = y + f.y;
            highp float wx = gaussian(param_2, param_3) - sharp;
            fpx = (sqrt(dot(vec2(x + f.x, y + f.y), vec2(x + f.x, y + f.y))) - FPR) / FPR;
            if (((x * x) + (y * y)) < (1.25 * FPR))
            {
                xcmax = max(xcmax, pixel);
                xcmin = min(xcmin, pixel);
            }
            if (wx < 0.0)
            {
                wx = clamp(wx, mix(-maxsharp, 0.0, pow(abs(fpx), params.SHAR)), 0.0);
            }
            colorx += (pixel * wx);
            wsumx += wx;
            x += 1.0;
        } while (x <= LOOPSIZE);
        y += 1.0;
    } while (y <= LOOPSIZE);
    highp vec3 color = colorx / vec3(wsumx);
    color = mix(clamp(color, vec3(0.0), vec3(1.0)), clamp(color, xcmin, xcmax), vec3(params.HAR));
    FragColor = vec4(color, 1.0);
}

