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
    highp float EQ_THRESH2;
    highp float DIFF_THRESH2;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec4 t1;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp vec3 df3(highp vec3 c1, highp vec3 c2)
{
    return abs(c1 - c2);
}

bvec3 eq3(highp vec3 A, highp vec3 B)
{
    highp vec3 param = A;
    highp vec3 param_1 = B;
    return lessThanEqual(df3(param, param_1), vec3(params.EQ_THRESH2));
}

void main()
{
    highp vec3 B = texture(Source, t1.xy).xyz;
    highp vec3 E = texture(Source, t1.xz).xyz;
    highp vec3 H = texture(Source, t1.xw).xyz;
    highp vec3 param = B;
    highp vec3 param_1 = H;
    bvec3 test1 = eq3(param, param_1);
    highp vec3 param_2 = B;
    highp vec3 param_3 = E;
    bvec3 test2 = eq3(param_2, param_3);
    highp vec3 param_4 = E;
    highp vec3 param_5 = H;
    bvec3 test3 = eq3(param_4, param_5);
    highp vec3 param_6 = E;
    highp vec3 param_7 = H;
    bvec3 test4 = lessThanEqual(df3(param_6, param_7), vec3(params.DIFF_THRESH2, params.DIFF_THRESH2, params.DIFF_THRESH2));
    highp vec3 param_8 = B;
    highp vec3 param_9 = E;
    bvec3 test5 = lessThanEqual(df3(param_8, param_9), vec3(params.DIFF_THRESH2, params.DIFF_THRESH2, params.DIFF_THRESH2));
    bool _124 = all(equal(test1, bvec3(false)));
    bool _147;
    if (_124)
    {
        bool _135 = all(equal(test4, bvec3(true))) && all(equal(test2, bvec3(true)));
        bool _146;
        if (!_135)
        {
            _146 = all(equal(test5, bvec3(true))) && all(equal(test3, bvec3(true)));
        }
        else
        {
            _146 = _135;
        }
        _147 = _146;
    }
    else
    {
        _147 = _124;
    }
    highp vec3 _148;
    if (_147)
    {
        _148 = (B + H) * 0.5;
    }
    else
    {
        _148 = E;
    }
    highp vec3 res = _148;
    FragColor = vec4(res, 1.0);
}

