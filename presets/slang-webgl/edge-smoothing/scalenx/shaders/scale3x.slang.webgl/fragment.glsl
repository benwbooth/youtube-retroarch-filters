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

in highp vec2 texCoord;
in highp vec4 t1;
in highp vec4 t2;
in highp vec4 t3;
layout(location = 0) out highp vec4 FragColor;

bool eq(highp vec3 A, highp vec3 B)
{
    return all(equal(A, B));
}

bool neq(highp vec3 A, highp vec3 B)
{
    return any(notEqual(A, B));
}

void main()
{
    highp vec2 fp = floor(fract(texCoord * params.SourceSize.xy) * 3.0);
    highp vec3 A = texture(Source, t1.xw).xyz;
    highp vec3 B = texture(Source, t1.yw).xyz;
    highp vec3 C = texture(Source, t1.zw).xyz;
    highp vec3 D = texture(Source, t2.xw).xyz;
    highp vec3 E = texture(Source, t2.yw).xyz;
    highp vec3 F = texture(Source, t2.zw).xyz;
    highp vec3 G = texture(Source, t3.xw).xyz;
    highp vec3 H = texture(Source, t3.yw).xyz;
    highp vec3 I = texture(Source, t3.zw).xyz;
    highp vec3 param = B;
    highp vec3 param_1 = D;
    bool eqBD = eq(param, param_1);
    highp vec3 param_2 = B;
    highp vec3 param_3 = F;
    bool eqBF = eq(param_2, param_3);
    highp vec3 param_4 = H;
    highp vec3 param_5 = D;
    bool eqHD = eq(param_4, param_5);
    highp vec3 param_6 = H;
    highp vec3 param_7 = F;
    bool eqHF = eq(param_6, param_7);
    highp vec3 param_8 = E;
    highp vec3 param_9 = A;
    bool neqEA = neq(param_8, param_9);
    highp vec3 param_10 = E;
    highp vec3 param_11 = C;
    bool neqEC = neq(param_10, param_11);
    highp vec3 param_12 = E;
    highp vec3 param_13 = G;
    bool neqEG = neq(param_12, param_13);
    highp vec3 param_14 = E;
    highp vec3 param_15 = I;
    bool neqEI = neq(param_14, param_15);
    bvec3 _169 = bvec3(eqBD);
    highp vec3 E0 = vec3(_169.x ? B.x : E.x, _169.y ? B.y : E.y, _169.z ? B.z : E.z);
    bool _174 = eqBD && neqEC;
    bool _181;
    if (!_174)
    {
        _181 = eqBF && neqEA;
    }
    else
    {
        _181 = _174;
    }
    bvec3 _184 = bvec3(_181);
    highp vec3 E1 = vec3(_184.x ? B.x : E.x, _184.y ? B.y : E.y, _184.z ? B.z : E.z);
    bvec3 _190 = bvec3(eqBF);
    highp vec3 E2 = vec3(_190.x ? B.x : E.x, _190.y ? B.y : E.y, _190.z ? B.z : E.z);
    bool _195 = eqBD && neqEG;
    bool _202;
    if (!_195)
    {
        _202 = eqHD && neqEA;
    }
    else
    {
        _202 = _195;
    }
    bvec3 _205 = bvec3(_202);
    highp vec3 E3 = vec3(_205.x ? D.x : E.x, _205.y ? D.y : E.y, _205.z ? D.z : E.z);
    bool _210 = eqBF && neqEI;
    bool _217;
    if (!_210)
    {
        _217 = eqHF && neqEC;
    }
    else
    {
        _217 = _210;
    }
    bvec3 _220 = bvec3(_217);
    highp vec3 E5 = vec3(_220.x ? F.x : E.x, _220.y ? F.y : E.y, _220.z ? F.z : E.z);
    bvec3 _226 = bvec3(eqHD);
    highp vec3 E6 = vec3(_226.x ? H.x : E.x, _226.y ? H.y : E.y, _226.z ? H.z : E.z);
    bool _231 = eqHD && neqEI;
    bool _238;
    if (!_231)
    {
        _238 = eqHF && neqEG;
    }
    else
    {
        _238 = _231;
    }
    bvec3 _241 = bvec3(_238);
    highp vec3 E7 = vec3(_241.x ? H.x : E.x, _241.y ? H.y : E.y, _241.z ? H.z : E.z);
    bvec3 _247 = bvec3(eqHF);
    highp vec3 E8 = vec3(_247.x ? H.x : E.x, _247.y ? H.y : E.y, _247.z ? H.z : E.z);
    highp vec3 param_16 = B;
    highp vec3 param_17 = H;
    bool _255 = neq(param_16, param_17);
    bool _263;
    if (_255)
    {
        highp vec3 param_18 = D;
        highp vec3 param_19 = F;
        _263 = neq(param_18, param_19);
    }
    else
    {
        _263 = _255;
    }
    highp vec3 _264;
    if (_263)
    {
        highp vec3 _273;
        if (fp.y == 0.0)
        {
            highp vec3 _280;
            if (fp.x == 0.0)
            {
                _280 = E0;
            }
            else
            {
                bvec3 _291 = bvec3(fp.x == 1.0);
                _280 = vec3(_291.x ? E1.x : E2.x, _291.y ? E1.y : E2.y, _291.z ? E1.z : E2.z);
            }
            _273 = _280;
        }
        else
        {
            highp vec3 _298;
            if (fp.y == 1.0)
            {
                highp vec3 _304;
                if (fp.x == 0.0)
                {
                    _304 = E3;
                }
                else
                {
                    bvec3 _314 = bvec3(fp.x == 1.0);
                    _304 = vec3(_314.x ? E.x : E5.x, _314.y ? E.y : E5.y, _314.z ? E.z : E5.z);
                }
                _298 = _304;
            }
            else
            {
                highp vec3 _321;
                if (fp.x == 0.0)
                {
                    _321 = E6;
                }
                else
                {
                    bvec3 _331 = bvec3(fp.x == 1.0);
                    _321 = vec3(_331.x ? E7.x : E8.x, _331.y ? E7.y : E8.y, _331.z ? E7.z : E8.z);
                }
                _298 = _321;
            }
            _273 = _298;
        }
        _264 = _273;
    }
    else
    {
        _264 = E;
    }
    FragColor = vec4(_264, 1.0);
}

