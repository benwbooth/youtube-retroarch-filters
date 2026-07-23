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
    highp float MONOCHROME;
    highp float EGA_PALETTE;
};

uniform Push params;

uniform highp sampler2D BlueNoiseTexture0;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 DitherPattern(inout highp vec4 col, inout highp vec2 coord)
{
    highp float count = floor(fract(float(params.FrameCount) / 11.0) * 11.0);
    highp vec2 texSize = vec2(textureSize(BlueNoiseTexture0, 0));
    coord = fract(coord / texSize) * texSize;
    highp vec4 color;
    if (count == 0.0)
    {
        color = texelFetch(BlueNoiseTexture0, ivec2(coord), 0);
    }
    else
    {
        if (count == 1.0)
        {
            color = texelFetch(BlueNoiseTexture0, ivec2(int(coord.y), int(coord.x)), 0).zxyw;
        }
        else
        {
            if (count == 2.0)
            {
                color = texelFetch(BlueNoiseTexture0, ivec2(coord), 0).yzxw;
            }
            else
            {
                if (count == 3.0)
                {
                    color = texelFetch(BlueNoiseTexture0, ivec2(int(coord.y), int(coord.x)), 0).xzyw;
                }
                else
                {
                    if (count == 4.0)
                    {
                        color = texelFetch(BlueNoiseTexture0, ivec2(coord), 0).zyxw;
                    }
                    else
                    {
                        if (count == 5.0)
                        {
                            color = texelFetch(BlueNoiseTexture0, ivec2(int(coord.y), int(coord.x)), 0).yxzw;
                        }
                        else
                        {
                            if (count == 6.0)
                            {
                                color = texelFetch(BlueNoiseTexture0, ivec2(texSize - coord), 0);
                            }
                            else
                            {
                                if (count == 7.0)
                                {
                                    color = texelFetch(BlueNoiseTexture0, ivec2(int(texSize.y - coord.y), int(texSize.x - coord.x)), 0).zxyw;
                                }
                                else
                                {
                                    if (count == 8.0)
                                    {
                                        color = texelFetch(BlueNoiseTexture0, ivec2(texSize - coord), 0).yzxw;
                                    }
                                    else
                                    {
                                        if (count == 9.0)
                                        {
                                            color = texelFetch(BlueNoiseTexture0, ivec2(int(texSize.y - coord.y), int(texSize.x - coord.x)), 0).xzyw;
                                        }
                                        else
                                        {
                                            if (count == 10.0)
                                            {
                                                color = texelFetch(BlueNoiseTexture0, ivec2(texSize - coord), 0).zyxw;
                                            }
                                            else
                                            {
                                                if (count == 11.0)
                                                {
                                                    color = texelFetch(BlueNoiseTexture0, ivec2(int(texSize.y - coord.y), int(texSize.x - coord.x)), 0).yxzw;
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
    if (params.MONOCHROME == 1.0)
    {
        highp vec4 _267 = color;
        color.x = _267.xxx.x;
        color.y = _267.xxx.y;
        color.z = _267.xxx.z;
    }
    highp vec3 threshold = color.xyz;
    highp float multiplier = pow(2.0, 8.0 - params.COLOR_DEPTH) - 1.0;
    threshold -= vec3(0.5);
    threshold *= ((multiplier + params.DITHER_TUNE) / 255.0);
    highp vec4 _301 = col;
    highp vec3 _303 = _301.xyz + threshold;
    col.x = _303.x;
    col.y = _303.y;
    col.z = _303.z;
    return col;
}

highp vec4 textureAA(highp vec2 uv)
{
    highp vec2 texSize = vec2(textureSize(Source, 0));
    highp vec2 st = uv * texSize;
    highp vec2 ist = floor(st);
    highp vec4 col = texture(Source, uv);
    if (params.MONOCHROME == 1.0)
    {
        highp float _336 = col.x;
        highp float _338 = col.y;
        highp float _341 = col.z;
        highp vec3 _345 = vec3((_336 + _338) + _341) / vec3(3.0);
        col.x = _345.x;
        col.y = _345.y;
        col.z = _345.z;
    }
    highp vec4 param = col;
    highp vec2 param_1 = ist + vec2(0.5);
    highp vec4 _358 = DitherPattern(param, param_1);
    col = _358;
    return col;
}

highp vec4 ColorDepthReduction(inout highp vec4 col)
{
    highp float divider = pow(2.0, params.COLOR_DEPTH) - 1.0;
    highp vec4 _368 = col;
    highp vec3 _370 = _368.xyz * divider;
    col.x = _370.x;
    col.y = _370.y;
    col.z = _370.z;
    highp vec4 _377 = col;
    highp vec4 _380 = col;
    highp vec3 _385 = floor(_377.xyz) + step(vec3(0.5), fract(_380.xyz));
    col.x = _385.x;
    col.y = _385.y;
    col.z = _385.z;
    highp vec4 _393 = col;
    highp vec3 _396 = _393.xyz / vec3(divider);
    col.x = _396.x;
    col.y = _396.y;
    col.z = _396.z;
    return col;
}

highp vec4 EGAPalette(inout highp vec4 col)
{
    highp float divider = 3.0;
    highp vec3 c = floor(col.xyz * divider) + step(vec3(0.5), fract(col.xyz * divider));
    bool _425 = all(equal(c, vec3(0.0)));
    bool _433;
    if (!_425)
    {
        _433 = all(equal(c, vec3(1.0)));
    }
    else
    {
        _433 = _425;
    }
    bool _441;
    if (!_433)
    {
        _441 = all(equal(c, vec3(2.0)));
    }
    else
    {
        _441 = _433;
    }
    bool _449;
    if (!_441)
    {
        _449 = all(equal(c, vec3(3.0)));
    }
    else
    {
        _449 = _441;
    }
    bool _457;
    if (!_449)
    {
        _457 = all(equal(c, vec3(2.0, 1.0, 0.0)));
    }
    else
    {
        _457 = _449;
    }
    if (_457)
    {
        highp vec4 _460 = col;
        col.x = _460.xyz.x;
        col.y = _460.xyz.y;
        col.z = _460.xyz.z;
    }
    else
    {
        bool _472 = all(equal(c, vec3(0.0, 3.0, 0.0)));
        bool _480;
        if (!_472)
        {
            _480 = all(equal(c, vec3(0.0, 3.0, 2.0)));
        }
        else
        {
            _480 = _472;
        }
        bool _488;
        if (!_480)
        {
            _488 = all(equal(c, vec3(2.0, 3.0, 0.0)));
        }
        else
        {
            _488 = _480;
        }
        bool _496;
        if (!_488)
        {
            _496 = all(equal(c, vec3(0.0, 3.0, 1.0)));
        }
        else
        {
            _496 = _488;
        }
        bool _504;
        if (!_496)
        {
            _504 = all(equal(c, vec3(1.0, 3.0, 1.0)));
        }
        else
        {
            _504 = _496;
        }
        bool _512;
        if (!_504)
        {
            _512 = all(equal(c, vec3(1.0, 3.0, 0.0)));
        }
        else
        {
            _512 = _504;
        }
        bool _520;
        if (!_512)
        {
            _520 = all(equal(c, vec3(2.0, 3.0, 1.0)));
        }
        else
        {
            _520 = _512;
        }
        bool _528;
        if (!_520)
        {
            _528 = all(equal(c, vec3(2.0, 3.0, 2.0)));
        }
        else
        {
            _528 = _520;
        }
        if (_528)
        {
            highp vec3 _533 = vec3(1.0, 3.0, 1.0) / vec3(divider);
            col.x = _533.x;
            col.y = _533.y;
            col.z = _533.z;
        }
        else
        {
            bool _544 = all(equal(c, vec3(0.0, 2.0, 0.0)));
            bool _552;
            if (!_544)
            {
                _552 = all(equal(c, vec3(0.0, 2.0, 1.0)));
            }
            else
            {
                _552 = _544;
            }
            bool _560;
            if (!_552)
            {
                _560 = all(equal(c, vec3(0.0, 1.0, 0.0)));
            }
            else
            {
                _560 = _552;
            }
            bool _568;
            if (!_560)
            {
                _568 = all(equal(c, vec3(0.0, 1.0, 1.0)));
            }
            else
            {
                _568 = _560;
            }
            bool _576;
            if (!_568)
            {
                _576 = all(equal(c, vec3(1.0, 2.0, 1.0)));
            }
            else
            {
                _576 = _568;
            }
            bool _584;
            if (!_576)
            {
                _584 = all(equal(c, vec3(1.0, 2.0, 0.0)));
            }
            else
            {
                _584 = _576;
            }
            bool _591;
            if (!_584)
            {
                _591 = all(equal(c, vec3(0.0, 1.0, 1.0)));
            }
            else
            {
                _591 = _584;
            }
            if (_591)
            {
                highp vec3 _596 = vec3(0.0, 2.0, 0.0) / vec3(divider);
                col.x = _596.x;
                col.y = _596.y;
                col.z = _596.z;
            }
            else
            {
                bool _607 = all(equal(c, vec3(3.0, 0.0, 0.0)));
                bool _615;
                if (!_607)
                {
                    _615 = all(equal(c, vec3(3.0, 0.0, 1.0)));
                }
                else
                {
                    _615 = _607;
                }
                bool _623;
                if (!_615)
                {
                    _623 = all(equal(c, vec3(3.0, 1.0, 0.0)));
                }
                else
                {
                    _623 = _615;
                }
                bool _631;
                if (!_623)
                {
                    _631 = all(equal(c, vec3(3.0, 1.0, 1.0)));
                }
                else
                {
                    _631 = _623;
                }
                if (_631)
                {
                    highp vec3 _636 = vec3(3.0, 1.0, 1.0) / vec3(divider);
                    col.x = _636.x;
                    col.y = _636.y;
                    col.z = _636.z;
                }
                else
                {
                    bool _647 = all(equal(c, vec3(2.0, 0.0, 0.0)));
                    bool _655;
                    if (!_647)
                    {
                        _655 = all(equal(c, vec3(2.0, 0.0, 1.0)));
                    }
                    else
                    {
                        _655 = _647;
                    }
                    bool _663;
                    if (!_655)
                    {
                        _663 = all(equal(c, vec3(1.0, 0.0, 0.0)));
                    }
                    else
                    {
                        _663 = _655;
                    }
                    if (_663)
                    {
                        highp vec3 _668 = vec3(2.0, 0.0, 0.0) / vec3(divider);
                        col.x = _668.x;
                        col.y = _668.y;
                        col.z = _668.z;
                    }
                    else
                    {
                        bool _679 = all(equal(c, vec3(0.0, 3.0, 3.0)));
                        bool _687;
                        if (!_679)
                        {
                            _687 = all(equal(c, vec3(1.0, 3.0, 3.0)));
                        }
                        else
                        {
                            _687 = _679;
                        }
                        bool _695;
                        if (!_687)
                        {
                            _695 = all(equal(c, vec3(2.0, 3.0, 3.0)));
                        }
                        else
                        {
                            _695 = _687;
                        }
                        if (_695)
                        {
                            highp vec3 _700 = vec3(1.0, 3.0, 3.0) / vec3(divider);
                            col.x = _700.x;
                            col.y = _700.y;
                            col.z = _700.z;
                        }
                        else
                        {
                            bool _711 = all(equal(c, vec3(0.0, 2.0, 2.0)));
                            bool _719;
                            if (!_711)
                            {
                                _719 = all(equal(c, vec3(1.0, 2.0, 2.0)));
                            }
                            else
                            {
                                _719 = _711;
                            }
                            if (_719)
                            {
                                highp vec3 _724 = vec3(0.0, 2.0, 2.0) / vec3(divider);
                                col.x = _724.x;
                                col.y = _724.y;
                                col.z = _724.z;
                            }
                            else
                            {
                                bool _735 = all(equal(c, vec3(0.0, 2.0, 3.0)));
                                bool _743;
                                if (!_735)
                                {
                                    _743 = all(equal(c, vec3(1.0, 2.0, 3.0)));
                                }
                                else
                                {
                                    _743 = _735;
                                }
                                bool _751;
                                if (!_743)
                                {
                                    _751 = all(equal(c, vec3(0.0, 0.0, 3.0)));
                                }
                                else
                                {
                                    _751 = _743;
                                }
                                if (_751)
                                {
                                    highp vec3 _757 = vec3(1.0, 1.0, 3.0) / vec3(divider);
                                    col.x = _757.x;
                                    col.y = _757.y;
                                    col.z = _757.z;
                                }
                                else
                                {
                                    bool _768 = all(equal(c, vec3(0.0, 0.0, 2.0)));
                                    bool _776;
                                    if (!_768)
                                    {
                                        _776 = all(equal(c, vec3(0.0, 0.0, 1.0)));
                                    }
                                    else
                                    {
                                        _776 = _768;
                                    }
                                    bool _784;
                                    if (!_776)
                                    {
                                        _784 = all(equal(c, vec3(0.0, 1.0, 2.0)));
                                    }
                                    else
                                    {
                                        _784 = _776;
                                    }
                                    bool _791;
                                    if (!_784)
                                    {
                                        _791 = all(equal(c, vec3(1.0, 1.0, 3.0)));
                                    }
                                    else
                                    {
                                        _791 = _784;
                                    }
                                    bool _799;
                                    if (!_791)
                                    {
                                        _799 = all(equal(c, vec3(0.0, 1.0, 3.0)));
                                    }
                                    else
                                    {
                                        _799 = _791;
                                    }
                                    if (_799)
                                    {
                                        highp vec3 _804 = vec3(0.0, 0.0, 2.0) / vec3(divider);
                                        col.x = _804.x;
                                        col.y = _804.y;
                                        col.z = _804.z;
                                    }
                                    else
                                    {
                                        bool _814 = all(equal(c, vec3(2.0, 1.0, 0.0)));
                                        bool _822;
                                        if (!_814)
                                        {
                                            _822 = all(equal(c, vec3(2.0, 1.0, 1.0)));
                                        }
                                        else
                                        {
                                            _822 = _814;
                                        }
                                        bool _830;
                                        if (!_822)
                                        {
                                            _830 = all(equal(c, vec3(1.0, 1.0, 0.0)));
                                        }
                                        else
                                        {
                                            _830 = _822;
                                        }
                                        if (_830)
                                        {
                                            highp vec3 _835 = vec3(2.0, 1.0, 0.0) / vec3(divider);
                                            col.x = _835.x;
                                            col.y = _835.y;
                                            col.z = _835.z;
                                        }
                                        else
                                        {
                                            bool _846 = all(equal(c, vec3(3.0, 3.0, 0.0)));
                                            bool _854;
                                            if (!_846)
                                            {
                                                _854 = all(equal(c, vec3(3.0, 3.0, 1.0)));
                                            }
                                            else
                                            {
                                                _854 = _846;
                                            }
                                            bool _862;
                                            if (!_854)
                                            {
                                                _862 = all(equal(c, vec3(3.0, 3.0, 2.0)));
                                            }
                                            else
                                            {
                                                _862 = _854;
                                            }
                                            bool _870;
                                            if (!_862)
                                            {
                                                _870 = all(equal(c, vec3(2.0, 2.0, 0.0)));
                                            }
                                            else
                                            {
                                                _870 = _862;
                                            }
                                            bool _878;
                                            if (!_870)
                                            {
                                                _878 = all(equal(c, vec3(2.0, 2.0, 1.0)));
                                            }
                                            else
                                            {
                                                _878 = _870;
                                            }
                                            if (_878)
                                            {
                                                highp vec3 _883 = vec3(3.0, 3.0, 1.0) / vec3(divider);
                                                col.x = _883.x;
                                                col.y = _883.y;
                                                col.z = _883.z;
                                            }
                                            else
                                            {
                                                bool _894 = all(equal(c, vec3(2.0, 0.0, 2.0)));
                                                bool _902;
                                                if (!_894)
                                                {
                                                    _902 = all(equal(c, vec3(2.0, 0.0, 3.0)));
                                                }
                                                else
                                                {
                                                    _902 = _894;
                                                }
                                                bool _910;
                                                if (!_902)
                                                {
                                                    _910 = all(equal(c, vec3(2.0, 1.0, 2.0)));
                                                }
                                                else
                                                {
                                                    _910 = _902;
                                                }
                                                bool _918;
                                                if (!_910)
                                                {
                                                    _918 = all(equal(c, vec3(2.0, 1.0, 3.0)));
                                                }
                                                else
                                                {
                                                    _918 = _910;
                                                }
                                                if (_918)
                                                {
                                                    highp vec3 _923 = vec3(2.0, 0.0, 2.0) / vec3(divider);
                                                    col.x = _923.x;
                                                    col.y = _923.y;
                                                    col.z = _923.z;
                                                }
                                                else
                                                {
                                                    bool _934 = all(equal(c, vec3(3.0, 0.0, 2.0)));
                                                    bool _942;
                                                    if (!_934)
                                                    {
                                                        _942 = all(equal(c, vec3(3.0, 0.0, 3.0)));
                                                    }
                                                    else
                                                    {
                                                        _942 = _934;
                                                    }
                                                    bool _950;
                                                    if (!_942)
                                                    {
                                                        _950 = all(equal(c, vec3(3.0, 2.0, 3.0)));
                                                    }
                                                    else
                                                    {
                                                        _950 = _942;
                                                    }
                                                    bool _958;
                                                    if (!_950)
                                                    {
                                                        _958 = all(equal(c, vec3(3.0, 1.0, 3.0)));
                                                    }
                                                    else
                                                    {
                                                        _958 = _950;
                                                    }
                                                    bool _966;
                                                    if (!_958)
                                                    {
                                                        _966 = all(equal(c, vec3(3.0, 1.0, 2.0)));
                                                    }
                                                    else
                                                    {
                                                        _966 = _958;
                                                    }
                                                    if (_966)
                                                    {
                                                        highp vec3 _971 = vec3(3.0, 1.0, 3.0) / vec3(divider);
                                                        col.x = _971.x;
                                                        col.y = _971.y;
                                                        col.z = _971.z;
                                                    }
                                                    else
                                                    {
                                                        if (c.x == 0.0)
                                                        {
                                                            highp vec2 _991 = (step(vec2(2.0), c.yz) * 2.0) / vec2(divider);
                                                            col.y = _991.x;
                                                            col.z = _991.y;
                                                        }
                                                        else
                                                        {
                                                            if (c.y == 0.0)
                                                            {
                                                                highp vec2 _1009 = (step(vec2(2.0), c.xz) * 2.0) / vec2(divider);
                                                                col.x = _1009.x;
                                                                col.z = _1009.y;
                                                            }
                                                            else
                                                            {
                                                                if (c.z == 0.0)
                                                                {
                                                                    highp vec2 _1027 = (step(vec2(2.0), c.xy) * 2.0) / vec2(divider);
                                                                    col.x = _1027.x;
                                                                    col.y = _1027.y;
                                                                }
                                                                else
                                                                {
                                                                    if (c.x == 3.0)
                                                                    {
                                                                        highp vec2 _1044 = step(vec2(1.0), c.yz) / vec2(divider);
                                                                        col.y = _1044.x;
                                                                        col.z = _1044.y;
                                                                    }
                                                                    else
                                                                    {
                                                                        if (c.y == 3.0)
                                                                        {
                                                                            highp vec2 _1061 = step(vec2(1.0), c.xz) / vec2(divider);
                                                                            col.x = _1061.x;
                                                                            col.z = _1061.y;
                                                                        }
                                                                        else
                                                                        {
                                                                            if (c.z == 3.0)
                                                                            {
                                                                                highp vec2 _1078 = step(vec2(1.0), c.xy) / vec2(divider);
                                                                                col.x = _1078.x;
                                                                                col.y = _1078.y;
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
    FragColor = textureAA(param);
    highp vec4 param_1 = FragColor;
    highp vec4 _1097 = ColorDepthReduction(param_1);
    FragColor = _1097;
    if (params.EGA_PALETTE == 1.0)
    {
        highp vec4 param_2 = FragColor;
        highp vec4 _1106 = EGAPalette(param_2);
        FragColor = _1106;
    }
}

