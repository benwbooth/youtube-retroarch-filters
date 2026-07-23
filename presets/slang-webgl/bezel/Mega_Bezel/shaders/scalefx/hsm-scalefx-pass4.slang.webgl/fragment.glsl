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
    highp vec4 scalefx_pass0Size;
    highp float HSM_SCALEFX_ON;
    highp float SFX_CLR;
    highp float SFX_SAA;
    highp float SFX_SCN;
    highp float SFX_RAA;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D refpass;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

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
    if (params.HSM_SCALEFX_ON < 0.5)
    {
        FragColor = texture(Source, vTexCoord);
        return;
    }
    highp vec4 E = texture(Source, vTexCoord);
    highp vec4 param = E;
    highp vec4 crn = loadCrn(param);
    highp vec4 param_1 = E;
    highp vec4 mid = loadMid(param_1);
    highp vec2 fp = floor(fract(vTexCoord * params.SourceSize.xy) * 3.0);
    highp float _97;
    if (fp.y == 0.0)
    {
        highp float _104;
        if (fp.x == 0.0)
        {
            _104 = crn.x;
        }
        else
        {
            highp float _114;
            if (fp.x == 1.0)
            {
                _114 = mid.x;
            }
            else
            {
                _114 = crn.y;
            }
            _104 = _114;
        }
        _97 = _104;
    }
    else
    {
        highp float _128;
        if (fp.y == 1.0)
        {
            highp float _134;
            if (fp.x == 0.0)
            {
                _134 = mid.w;
            }
            else
            {
                highp float _144;
                if (fp.x == 1.0)
                {
                    _144 = 0.0;
                }
                else
                {
                    _144 = mid.y;
                }
                _134 = _144;
            }
            _128 = _134;
        }
        else
        {
            highp float _156;
            if (fp.x == 0.0)
            {
                _156 = crn.w;
            }
            else
            {
                highp float _165;
                if (fp.x == 1.0)
                {
                    _165 = mid.z;
                }
                else
                {
                    _165 = crn.z;
                }
                _156 = _165;
            }
            _128 = _156;
        }
        _97 = _128;
    }
    highp float sp = _97;
    highp vec2 _181;
    if (sp == 0.0)
    {
        _181 = vec2(0.0);
    }
    else
    {
        highp vec2 _188;
        if (sp == 1.0)
        {
            _188 = vec2(-1.0, 0.0);
        }
        else
        {
            highp vec2 _197;
            if (sp == 2.0)
            {
                _197 = vec2(-2.0, 0.0);
            }
            else
            {
                highp vec2 _205;
                if (sp == 3.0)
                {
                    _205 = vec2(1.0, 0.0);
                }
                else
                {
                    highp vec2 _213;
                    if (sp == 4.0)
                    {
                        _213 = vec2(2.0, 0.0);
                    }
                    else
                    {
                        highp vec2 _221;
                        if (sp == 5.0)
                        {
                            _221 = vec2(0.0, -1.0);
                        }
                        else
                        {
                            highp vec2 _229;
                            if (sp == 6.0)
                            {
                                _229 = vec2(0.0, -2.0);
                            }
                            else
                            {
                                bvec2 _240 = bvec2(sp == 7.0);
                                _229 = vec2(_240.x ? vec2(0.0, 1.0).x : vec2(0.0, 2.0).x, _240.y ? vec2(0.0, 1.0).y : vec2(0.0, 2.0).y);
                            }
                            _221 = _229;
                        }
                        _213 = _221;
                    }
                    _205 = _213;
                }
                _197 = _205;
            }
            _188 = _197;
        }
        _181 = _188;
    }
    highp vec2 res = _181;
    FragColor = texture(refpass, vTexCoord + (res / params.SourceSize.xy));
}

