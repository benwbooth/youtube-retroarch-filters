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

uniform highp sampler2D BlueNoiseTexture;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 DitherPattern(inout highp vec4 col, highp vec2 coord)
{
    highp vec4 color = texelFetch(BlueNoiseTexture, ivec2(coord), 0);
    if (params.MONOCHROME == 1.0)
    {
        highp vec4 _54 = color;
        color.x = _54.xxx.x;
        color.y = _54.xxx.y;
        color.z = _54.xxx.z;
    }
    highp vec3 threshold = color.xyz;
    highp float multiplier = pow(2.0, 8.0 - params.COLOR_DEPTH) - 1.0;
    threshold -= vec3(0.5);
    threshold *= ((multiplier + params.DITHER_TUNE) / 255.0);
    highp vec4 _93 = col;
    highp vec3 _95 = _93.xyz + threshold;
    col.x = _95.x;
    col.y = _95.y;
    col.z = _95.z;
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
        highp float _128 = col.x;
        highp float _130 = col.y;
        highp float _133 = col.z;
        highp vec3 _138 = vec3((_128 + _130) + _133) / vec3(3.0);
        col.x = _138.x;
        col.y = _138.y;
        col.z = _138.z;
    }
    highp vec4 param = col;
    highp vec2 param_1 = ist + vec2(0.5);
    highp vec4 _151 = DitherPattern(param, param_1);
    col = _151;
    return col;
}

highp vec4 ColorDepthReduction(inout highp vec4 col)
{
    highp float divider = pow(2.0, params.COLOR_DEPTH) - 1.0;
    highp vec4 _161 = col;
    highp vec3 _163 = _161.xyz * divider;
    col.x = _163.x;
    col.y = _163.y;
    col.z = _163.z;
    highp vec4 _170 = col;
    highp vec4 _173 = col;
    highp vec3 _178 = floor(_170.xyz) + step(vec3(0.5), fract(_173.xyz));
    col.x = _178.x;
    col.y = _178.y;
    col.z = _178.z;
    highp vec4 _186 = col;
    highp vec3 _189 = _186.xyz / vec3(divider);
    col.x = _189.x;
    col.y = _189.y;
    col.z = _189.z;
    return col;
}

