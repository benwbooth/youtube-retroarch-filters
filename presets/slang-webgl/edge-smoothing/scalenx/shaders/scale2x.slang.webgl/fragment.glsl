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
    highp vec2 fp = floor(fract(texCoord * params.SourceSize.xy) * 2.0);
    highp vec3 B = texture(Source, t1.xy).xyz;
    highp vec3 D = texture(Source, t1.zw).xyz;
    highp vec3 E = texture(Source, texCoord).xyz;
    highp vec3 F = texture(Source, t2.xy).xyz;
    highp vec3 H = texture(Source, t2.zw).xyz;
    highp vec3 param = B;
    highp vec3 param_1 = D;
    bvec3 _98 = bvec3(eq(param, param_1));
    highp vec3 E0 = vec3(_98.x ? B.x : E.x, _98.y ? B.y : E.y, _98.z ? B.z : E.z);
    highp vec3 param_2 = B;
    highp vec3 param_3 = F;
    bvec3 _108 = bvec3(eq(param_2, param_3));
    highp vec3 E1 = vec3(_108.x ? B.x : E.x, _108.y ? B.y : E.y, _108.z ? B.z : E.z);
    highp vec3 param_4 = H;
    highp vec3 param_5 = D;
    bvec3 _118 = bvec3(eq(param_4, param_5));
    highp vec3 E2 = vec3(_118.x ? H.x : E.x, _118.y ? H.y : E.y, _118.z ? H.z : E.z);
    highp vec3 param_6 = H;
    highp vec3 param_7 = F;
    bvec3 _128 = bvec3(eq(param_6, param_7));
    highp vec3 E3 = vec3(_128.x ? H.x : E.x, _128.y ? H.y : E.y, _128.z ? H.z : E.z);
    highp vec3 param_8 = B;
    highp vec3 param_9 = H;
    bool _136 = neq(param_8, param_9);
    bool _144;
    if (_136)
    {
        highp vec3 param_10 = D;
        highp vec3 param_11 = F;
        _144 = neq(param_10, param_11);
    }
    else
    {
        _144 = _136;
    }
    highp vec3 _145;
    if (_144)
    {
        highp vec3 _154;
        if (fp.y == 0.0)
        {
            bvec3 _163 = bvec3(fp.x == 0.0);
            _154 = vec3(_163.x ? E0.x : E1.x, _163.y ? E0.y : E1.y, _163.z ? E0.z : E1.z);
        }
        else
        {
            bvec3 _171 = bvec3(fp.x == 0.0);
            _154 = vec3(_171.x ? E2.x : E3.x, _171.y ? E2.y : E3.y, _171.z ? E2.z : E3.z);
        }
        _145 = _154;
    }
    else
    {
        _145 = E;
    }
    FragColor = vec4(_145, 1.0);
}

