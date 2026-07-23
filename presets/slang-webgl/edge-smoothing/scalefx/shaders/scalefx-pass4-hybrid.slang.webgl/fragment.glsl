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
    highp float SFX_RAA;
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

highp vec3 res2x(highp vec3 pre2, highp vec3 pre1, highp vec3 px, highp vec3 pos1, highp vec3 pos2)
{
    highp mat4x3 pre = mat4x3(vec3(pre2), vec3(pre1), vec3(px), vec3(pos1));
    highp mat4x3 pos = mat4x3(vec3(pre1), vec3(px), vec3(pos1), vec3(pos2));
    highp mat4x3 df = mat4x3(pos[0] - pre[0], pos[1] - pre[1], pos[2] - pre[2], pos[3] - pre[3]);
    highp vec3 m = mix(px, vec3(1.0) - px, step(px, vec3(0.5)));
    m = min(m, min(abs(df[1]), abs(df[2]))) * params.SFX_RAA;
    highp vec3 t = (((df[1] + df[2]) * 7.0) - ((df[0] + df[3]) * 3.0)) / vec3(16.0);
    t = clamp(t, -m, m);
    return t;
}

void main()
{
    highp vec4 E = texture(Source, vTexCoord);
    highp vec2 fc = fract(vTexCoord * params.SourceSize.xy);
    highp vec2 fp = floor(fc * 3.0);
    highp vec4 hn = texture(Source, vTexCoord + (vec2(fp.x - 1.0, 0.0) / params.SourceSize.xy));
    highp vec4 vn = texture(Source, vTexCoord + (vec2(0.0, fp.y - 1.0) / params.SourceSize.xy));
    highp vec4 param = E;
    highp vec4 crn = loadCrn(param);
    highp vec4 param_1 = hn;
    highp vec4 hc = loadCrn(param_1);
    highp vec4 param_2 = vn;
    highp vec4 vc = loadCrn(param_2);
    highp vec4 param_3 = E;
    highp vec4 mid = loadMid(param_3);
    highp vec4 param_4 = hn;
    highp vec4 hm = loadMid(param_4);
    highp vec4 param_5 = vn;
    highp vec4 vm = loadMid(param_5);
    highp vec3 _253;
    if (fp.y == 0.0)
    {
        highp vec3 _259;
        if (fp.x == 0.0)
        {
            _259 = vec3(crn.x, hc.y, vc.w);
        }
        else
        {
            highp vec3 _274;
            if (fp.x == 1.0)
            {
                _274 = vec3(mid.x, 0.0, vm.z);
            }
            else
            {
                _274 = vec3(crn.y, hc.x, vc.z);
            }
            _259 = _274;
        }
        _253 = _259;
    }
    else
    {
        highp vec3 _297;
        if (fp.y == 1.0)
        {
            highp vec3 _303;
            if (fp.x == 0.0)
            {
                _303 = vec3(mid.w, hm.y, 0.0);
            }
            else
            {
                highp vec3 _315;
                if (fp.x == 1.0)
                {
                    _315 = vec3(0.0);
                }
                else
                {
                    _315 = vec3(mid.y, hm.w, 0.0);
                }
                _303 = _315;
            }
            _297 = _303;
        }
        else
        {
            highp vec3 _331;
            if (fp.x == 0.0)
            {
                _331 = vec3(crn.w, hc.z, vc.x);
            }
            else
            {
                highp vec3 _345;
                if (fp.x == 1.0)
                {
                    _345 = vec3(mid.z, 0.0, vm.x);
                }
                else
                {
                    _345 = vec3(crn.z, hc.w, vc.y);
                }
                _331 = _345;
            }
            _297 = _331;
        }
        _253 = _297;
    }
    highp vec3 res = _253;
    highp vec3 E0 = textureOffset(refpass, vTexCoord, ivec2(0)).xyz;
    highp vec3 B0 = textureOffset(refpass, vTexCoord, ivec2(0, -1)).xyz;
    highp vec3 B1 = textureOffset(refpass, vTexCoord, ivec2(0, -2)).xyz;
    highp vec3 H0 = textureOffset(refpass, vTexCoord, ivec2(0, 1)).xyz;
    highp vec3 H1 = textureOffset(refpass, vTexCoord, ivec2(0, 2)).xyz;
    highp vec3 D0 = textureOffset(refpass, vTexCoord, ivec2(-1, 0)).xyz;
    highp vec3 D1 = textureOffset(refpass, vTexCoord, ivec2(-2, 0)).xyz;
    highp vec3 F0 = textureOffset(refpass, vTexCoord, ivec2(1, 0)).xyz;
    highp vec3 F1 = textureOffset(refpass, vTexCoord, ivec2(2, 0)).xyz;
    highp vec3 _427;
    if (res.x == 1.0)
    {
        _427 = D0;
    }
    else
    {
        highp vec3 _436;
        if (res.x == 2.0)
        {
            _436 = D1;
        }
        else
        {
            highp vec3 _444;
            if (res.x == 3.0)
            {
                _444 = F0;
            }
            else
            {
                highp vec3 _453;
                if (res.x == 4.0)
                {
                    _453 = F1;
                }
                else
                {
                    highp vec3 _462;
                    if (res.x == 5.0)
                    {
                        _462 = B0;
                    }
                    else
                    {
                        highp vec3 _471;
                        if (res.x == 6.0)
                        {
                            _471 = B1;
                        }
                        else
                        {
                            bvec3 _482 = bvec3(res.x == 7.0);
                            _471 = vec3(_482.x ? H0.x : H1.x, _482.y ? H0.y : H1.y, _482.z ? H0.z : H1.z);
                        }
                        _462 = _471;
                    }
                    _453 = _462;
                }
                _444 = _453;
            }
            _436 = _444;
        }
        _427 = _436;
    }
    highp vec3 sfx = _427;
    highp vec2 w = (fc * 2.0) - vec2(1.0);
    highp float _498;
    if (res.y == 0.0)
    {
        _498 = w.x;
    }
    else
    {
        _498 = 0.0;
    }
    w.x = _498;
    highp float _509;
    if (res.z == 0.0)
    {
        _509 = w.y;
    }
    else
    {
        _509 = 0.0;
    }
    w.y = _509;
    highp vec3 param_6 = D1;
    highp vec3 param_7 = D0;
    highp vec3 param_8 = E0;
    highp vec3 param_9 = F0;
    highp vec3 param_10 = F1;
    highp vec3 t1 = res2x(param_6, param_7, param_8, param_9, param_10);
    highp vec3 param_11 = B1;
    highp vec3 param_12 = B0;
    highp vec3 param_13 = E0;
    highp vec3 param_14 = H0;
    highp vec3 param_15 = H1;
    highp vec3 t2 = res2x(param_11, param_12, param_13, param_14, param_15);
    highp vec3 a = min(min(min(min(B0, D0), E0), F0), H0);
    highp vec3 b = max(max(max(max(B0, D0), E0), F0), H0);
    highp vec3 raa = clamp((E0 + (t1 * w.x)) + (t2 * w.y), a, b);
    bvec3 _583 = bvec3(res.x != 0.0);
    FragColor = vec4(vec3(_583.x ? sfx.x : raa.x, _583.y ? sfx.y : raa.y, _583.z ? sfx.z : raa.z), 0.0);
}