highp vec4 EGAPalette(inout highp vec4 col)
{
    highp float divider = 3.0;
    highp vec3 c = floor(col.xyz * divider) + step(vec3(0.5), fract(col.xyz * divider));
    bool _219 = all(equal(c, vec3(0.0)));
    bool _227;
    if (!_219)
    {
        _227 = all(equal(c, vec3(1.0)));
    }
    else
    {
        _227 = _219;
    }
    bool _235;
    if (!_227)
    {
        _235 = all(equal(c, vec3(2.0)));
    }
    else
    {
        _235 = _227;
    }
    bool _243;
    if (!_235)
    {
        _243 = all(equal(c, vec3(3.0)));
    }
    else
    {
        _243 = _235;
    }
    bool _251;
    if (!_243)
    {
        _251 = all(equal(c, vec3(2.0, 1.0, 0.0)));
    }
    else
    {
        _251 = _243;
    }
    if (_251)
    {
        highp vec4 _254 = col;
        col.x = _254.xyz.x;
        col.y = _254.xyz.y;
        col.z = _254.xyz.z;
    }
    else
    {
        bool _266 = all(equal(c, vec3(0.0, 3.0, 0.0)));
        bool _274;
        if (!_266)
        {
            _274 = all(equal(c, vec3(0.0, 3.0, 2.0)));
        }
        else
        {
            _274 = _266;
        }
        bool _282;
        if (!_274)
        {
            _282 = all(equal(c, vec3(2.0, 3.0, 0.0)));
        }
        else
        {
            _282 = _274;
        }
        bool _290;
        if (!_282)
        {
            _290 = all(equal(c, vec3(0.0, 3.0, 1.0)));
        }
        else
        {
            _290 = _282;
        }
        bool _298;
        if (!_290)
        {
            _298 = all(equal(c, vec3(1.0, 3.0, 1.0)));
        }
        else
        {
            _298 = _290;
        }
        bool _306;
        if (!_298)
        {
            _306 = all(equal(c, vec3(1.0, 3.0, 0.0)));
        }
        else
        {
            _306 = _298;
        }
        bool _314;
        if (!_306)
        {
            _314 = all(equal(c, vec3(2.0, 3.0, 1.0)));
        }
        else
        {
            _314 = _306;
        }
        bool _322;
        if (!_314)
        {
            _322 = all(equal(c, vec3(2.0, 3.0, 2.0)));
        }
        else
        {
            _322 = _314;
        }
        if (_322)
        {
            highp vec3 _327 = vec3(1.0, 3.0, 1.0) / vec3(divider);
            col.x = _327.x;
            col.y = _327.y;
            col.z = _327.z;
        }
        else
        {
            bool _338 = all(equal(c, vec3(0.0, 2.0, 0.0)));
            bool _346;
            if (!_338)
            {
                _346 = all(equal(c, vec3(0.0, 2.0, 1.0)));
            }
            else
            {
                _346 = _338;
            }
            bool _354;
            if (!_346)
            {
                _354 = all(equal(c, vec3(0.0, 1.0, 0.0)));
            }
            else
            {
                _354 = _346;
            }
            bool _362;
            if (!_354)
            {
                _362 = all(equal(c, vec3(0.0, 1.0, 1.0)));
            }
            else
            {
                _362 = _354;
            }
            bool _370;
            if (!_362)
            {
                _370 = all(equal(c, vec3(1.0, 2.0, 1.0)));
            }
            else
            {
                _370 = _362;
            }
            bool _378;
            if (!_370)
            {
                _378 = all(equal(c, vec3(1.0, 2.0, 0.0)));
            }
            else
            {
                _378 = _370;
            }
            bool _385;
            if (!_378)
            {
                _385 = all(equal(c, vec3(0.0, 1.0, 1.0)));
            }
            else
            {
                _385 = _378;
            }
            if (_385)
            {
                highp vec3 _390 = vec3(0.0, 2.0, 0.0) / vec3(divider);
                col.x = _390.x;
                col.y = _390.y;
                col.z = _390.z;
            }
            else
            {
                bool _401 = all(equal(c, vec3(3.0, 0.0, 0.0)));
                bool _409;
                if (!_401)
                {
                    _409 = all(equal(c, vec3(3.0, 0.0, 1.0)));
                }
                else
                {
                    _409 = _401;
                }
                bool _417;
                if (!_409)
                {
                    _417 = all(equal(c, vec3(3.0, 1.0, 0.0)));
                }
                else
                {
                    _417 = _409;
                }
                bool _425;
                if (!_417)
                {
                    _425 = all(equal(c, vec3(3.0, 1.0, 1.0)));
                }
                else
                {
                    _425 = _417;
                }
                if (_425)
                {
                    highp vec3 _430 = vec3(3.0, 1.0, 1.0) / vec3(divider);
                    col.x = _430.x;
                    col.y = _430.y;
                    col.z = _430.z;
                }
                else
                {
                    bool _441 = all(equal(c, vec3(2.0, 0.0, 0.0)));
                    bool _449;
                    if (!_441)
                    {
                        _449 = all(equal(c, vec3(2.0, 0.0, 1.0)));
                    }
                    else
                    {
                        _449 = _441;
                    }
                    bool _457;
                    if (!_449)
                    {
                        _457 = all(equal(c, vec3(1.0, 0.0, 0.0)));
                    }
                    else
                    {
                        _457 = _449;
                    }
                    if (_457)
                    {
                        highp vec3 _462 = vec3(2.0, 0.0, 0.0) / vec3(divider);
                        col.x = _462.x;
                        col.y = _462.y;
                        col.z = _462.z;
                    }
                    else
                    {
                        bool _473 = all(equal(c, vec3(0.0, 3.0, 3.0)));
                        bool _481;
                        if (!_473)
                        {
                            _481 = all(equal(c, vec3(1.0, 3.0, 3.0)));
                        }
                        else
                        {
                            _481 = _473;
                        }
                        bool _489;
                        if (!_481)
                        {
                            _489 = all(equal(c, vec3(2.0, 3.0, 3.0)));
                        }
                        else
                        {
                            _489 = _481;
                        }
                        if (_489)
                        {
                            highp vec3 _494 = vec3(1.0, 3.0, 3.0) / vec3(divider);
                            col.x = _494.x;
                            col.y = _494.y;
                            col.z = _494.z;
                        }
                        else
                        {
                            bool _505 = all(equal(c, vec3(0.0, 2.0, 2.0)));
                            bool _513;
                            if (!_505)
                            {
                                _513 = all(equal(c, vec3(1.0, 2.0, 2.0)));
                            }
                            else
                            {
                                _513 = _505;
                            }
                            if (_513)
                            {
                                highp vec3 _518 = vec3(0.0, 2.0, 2.0) / vec3(divider);
                                col.x = _518.x;
                                col.y = _518.y;
                                col.z = _518.z;
                            }
                            else
                            {
                                bool _529 = all(equal(c, vec3(0.0, 2.0, 3.0)));
                                bool _537;
                                if (!_529)
                                {
                                    _537 = all(equal(c, vec3(1.0, 2.0, 3.0)));
                                }
                                else
                                {
                                    _537 = _529;
                                }
                                bool _545;
                                if (!_537)
                                {
                                    _545 = all(equal(c, vec3(0.0, 0.0, 3.0)));
                                }
                                else
                                {
                                    _545 = _537;
                                }
                                if (_545)
                                {
                                    highp vec3 _551 = vec3(1.0, 1.0, 3.0) / vec3(divider);
                                    col.x = _551.x;
                                    col.y = _551.y;
                                    col.z = _551.z;
                                }
                                else
                                {
                                    bool _562 = all(equal(c, vec3(0.0, 0.0, 2.0)));
                                    bool _570;
                                    if (!_562)
                                    {
                                        _570 = all(equal(c, vec3(0.0, 0.0, 1.0)));
                                    }
                                    else
                                    {
                                        _570 = _562;
                                    }
                                    bool _578;
                                    if (!_570)
                                    {
                                        _578 = all(equal(c, vec3(0.0, 1.0, 2.0)));
                                    }
                                    else
                                    {
                                        _578 = _570;
                                    }
                                    bool _585;
                                    if (!_578)
                                    {
                                        _585 = all(equal(c, vec3(1.0, 1.0, 3.0)));
                                    }
                                    else
                                    {
                                        _585 = _578;
                                    }
                                    bool _593;
                                    if (!_585)
                                    {
                                        _593 = all(equal(c, vec3(0.0, 1.0, 3.0)));
                                    }
                                    else
                                    {
                                        _593 = _585;
                                    }
                                    if (_593)
                                    {
                                        highp vec3 _598 = vec3(0.0, 0.0, 2.0) / vec3(divider);
                                        col.x = _598.x;
                                        col.y = _598.y;
                                        col.z = _598.z;
                                    }
                                    else
                                    {
                                        bool _608 = all(equal(c, vec3(2.0, 1.0, 0.0)));
                                        bool _616;
                                        if (!_608)
                                        {
                                            _616 = all(equal(c, vec3(2.0, 1.0, 1.0)));
                                        }
                                        else
                                        {
                                            _616 = _608;
                                        }
                                        bool _624;
                                        if (!_616)
                                        {
                                            _624 = all(equal(c, vec3(1.0, 1.0, 0.0)));
                                        }
                                        else
                                        {
                                            _624 = _616;
                                        }
                                        if (_624)
                                        {
                                            highp vec3 _629 = vec3(2.0, 1.0, 0.0) / vec3(divider);
                                            col.x = _629.x;
                                            col.y = _629.y;
                                            col.z = _629.z;
                                        }
                                        else
                                        {
                                            bool _640 = all(equal(c, vec3(3.0, 3.0, 0.0)));
                                            bool _648;
                                            if (!_640)
                                            {
                                                _648 = all(equal(c, vec3(3.0, 3.0, 1.0)));
                                            }
                                            else
                                            {
                                                _648 = _640;
                                            }
                                            bool _656;
                                            if (!_648)
                                            {
                                                _656 = all(equal(c, vec3(3.0, 3.0, 2.0)));
                                            }
                                            else
                                            {
                                                _656 = _648;
                                            }
                                            bool _664;
                                            if (!_656)
                                            {
                                                _664 = all(equal(c, vec3(2.0, 2.0, 0.0)));
                                            }
                                            else
                                            {
                                                _664 = _656;
                                            }
                                            bool _672;
                                            if (!_664)
                                            {
                                                _672 = all(equal(c, vec3(2.0, 2.0, 1.0)));
                                            }
                                            else
                                            {
                                                _672 = _664;
                                            }
                                            if (_672)
                                            {
                                                highp vec3 _677 = vec3(3.0, 3.0, 1.0) / vec3(divider);
                                                col.x = _677.x;
                                                col.y = _677.y;
                                                col.z = _677.z;
                                            }
                                            else
                                            {
                                                bool _688 = all(equal(c, vec3(2.0, 0.0, 2.0)));
                                                bool _696;
                                                if (!_688)
                                                {
                                                    _696 = all(equal(c, vec3(2.0, 0.0, 3.0)));
                                                }
                                                else
                                                {
                                                    _696 = _688;
                                                }
                                                bool _704;
                                                if (!_696)
                                                {
                                                    _704 = all(equal(c, vec3(2.0, 1.0, 2.0)));
                                                }
                                                else
                                                {
                                                    _704 = _696;
                                                }
                                                bool _712;
                                                if (!_704)
                                                {
                                                    _712 = all(equal(c, vec3(2.0, 1.0, 3.0)));
                                                }
                                                else
                                                {
                                                    _712 = _704;
                                                }
                                                if (_712)
                                                {
                                                    highp vec3 _717 = vec3(2.0, 0.0, 2.0) / vec3(divider);
                                                    col.x = _717.x;
                                                    col.y = _717.y;
                                                    col.z = _717.z;
                                                }
                                                else
                                                {
                                                    bool _728 = all(equal(c, vec3(3.0, 0.0, 2.0)));
                                                    bool _736;
                                                    if (!_728)
                                                    {
                                                        _736 = all(equal(c, vec3(3.0, 0.0, 3.0)));
                                                    }
                                                    else
                                                    {
                                                        _736 = _728;
                                                    }
                                                    bool _744;
                                                    if (!_736)
                                                    {
                                                        _744 = all(equal(c, vec3(3.0, 2.0, 3.0)));
                                                    }
                                                    else
                                                    {
                                                        _744 = _736;
                                                    }
                                                    bool _752;
                                                    if (!_744)
                                                    {
                                                        _752 = all(equal(c, vec3(3.0, 1.0, 3.0)));
                                                    }
                                                    else
                                                    {
                                                        _752 = _744;
                                                    }
                                                    bool _760;
                                                    if (!_752)
                                                    {
                                                        _760 = all(equal(c, vec3(3.0, 1.0, 2.0)));
                                                    }
                                                    else
                                                    {
                                                        _760 = _752;
                                                    }
                                                    if (_760)
                                                    {
                                                        highp vec3 _765 = vec3(3.0, 1.0, 3.0) / vec3(divider);
                                                        col.x = _765.x;
                                                        col.y = _765.y;
                                                        col.z = _765.z;
                                                    }
                                                    else
                                                    {
                                                        if (c.x == 0.0)
                                                        {
                                                            highp vec2 _785 = (step(vec2(2.0), c.yz) * 2.0) / vec2(divider);
                                                            col.y = _785.x;
                                                            col.z = _785.y;
                                                        }
                                                        else
                                                        {
                                                            if (c.y == 0.0)
                                                            {
                                                                highp vec2 _803 = (step(vec2(2.0), c.xz) * 2.0) / vec2(divider);
                                                                col.x = _803.x;
                                                                col.z = _803.y;
                                                            }
                                                            else
                                                            {
                                                                if (c.z == 0.0)
                                                                {
                                                                    highp vec2 _821 = (step(vec2(2.0), c.xy) * 2.0) / vec2(divider);
                                                                    col.x = _821.x;
                                                                    col.y = _821.y;
                                                                }
                                                                else
                                                                {
                                                                    if (c.x == 3.0)
                                                                    {
                                                                        highp vec2 _838 = step(vec2(1.0), c.yz) / vec2(divider);
                                                                        col.y = _838.x;
                                                                        col.z = _838.y;
                                                                    }
                                                                    else
                                                                    {
                                                                        if (c.y == 3.0)
                                                                        {
                                                                            highp vec2 _855 = step(vec2(1.0), c.xz) / vec2(divider);
                                                                            col.x = _855.x;
                                                                            col.z = _855.y;
                                                                        }
                                                                        else
                                                                        {
                                                                            if (c.z == 3.0)
                                                                            {
                                                                                highp vec2 _872 = step(vec2(1.0), c.xy) / vec2(divider);
                                                                                col.x = _872.x;
                                                                                col.y = _872.y;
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
    highp vec4 _891 = ColorDepthReduction(param_1);
    FragColor = _891;
    if (params.EGA_PALETTE == 1.0)
    {
        highp vec4 param_2 = FragColor;
        highp vec4 _900 = EGAPalette(param_2);
        FragColor = _900;
    }
}

