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
in highp vec2 pix;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 ogl2pos;

highp vec2 Warp(inout highp vec2 pos)
{
    pos = (pos * 2.0) - vec2(1.0);
    pos *= vec2(1.0 + ((pos.y * pos.y) * (-0.02999999932944774627685546875)), 1.0 + ((pos.x * pos.x) * 0.02999999932944774627685546875));
    pos = (pos * 0.5) + vec2(0.5);
    return pos;
}

highp float mirrorBorder1D(highp float x, highp float a, highp float b)
{
    highp float len = b - a;
    if (x < a)
    {
        highp float d = a - x;
        highp float m = mod(d, len * 2.0);
        highp float _49;
        if (m <= len)
        {
            _49 = a + m;
        }
        else
        {
            _49 = b - (m - len);
        }
        return _49;
    }
    else
    {
        if (x > b)
        {
            highp float d_1 = x - b;
            highp float m_1 = mod(d_1, len * 2.0);
            highp float _81;
            if (m_1 <= len)
            {
                _81 = b - m_1;
            }
            else
            {
                _81 = a + (m_1 - len);
            }
            return _81;
        }
    }
    return x;
}

highp vec2 mirrorBorderUV(highp vec2 uv, highp vec2 rectMin, highp vec2 rectMax)
{
    highp float param = uv.x;
    highp float param_1 = rectMin.x;
    highp float param_2 = rectMax.x;
    highp float param_3 = uv.y;
    highp float param_4 = rectMin.y;
    highp float param_5 = rectMax.y;
    return vec2(mirrorBorder1D(param, param_1, param_2), mirrorBorder1D(param_3, param_4, param_5));
}

void main()
{
    highp vec2 param = vTexCoord;
    highp vec2 _161 = Warp(param);
    highp vec2 pos = _161;
    highp vec2 rectMin = vec2(0.0);
    highp float x = (pos.x * 2.0) - 1.0;
    x *= x;
    highp float y = (pos.y * 2.0) - 1.0;
    y *= y;
    rectMin.x = mix(0.0, 0.0199999995529651641845703125, x);
    rectMin.y = mix(0.0, 0.0199999995529651641845703125, y);
    highp vec2 rectMax = vec2(0.0);
    rectMax.x = mix(1.0, 0.980000019073486328125, x);
    rectMax.y = mix(1.0, 0.980000019073486328125, y);
    highp vec2 dx = vec2(pix.x, 0.0);
    highp vec2 dy = vec2(0.0, pix.y);
    highp vec4 col = vec4(0.0);
    highp float sum = 0.0;
    highp vec2 param_1 = pos;
    highp vec2 param_2 = rectMin;
    highp vec2 param_3 = rectMax;
    highp vec2 uv = mirrorBorderUV(param_1, param_2, param_3);
    for (int i = -2; i < 3; i++)
    {
        for (int j = -2; j < 3; j++)
        {
            highp float n = float(i);
            highp float w = exp(((-0.100000001490116119384765625) * n) * n);
            col += (texture(Source, (uv + (dx * n)) + (dy * float(j))) * w);
            sum += w;
        }
    }
    col /= vec4(sum);
    FragColor = col * 1.25;
}

