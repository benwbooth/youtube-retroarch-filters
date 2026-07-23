#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float DREZ_GSHARP_ON;
    highp float DREZ_SIGMA_HV;
    highp float DREZ_HSHARP0;
    highp float DREZ_HAR;
    highp float DREZ_SHAR;
    highp float DREZ_THRESHOLD_RATIO;
};

uniform UBO global;

uniform highp sampler2D Original;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
highp float invsqrsigma_h;

highp float gaussian(highp float x, highp float y)
{
    return exp((-((x * x) + (y * y))) * invsqrsigma_h);
}

void main()
{
    invsqrsigma_h = 1.0 / ((2.0 * global.DREZ_SIGMA_HV) * global.DREZ_SIGMA_HV);
    bool _51 = global.DREZ_GSHARP_ON == 0.0;
    bool _67;
    if (!_51)
    {
        _67 = (global.OriginalSize.y / global.OutputSize.y) < global.DREZ_THRESHOLD_RATIO;
    }
    else
    {
        _67 = _51;
    }
    if (_67)
    {
        FragColor = texture(Original, vTexCoord);
        return;
    }
    highp vec2 f = fract(global.OriginalSize.xy * vTexCoord);
    f = vec2(0.5) - f;
    highp vec2 tex = (floor(global.OriginalSize.xy * vTexCoord) * global.OriginalSize.zw) + (global.OriginalSize.zw * 0.5);
    highp vec2 dx = vec2(global.OriginalSize.z, 0.0);
    highp vec2 dy = vec2(0.0, global.OriginalSize.w);
    highp vec3 colorx = vec3(0.0);
    highp vec3 colory = vec3(0.0);
    highp float wsumx = 0.0;
    highp float wsumy = 0.0;
    highp vec3 xcmax = vec3(0.0);
    highp vec3 xcmin = vec3(1.0);
    highp float param = global.DREZ_HSHARP0;
    highp float param_1 = 0.0;
    highp float sharp = gaussian(param, param_1);
    highp float maxsharp = 0.070000000298023223876953125;
    highp float FPR = global.DREZ_HSHARP0;
    highp float fpx = 1.0;
    highp float LOOPSIZE = ceil(2.0 * FPR);
    highp float _151 = -LOOPSIZE;
    highp float y = _151;
    do
    {
        highp float _158 = -LOOPSIZE;
        highp float x = _158;
        do
        {
            highp vec3 pixel = texture(Original, (tex + (dx * x)) + (dy * y)).xyz;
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
                wx = clamp(wx, mix(-maxsharp, 0.0, pow(abs(fpx), global.DREZ_SHAR)), 0.0);
            }
            colorx += (pixel * wx);
            wsumx += wx;
            x += 1.0;
        } while (x <= LOOPSIZE);
        y += 1.0;
    } while (y <= LOOPSIZE);
    highp vec3 color = colorx / vec3(wsumx);
    color = mix(clamp(color, vec3(0.0), vec3(1.0)), clamp(color, xcmin, xcmax), vec3(global.DREZ_HAR));
    FragColor = vec4(color, 1.0);
}

