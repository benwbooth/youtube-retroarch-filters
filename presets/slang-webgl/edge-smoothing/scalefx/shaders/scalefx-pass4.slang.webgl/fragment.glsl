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
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D refpass;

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
    highp vec2 fp = floor(fract(vTexCoord * params.SourceSize.xy) * 3.0);
    highp float _84;
    if (fp.y == 0.0)
    {
        highp float _91;
        if (fp.x == 0.0)
        {
            _91 = crn.x;
        }
        else
        {
            highp float _101;
            if (fp.x == 1.0)
            {
                _101 = mid.x;
            }
            else
            {
                _101 = crn.y;
            }
            _91 = _101;
        }
        _84 = _91;
    }
    else
    {
        highp float _115;
        if (fp.y == 1.0)
        {
            highp float _121;
            if (fp.x == 0.0)
            {
                _121 = mid.w;
            }
            else
            {
                highp float _131;
                if (fp.x == 1.0)
                {
                    _131 = 0.0;
                }
                else
                {
                    _131 = mid.y;
                }
                _121 = _131;
            }
            _115 = _121;
        }
        else
        {
            highp float _143;
            if (fp.x == 0.0)
            {
                _143 = crn.w;
            }
            else
            {
                highp float _152;
                if (fp.x == 1.0)
                {
                    _152 = mid.z;
                }
                else
                {
                    _152 = crn.z;
                }
                _143 = _152;
            }
            _115 = _143;
        }
        _84 = _115;
    }
    highp float sp = _84;
    highp vec2 _168;
    if (sp == 0.0)
    {
        _168 = vec2(0.0);
    }
    else
    {
        highp vec2 _175;
        if (sp == 1.0)
        {
            _175 = vec2(-1.0, 0.0);
        }
        else
        {
            highp vec2 _184;
            if (sp == 2.0)
            {
                _184 = vec2(-2.0, 0.0);
            }
            else
            {
                highp vec2 _192;
                if (sp == 3.0)
                {
                    _192 = vec2(1.0, 0.0);
                }
                else
                {
                    highp vec2 _200;
                    if (sp == 4.0)
                    {
                        _200 = vec2(2.0, 0.0);
                    }
                    else
                    {
                        highp vec2 _208;
                        if (sp == 5.0)
                        {
                            _208 = vec2(0.0, -1.0);
                        }
                        else
                        {
                            highp vec2 _216;
                            if (sp == 6.0)
                            {
                                _216 = vec2(0.0, -2.0);
                            }
                            else
                            {
                                bvec2 _227 = bvec2(sp == 7.0);
                                _216 = vec2(_227.x ? vec2(0.0, 1.0).x : vec2(0.0, 2.0).x, _227.y ? vec2(0.0, 1.0).y : vec2(0.0, 2.0).y);
                            }
                            _208 = _216;
                        }
                        _200 = _208;
                    }
                    _192 = _200;
                }
                _184 = _192;
            }
            _175 = _184;
        }
        _168 = _175;
    }
    highp vec2 res = _168;
    FragColor = texture(refpass, vTexCoord + (res / params.SourceSize.xy));
}

