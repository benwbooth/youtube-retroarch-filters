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
    highp float COLOR_DEPTH;
    highp float DITHER_TUNE;
    highp float EGA_PALETTE;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec2 saturateA(highp vec2 x)
{
    return clamp(x, vec2(0.0), vec2(1.0));
}

highp vec2 magnify(inout highp vec2 uv, highp vec2 res)
{
    uv *= res;
    highp vec2 param = fwidth(uv);
    highp vec2 param_1 = fract(uv) / saturateA(param);
    return ((saturateA(param_1) + floor(uv)) - vec2(0.5)) / res;
}

highp vec4 DitherPattern(inout highp vec4 col, highp vec2 coord)
{
    highp mat4 bayerMatrix;
    bayerMatrix[0] = vec4(0.0, 8.0, 2.0, 10.0);
    bayerMatrix[1] = vec4(12.0, 4.0, 14.0, 6.0);
    bayerMatrix[2] = vec4(3.0, 11.0, 1.0, 9.0);
    bayerMatrix[3] = vec4(15.0, 7.0, 13.0, 5.0);
    ivec2 st = ivec2(fract(coord / vec2(4.0)) * 4.0);
    highp float threshold = bayerMatrix[st.x][st.y];
    highp float multiplier = pow(2.0, 8.0 - params.COLOR_DEPTH) - 1.0;
    threshold = (threshold / 15.0) - 0.5;
    threshold *= ((multiplier + params.DITHER_TUNE) / 255.0);
    highp vec4 _115 = col;
    highp vec3 _118 = _115.xyz + vec3(threshold);
    col.x = _118.x;
    col.y = _118.y;
    col.z = _118.z;
    return col;
}

highp vec4 textureAA(inout highp vec2 uv)
{
    highp vec2 texSize = vec2(textureSize(Source, 0));
    highp vec2 param = uv;
    highp vec2 param_1 = texSize;
    highp vec2 _169 = magnify(param, param_1);
    uv = _169;
    highp vec2 uv1 = uv * texSize;
    highp vec2 iuv = floor(uv1);
    highp vec4 col = texture(Source, uv);
    highp vec4 param_2 = col;
    highp vec2 param_3 = iuv - vec2(0.5);
    highp vec4 _187 = DitherPattern(param_2, param_3);
    col = _187;
    return col;
}

highp vec4 ColorDepthReduction(inout highp vec4 col)
{
    highp float divider = pow(2.0, params.COLOR_DEPTH) - 1.0;
    highp vec4 _197 = col;
    highp vec3 _199 = _197.xyz * divider;
    col.x = _199.x;
    col.y = _199.y;
    col.z = _199.z;
    highp vec4 _206 = col;
    highp vec4 _209 = col;
    highp vec3 _214 = floor(_206.xyz) + step(vec3(0.5), fract(_209.xyz));
    col.x = _214.x;
    col.y = _214.y;
    col.z = _214.z;
    highp vec4 _222 = col;
    highp vec3 _225 = _222.xyz / vec3(divider);
    col.x = _225.x;
    col.y = _225.y;
    col.z = _225.z;
    return col;
}

