#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
};

uniform UBO _65;

uniform highp sampler2D Source;
uniform highp sampler2D scalefx_old_refpass;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 loadCrn(highp vec4 x)
{
    return floor(mod((x * 80.0) + vec4(0.5), vec4(9.0)));
}

highp vec4 loadMid(highp vec4 x)
{
    return floor(mod((x * 8.88888835906982421875) + vec4(0.05555500090122222900390625), vec4(9.0)));
}

void main()
{
    highp vec4 E = texture(Source, vTexCoord);
    highp vec4 param = E;
    highp vec4 crn = loadCrn(param);
    highp vec4 param_1 = E;
    highp vec4 mid = loadMid(param_1);
    highp vec2 fp = floor(fract(vTexCoord * _65.SourceSize.xy) * 3.0);
    highp float _85;
    if (fp.y == 0.0)
    {
        highp float _92;
        if (fp.x == 0.0)
        {
            _92 = crn.x;
        }
        else
        {
            highp float _102;
            if (fp.x == 1.0)
            {
                _102 = mid.x;
            }
            else
            {
                _102 = crn.y;
            }
            _92 = _102;
        }
        _85 = _92;
    }
    else
    {
        highp float _116;
        if (fp.y == 1.0)
        {
            highp float _122;
            if (fp.x == 0.0)
            {
                _122 = mid.w;
            }
            else
            {
                highp float _132;
                if (fp.x == 1.0)
                {
                    _132 = 0.0;
                }
                else
                {
                    _132 = mid.y;
                }
                _122 = _132;
            }
            _116 = _122;
        }
        else
        {
            highp float _144;
            if (fp.x == 0.0)
            {
                _144 = crn.w;
            }
            else
            {
                highp float _153;
                if (fp.x == 1.0)
                {
                    _153 = mid.z;
                }
                else
                {
                    _153 = crn.z;
                }
                _144 = _153;
            }
            _116 = _144;
        }
        _85 = _116;
    }
    highp float sp = _85;
    highp vec2 _169;
    if (sp == 0.0)
    {
        _169 = vec2(0.0);
    }
    else
    {
        highp vec2 _176;
        if (sp == 1.0)
        {
            _176 = vec2(-1.0, 0.0);
        }
        else
        {
            highp vec2 _185;
            if (sp == 2.0)
            {
                _185 = vec2(-2.0, 0.0);
            }
            else
            {
                highp vec2 _193;
                if (sp == 3.0)
                {
                    _193 = vec2(1.0, 0.0);
                }
                else
                {
                    highp vec2 _201;
                    if (sp == 4.0)
                    {
                        _201 = vec2(2.0, 0.0);
                    }
                    else
                    {
                        highp vec2 _209;
                        if (sp == 5.0)
                        {
                            _209 = vec2(0.0, -1.0);
                        }
                        else
                        {
                            highp vec2 _217;
                            if (sp == 6.0)
                            {
                                _217 = vec2(0.0, -2.0);
                            }
                            else
                            {
                                bvec2 _228 = bvec2(sp == 7.0);
                                _217 = vec2(_228.x ? vec2(0.0, 1.0).x : vec2(0.0, 2.0).x, _228.y ? vec2(0.0, 1.0).y : vec2(0.0, 2.0).y);
                            }
                            _209 = _217;
                        }
                        _201 = _209;
                    }
                    _193 = _201;
                }
                _185 = _193;
            }
            _176 = _185;
        }
        _169 = _176;
    }
    highp vec2 res = _169;
    FragColor = texture(scalefx_old_refpass, vTexCoord + ((vec2(1.0) / _65.SourceSize.xy) * res));
}

