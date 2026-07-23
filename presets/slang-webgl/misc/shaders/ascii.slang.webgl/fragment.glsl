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
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float character(highp float n, inout highp vec2 p)
{
    p = floor((p * vec2(4.0, -4.0)) + vec2(2.5));
    bool _33 = clamp(p.x, 0.0, 4.0) == p.x;
    bool _43;
    if (_33)
    {
        _43 = clamp(p.y, 0.0, 4.0) == p.y;
    }
    else
    {
        _43 = _33;
    }
    if (_43)
    {
        if (int(mod(n / exp2(p.x + (5.0 * p.y)), 2.0)) == 1)
        {
            return 1.0;
        }
    }
    return 0.0;
}

void main()
{
    highp vec2 uv = vTexCoord * params.OutputSize.xy;
    highp vec3 col = texture(Source, (floor(uv / vec2(8.0)) * 8.0) / params.OutputSize.xy).xyz;
    highp float gray = dot(col, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    highp float n = 65536.0;
    if (gray > 0.20000000298023223876953125)
    {
        n = 65600.0;
    }
    if (gray > 0.300000011920928955078125)
    {
        n = 332772.0;
    }
    if (gray > 0.4000000059604644775390625)
    {
        n = 15255086.0;
    }
    if (gray > 0.5)
    {
        n = 23385164.0;
    }
    if (gray > 0.60000002384185791015625)
    {
        n = 15252014.0;
    }
    if (gray > 0.699999988079071044921875)
    {
        n = 13199452.0;
    }
    if (gray > 0.800000011920928955078125)
    {
        n = 11512810.0;
    }
    highp vec2 p = mod(uv / vec2(4.0), vec2(2.0)) - vec2(1.0);
    highp float param = n;
    highp vec2 param_1 = p;
    highp float _166 = character(param, param_1);
    col *= _166;
    FragColor = vec4(col, 1.0);
}