highp vec4 EGAPalette(inout highp vec4 col)
{
    highp float divider = 3.0;
    highp vec3 c = floor(col.xyz * divider) + step(vec3(0.5), fract(col.xyz * divider));
    bool _256 = all(equal(c, vec3(0.0)));
    bool _264;
    if (!_256)
    {
        _264 = all(equal(c, vec3(1.0)));
    }
    else
    {
        _264 = _256;
    }
    bool _272;
    if (!_264)
    {
        _272 = all(equal(c, vec3(2.0)));
    }
    else
    {
        _272 = _264;
    }
    bool _280;
    if (!_272)
    {
        _280 = all(equal(c, vec3(3.0)));
    }
    else
    {
        _280 = _272;
    }
    bool _288;
    if (!_280)
    {
        _288 = all(equal(c, vec3(2.0, 1.0, 0.0)));
    }
    else
    {
        _288 = _280;
    }
    if (_288)
    {
        highp vec4 _291 = col;
        col.x = _291.xyz.x;
        col.y = _291.xyz.y;
        col.z = _291.xyz.z;
    }
    else
    {
        bool _303 = all(equal(c, vec3(0.0, 3.0, 0.0)));
        bool _311;
        if (!_303)
        {
            _311 = all(equal(c, vec3(0.0, 3.0, 2.0)));
        }
        else
        {
            _311 = _303;
        }
        bool _319;
        if (!_311)
        {
            _319 = all(equal(c, vec3(2.0, 3.0, 0.0)));
        }
        else
        {
            _319 = _311;
        }
        bool _327;
        if (!_319)
        {
            _327 = all(equal(c, vec3(0.0, 3.0, 1.0)));
        }
        else
        {
            _327 = _319;
        }
        bool _335;
        if (!_327)
        {
            _335 = all(equal(c, vec3(1.0, 3.0, 1.0)));
        }
        else
        {
            _335 = _327;
        }
        bool _343;
        if (!_335)
        {
            _343 = all(equal(c, vec3(1.0, 3.0, 0.0)));
        }
        else
        {
            _343 = _335;
        }
        bool _351;
        if (!_343)
        {
            _351 = all(equal(c, vec3(2.0, 3.0, 1.0)));
        }
        else
        {
            _351 = _343;
        }
        bool _359;
        if (!_351)
        {
            _359 = all(equal(c, vec3(2.0, 3.0, 2.0)));
        }
        else
        {
            _359 = _351;
        }
        if (_359)
        {
            highp vec3 _364 = vec3(1.0, 3.0, 1.0) / vec3(divider);
            col.x = _364.x;
            col.y = _364.y;
            col.z = _364.z;
        }
        else
        {
            bool _375 = all(equal(c, vec3(0.0, 2.0, 0.0)));
            bool _383;
            if (!_375)
            {
                _383 = all(equal(c, vec3(0.0, 2.0, 1.0)));
            }
            else
            {
                _383 = _375;
            }
            bool _391;
            if (!_383)
            {
                _391 = all(equal(c, vec3(0.0, 1.0, 0.0)));
            }
            else
            {
                _391 = _383;
            }
            bool _399;
            if (!_391)
            {
                _399 = all(equal(c, vec3(0.0, 1.0, 1.0)));
            }
            else
            {
                _399 = _391;
            }
            bool _407;
            if (!_399)
            {
                _407 = all(equal(c, vec3(1.0, 2.0, 1.0)));
            }
            else
            {
                _407 = _399;
            }
            bool _415;
            if (!_407)
            {
                _415 = all(equal(c, vec3(1.0, 2.0, 0.0)));
            }
            else
            {
                _415 = _407;
            }
            bool _422;
            if (!_415)
            {
                _422 = all(equal(c, vec3(0.0, 1.0, 1.0)));
            }
            else
            {
                _422 = _415;
            }
            if (_422)
            {
                highp vec3 _427 = vec3(0.0, 2.0, 0.0) / vec3(divider);
                col.x = _427.x;
                col.y = _427.y;
                col.z = _427.z;
            }
            else
            {
                bool _438 = all(equal(c, vec3(3.0, 0.0, 0.0)));
                bool _446;
                if (!_438)
                {
                    _446 = all(equal(c, vec3(3.0, 0.0, 1.0)));
                }
                else
                {
                    _446 = _438;
                }
                bool _454;
                if (!_446)
                {
                    _454 = all(equal(c, vec3(3.0, 1.0, 0.0)));
                }
                else
                {
                    _454 = _446;
                }
                bool _462;
                if (!_454)
                {
                    _462 = all(equal(c, vec3(3.0, 1.0, 1.0)));
                }
                else
                {
                    _462 = _454;
                }
                if (_462)
                {
                    highp vec3 _467 = vec3(3.0, 1.0, 1.0) / vec3(divider);
                    col.x = _467.x;
                    col.y = _467.y;
                    col.z = _467.z;
                }
                else
                {
                    bool _478 = all(equal(c, vec3(2.0, 0.0, 0.0)));
                    bool _486;
                    if (!_478)
                    {
                        _486 = all(equal(c, vec3(2.0, 0.0, 1.0)));
                    }
                    else
                    {
                        _486 = _478;
                    }
                    bool _494;
                    if (!_486)
                    {
                        _494 = all(equal(c, vec3(1.0, 0.0, 0.0)));
                    }
                    else
                    {
                        _494 = _486;
                    }
                    if (_494)
                    {
                        highp vec3 _499 = vec3(2.0, 0.0, 0.0) / vec3(divider);
                        col.x = _499.x;
                        col.y = _499.y;
                        col.z = _499.z;
                    }
                    else
                    {
                        bool _510 = all(equal(c, vec3(0.0, 3.0, 3.0)));
                        bool _518;
                        if (!_510)
                        {
                            _518 = all(equal(c, vec3(1.0, 3.0, 3.0)));
                        }
                        else
                        {
                            _518 = _510;
                        }
                        bool _526;
                        if (!_518)
                        {
                            _526 = all(equal(c, vec3(2.0, 3.0, 3.0)));
                        }
                        else
                        {
                            _526 = _518;
                        }
                        if (_526)
                        {
                            highp vec3 _531 = vec3(1.0, 3.0, 3.0) / vec3(divider);
                            col.x = _531.x;
                            col.y = _531.y;
                            col.z = _531.z;
                        }
                        else
                        {
                            bool _542 = all(equal(c, vec3(0.0, 2.0, 2.0)));
                            bool _550;
                            if (!_542)
                            {
                                _550 = all(equal(c, vec3(1.0, 2.0, 2.0)));
                            }
                            else
                            {
                                _550 = _542;
                            }
                            if (_550)
                            {
                                highp vec3 _555 = vec3(0.0, 2.0, 2.0) / vec3(divider);
                                col.x = _555.x;
                                col.y = _555.y;
                                col.z = _555.z;
                            }
                            else
                            {
                                bool _566 = all(equal(c, vec3(0.0, 2.0, 3.0)));
                                bool _574;
                                if (!_566)
                                {
                                    _574 = all(equal(c, vec3(1.0, 2.0, 3.0)));
                                }
                                else
                                {
                                    _574 = _566;
                                }
                                bool _582;
                                if (!_574)
                                {
                                    _582 = all(equal(c, vec3(0.0, 0.0, 3.0)));
                                }
                                else
                                {
                                    _582 = _574;
                                }
                                if (_582)
                                {
                                    highp vec3 _588 = vec3(1.0, 1.0, 3.0) / vec3(divider);
                                    col.x = _588.x;
                                    col.y = _588.y;
                                    col.z = _588.z;
                                }
                                else
                                {
                                    bool _599 = all(equal(c, vec3(0.0, 0.0, 2.0)));
                                    bool _607;
                                    if (!_599)
                                    {
                                        _607 = all(equal(c, vec3(0.0, 0.0, 1.0)));
                                    }
                                    else
                                    {
                                        _607 = _599;
                                    }
                                    bool _615;
                                    if (!_607)
                                    {
                                        _615 = all(equal(c, vec3(0.0, 1.0, 2.0)));
                                    }
                                    else
                                    {
                                        _615 = _607;
                                    }
                                    bool _622;
                                    if (!_615)
                                    {
                                        _622 = all(equal(c, vec3(1.0, 1.0, 3.0)));
                                    }
                                    else
                                    {
                                        _622 = _615;
                                    }
                                    bool _630;
                                    if (!_622)
                                    {
                                        _630 = all(equal(c, vec3(0.0, 1.0, 3.0)));
                                    }
                                    else
                                    {
                                        _630 = _622;
                                    }
                                    if (_630)
                                    {
                                        highp vec3 _635 = vec3(0.0, 0.0, 2.0) / vec3(divider);
                                        col.x = _635.x;
                                        col.y = _635.y;
                                        col.z = _635.z;
                                    }
                                    else
                                    {
                                        bool _645 = all(equal(c, vec3(2.0, 1.0, 0.0)));
                                        bool _653;
                                        if (!_645)
                                        {
                                            _653 = all(equal(c, vec3(2.0, 1.0, 1.0)));
                                        }
                                        else
                                        {
                                            _653 = _645;
                                        }
                                        bool _661;
                                        if (!_653)
                                        {
                                            _661 = all(equal(c, vec3(1.0, 1.0, 0.0)));
                                        }
                                        else
                                        {
                                            _661 = _653;
                                        }
                                        if (_661)
                                        {
                                            highp vec3 _666 = vec3(2.0, 1.0, 0.0) / vec3(divider);
                                            col.x = _666.x;
                                            col.y = _666.y;
                                            col.z = _666.z;
                                        }
                                        else
                                        {
                                            bool _677 = all(equal(c, vec3(3.0, 3.0, 0.0)));
                                            bool _685;
                                            if (!_677)
                                            {
                                                _685 = all(equal(c, vec3(3.0, 3.0, 1.0)));
                                            }
                                            else
                                            {
                                                _685 = _677;
                                            }
                                            bool _693;
                                            if (!_685)
                                            {
                                                _693 = all(equal(c, vec3(3.0, 3.0, 2.0)));
                                            }
                                            else
                                            {
                                                _693 = _685;
                                            }
                                            bool _701;
                                            if (!_693)
                                            {
                                                _701 = all(equal(c, vec3(2.0, 2.0, 0.0)));
                                            }
                                            else
                                            {
                                                _701 = _693;
                                            }
                                            bool _709;
                                            if (!_701)
                                            {
                                                _709 = all(equal(c, vec3(2.0, 2.0, 1.0)));
                                            }
                                            else
                                            {
                                                _709 = _701;
                                            }
                                            if (_709)
                                            {
                                                highp vec3 _714 = vec3(3.0, 3.0, 1.0) / vec3(divider);
                                                col.x = _714.x;
                                                col.y = _714.y;
                                                col.z = _714.z;
                                            }
                                            else
                                            {
                                                bool _725 = all(equal(c, vec3(2.0, 0.0, 2.0)));
                                                bool _733;
                                                if (!_725)
                                                {
                                                    _733 = all(equal(c, vec3(2.0, 0.0, 3.0)));
                                                }
                                                else
                                                {
                                                    _733 = _725;
                                                }
                                                bool _741;
                                                if (!_733)
                                                {
                                                    _741 = all(equal(c, vec3(2.0, 1.0, 2.0)));
                                                }
                                                else
                                                {
                                                    _741 = _733;
                                                }
                                                bool _749;
                                                if (!_741)
                                                {
                                                    _749 = all(equal(c, vec3(2.0, 1.0, 3.0)));
                                                }
                                                else
                                                {
                                                    _749 = _741;
                                                }
                                                if (_749)
                                                {
                                                    highp vec3 _754 = vec3(2.0, 0.0, 2.0) / vec3(divider);
                                                    col.x = _754.x;
                                                    col.y = _754.y;
                                                    col.z = _754.z;
                                                }
                                                else
                                                {
                                                    bool _765 = all(equal(c, vec3(3.0, 0.0, 2.0)));
                                                    bool _773;
                                                    if (!_765)
                                                    {
                                                        _773 = all(equal(c, vec3(3.0, 0.0, 3.0)));
                                                    }
                                                    else
                                                    {
                                                        _773 = _765;
                                                    }
                                                    bool _781;
                                                    if (!_773)
                                                    {
                                                        _781 = all(equal(c, vec3(3.0, 2.0, 3.0)));
                                                    }
                                                    else
                                                    {
                                                        _781 = _773;
                                                    }
                                                    bool _789;
                                                    if (!_781)
                                                    {
                                                        _789 = all(equal(c, vec3(3.0, 1.0, 3.0)));
                                                    }
                                                    else
                                                    {
                                                        _789 = _781;
                                                    }
                                                    bool _797;
                                                    if (!_789)
                                                    {
                                                        _797 = all(equal(c, vec3(3.0, 1.0, 2.0)));
                                                    }
                                                    else
                                                    {
                                                        _797 = _789;
                                                    }
                                                    if (_797)
                                                    {
                                                        highp vec3 _802 = vec3(3.0, 1.0, 3.0) / vec3(divider);
                                                        col.x = _802.x;
                                                        col.y = _802.y;
                                                        col.z = _802.z;
                                                    }
                                                    else
                                                    {
                                                        if (c.x == 0.0)
                                                        {
                                                            highp vec2 _822 = (step(vec2(2.0), c.yz) * 2.0) / vec2(divider);
                                                            col.y = _822.x;
                                                            col.z = _822.y;
                                                        }
                                                        else
                                                        {
                                                            if (c.y == 0.0)
                                                            {
                                                                highp vec2 _840 = (step(vec2(2.0), c.xz) * 2.0) / vec2(divider);
                                                                col.x = _840.x;
                                                                col.z = _840.y;
                                                            }
                                                            else
                                                            {
                                                                if (c.z == 0.0)
                                                                {
                                                                    highp vec2 _858 = (step(vec2(2.0), c.xy) * 2.0) / vec2(divider);
                                                                    col.x = _858.x;
                                                                    col.y = _858.y;
                                                                }
                                                                else
                                                                {
                                                                    if (c.x == 3.0)
                                                                    {
                                                                        highp vec2 _875 = step(vec2(1.0), c.yz) / vec2(divider);
                                                                        col.y = _875.x;
                                                                        col.z = _875.y;
                                                                    }
                                                                    else
                                                                    {
                                                                        if (c.y == 3.0)
                                                                        {
                                                                            highp vec2 _892 = step(vec2(1.0), c.xz) / vec2(divider);
                                                                            col.x = _892.x;
                                                                            col.z = _892.y;
                                                                        }
                                                                        else
                                                                        {
                                                                            if (c.z == 3.0)
                                                                            {
                                                                                highp vec2 _909 = step(vec2(1.0), c.xy) / vec2(divider);
                                                                                col.x = _909.x;
                                                                                col.y = _909.y;
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    return col;
}

void main()
{
    highp vec2 texcoord = vTexCoord;
    highp vec2 param = texcoord;
    highp vec4 _925 = textureAA(param);
    FragColor = _925;
    highp vec4 param_1 = FragColor;
    highp vec4 _928 = ColorDepthReduction(param_1);
    FragColor = _928;
    if (params.EGA_PALETTE == 1.0)
    {
        highp vec4 param_2 = FragColor;
        highp vec4 _937 = EGAPalette(param_2);
        FragColor = _937;
    }
}

