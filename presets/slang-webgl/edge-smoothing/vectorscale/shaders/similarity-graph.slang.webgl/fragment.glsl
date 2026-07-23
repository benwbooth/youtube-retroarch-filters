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

void main()
{
    ivec2 imgSize = ivec2(params.SourceSize.xy);
    ivec2 outSize = ivec2(params.OutputSize.xy);
    ivec2 opos = ivec2(vTexCoord * params.OutputSize.xy);
    bool _45 = opos.x >= outSize.x;
    bool _55;
    if (!_45)
    {
        _55 = opos.y >= outSize.y;
    }
    else
    {
        _55 = _45;
    }
    if (_55)
    {
        FragColor = vec4(0.0);
        return;
    }
    int gx = opos.x;
    int gy = opos.y;
    bool gx_even = (gx % 2) == 0;
    bool gy_even = (gy % 2) == 0;
    if ((!gx_even) && (!gy_even))
    {
        int px = (gx - 1) / 2;
        int py = (gy - 1) / 2;
        highp vec4 c = texelFetch(Source, ivec2(px, py), 0);
        FragColor = vec4(c.xyz, 1.0);
    }
    else
    {
        if (gx_even && (!gy_even))
        {
            int px_left = (gx / 2) - 1;
            int px_right = gx / 2;
            int py_1 = (gy - 1) / 2;
            bool _133 = px_left < 0;
            bool _141;
            if (!_133)
            {
                _141 = px_right >= imgSize.x;
            }
            else
            {
                _141 = _133;
            }
            if (_141)
            {
                FragColor = vec4(0.0);
            }
            else
            {
                highp vec4 left = texelFetch(Source, ivec2(px_left, py_1), 0);
                highp vec4 right = texelFetch(Source, ivec2(px_right, py_1), 0);
                highp float val = float(all(equal(left.xyz, right.xyz)));
                FragColor = vec4(val, 0.0, 0.0, 0.0);
            }
        }
        else
        {
            if ((!gx_even) && gy_even)
            {
                int px_1 = (gx - 1) / 2;
                int py_top = (gy / 2) - 1;
                int py_bot = gy / 2;
                bool _190 = py_top < 0;
                bool _198;
                if (!_190)
                {
                    _198 = py_bot >= imgSize.y;
                }
                else
                {
                    _198 = _190;
                }
                if (_198)
                {
                    FragColor = vec4(0.0);
                }
                else
                {
                    highp vec4 top = texelFetch(Source, ivec2(px_1, py_top), 0);
                    highp vec4 bot = texelFetch(Source, ivec2(px_1, py_bot), 0);
                    highp float val_1 = float(all(equal(top.xyz, bot.xyz)));
                    FragColor = vec4(val_1, 0.0, 0.0, 0.0);
                }
            }
            else
            {
                int bx = (gx / 2) - 1;
                int by = (gy / 2) - 1;
                bool _239 = (bx < 0) || (by < 0);
                bool _248;
                if (!_239)
                {
                    _248 = (bx + 1) >= imgSize.x;
                }
                else
                {
                    _248 = _239;
                }
                bool _257;
                if (!_248)
                {
                    _257 = (by + 1) >= imgSize.y;
                }
                else
                {
                    _257 = _248;
                }
                if (_257)
                {
                    FragColor = vec4(0.0);
                }
                else
                {
                    highp vec4 tl = texelFetch(Source, ivec2(bx, by), 0);
                    highp vec4 tr = texelFetch(Source, ivec2(bx + 1, by), 0);
                    highp vec4 bl = texelFetch(Source, ivec2(bx, by + 1), 0);
                    highp vec4 br = texelFetch(Source, ivec2(bx + 1, by + 1), 0);
                    uint flags = 0u;
                    if (all(equal(tl.xyz, br.xyz)))
                    {
                        flags |= 1u;
                    }
                    if (all(equal(tr.xyz, bl.xyz)))
                    {
                        flags |= 2u;
                    }
                    FragColor = vec4(float(flags), 0.0, 0.0, 0.0);
                }
            }
        }
    }
}

