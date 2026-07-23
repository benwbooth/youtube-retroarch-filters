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
    highp float RAA_SHR1;
    highp float RAA_SMT1;
    highp float RAA_DVT1;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 res2x(highp vec3 pre2, highp vec3 pre1, highp vec3 px, highp vec3 pos1, highp vec3 pos2)
{
    highp mat4x3 pre = mat4x3(vec3(pre2), vec3(pre1), vec3(px), vec3(pos1));
    highp mat4x3 pos = mat4x3(vec3(pre1), vec3(px), vec3(pos1), vec3(pos2));
    highp mat4x3 df = mat4x3(pos[0] - pre[0], pos[1] - pre[1], pos[2] - pre[2], pos[3] - pre[3]);
    highp float _90;
    if (px.x < 0.5)
    {
        _90 = px.x;
    }
    else
    {
        _90 = 1.0 - px.x;
    }
    highp vec3 m;
    m.x = _90;
    highp float _105;
    if (px.y < 0.5)
    {
        _105 = px.y;
    }
    else
    {
        _105 = 1.0 - px.y;
    }
    m.y = _105;
    highp float _120;
    if (px.z < 0.5)
    {
        _120 = px.z;
    }
    else
    {
        _120 = 1.0 - px.z;
    }
    m.z = _120;
    m = min(m, min(abs(df[1]), abs(df[2]))) * params.RAA_SHR1;
    highp vec3 t = (((df[1] + df[2]) * 7.0) - ((df[0] + df[3]) * 3.0)) / vec3(16.0);
    highp float _177;
    if (t.x == 0.0)
    {
        _177 = 1.0;
    }
    else
    {
        _177 = m.x / abs(t.x);
    }
    highp vec3 a;
    a.x = _177;
    highp float _192;
    if (t.y == 0.0)
    {
        _192 = 1.0;
    }
    else
    {
        _192 = m.y / abs(t.y);
    }
    a.y = _192;
    highp float _207;
    if (t.z == 0.0)
    {
        _207 = 1.0;
    }
    else
    {
        _207 = m.z / abs(t.z);
    }
    a.z = _207;
    highp vec3 t1 = clamp(t, -m, m);
    highp vec3 t2 = t * min(1.0, min(min(a.x, a.y), a.z));
    highp float d1 = length(df[1]);
    highp float d2 = length(df[2]);
    highp float _247;
    if (d1 == 0.0)
    {
        _247 = 0.0;
    }
    else
    {
        _247 = length(cross(df[1], t1)) / d1;
    }
    d1 = _247;
    highp float _261;
    if (d2 == 0.0)
    {
        _261 = 0.0;
    }
    else
    {
        _261 = length(cross(df[2], t1)) / d2;
    }
    d2 = _261;
    highp float w = min(1.0, max(d1, d2) / 0.8125);
    return mix(t1, t2, vec3(pow(w, params.RAA_DVT1)));
}

void main()
{
    highp vec3 tx[15];
    tx[7] = texture(Source, vTexCoord).xyz;
    for (int i = 1; i <= 7; i++)
    {
        tx[(-i) + 7] = texture(Source, vTexCoord + (vec2(0.0, float(-i)) * params.SourceSize.zw)).xyz;
        tx[i + 7] = texture(Source, vTexCoord + (vec2(0.0, float(i)) * params.SourceSize.zw)).xyz;
    }
    ivec2 i1 = ivec2(0);
    ivec2 i2 = ivec2(0);
    highp vec3 df1 = tx[8] - tx[7];
    highp vec3 df2 = tx[7] - tx[6];
    highp vec2 d2 = vec2(length(df1), length(df2));
    highp vec2 d3 = d2.yx;
    highp float sw = d2.x + d2.y;
    highp float _388;
    if (sw == 0.0)
    {
        _388 = 1.0;
    }
    else
    {
        _388 = pow(length(df1 - df2) / sw, params.RAA_SMT1);
    }
    sw = _388;
    bvec2 cn;
    int _473;
    int _496;
    int _513;
    int _530;
    for (int i_1 = 1; i_1 < 7; i_1++)
    {
        highp vec2 d1 = d2;
        d2 = d3;
        d3 = vec2(distance(tx[((-i_1) - 1) + 7], tx[(-i_1) + 7]), distance(tx[i_1 + 7], tx[(i_1 + 1) + 7]));
        cn.x = max(d1.x, d3.x) < d2.x;
        cn.y = max(d1.y, d3.y) < d2.y;
        bool _466;
        if (cn.x)
        {
            _466 = i2.x == 0;
        }
        else
        {
            _466 = cn.x;
        }
        bool _472;
        if (_466)
        {
            _472 = i1.x != 0;
        }
        else
        {
            _472 = _466;
        }
        if (_472)
        {
            _473 = i_1;
        }
        else
        {
            _473 = i2.x;
        }
        i2.x = _473;
        bool _489;
        if (cn.y)
        {
            _489 = i2.y == 0;
        }
        else
        {
            _489 = cn.y;
        }
        bool _495;
        if (_489)
        {
            _495 = i1.y != 0;
        }
        else
        {
            _495 = _489;
        }
        if (_495)
        {
            _496 = i_1;
        }
        else
        {
            _496 = i2.y;
        }
        i2.y = _496;
        bool _512;
        if (cn.x)
        {
            _512 = i1.x == 0;
        }
        else
        {
            _512 = cn.x;
        }
        if (_512)
        {
            _513 = i_1;
        }
        else
        {
            _513 = i1.x;
        }
        i1.x = _513;
        bool _529;
        if (cn.y)
        {
            _529 = i1.y == 0;
        }
        else
        {
            _529 = cn.y;
        }
        if (_529)
        {
            _530 = i_1;
        }
        else
        {
            _530 = i1.y;
        }
        i1.y = _530;
    }
    int _544;
    if (i2.x == 0)
    {
        _544 = i1.x + 1;
    }
    else
    {
        _544 = i2.x;
    }
    i2.x = _544;
    int _558;
    if (i2.y == 0)
    {
        _558 = i1.y + 1;
    }
    else
    {
        _558 = i2.y;
    }
    i2.y = _558;
    highp vec3 param = tx[(-i2.x) + 7];
    highp vec3 param_1 = tx[(-i1.x) + 7];
    highp vec3 param_2 = tx[7];
    highp vec3 param_3 = tx[i1.y + 7];
    highp vec3 param_4 = tx[i2.y + 7];
    highp vec3 t = res2x(param, param_1, param_2, param_3, param_4);
    bool _603 = i1.x == 0;
    bool _610;
    if (!_603)
    {
        _610 = i1.y == 0;
    }
    else
    {
        _610 = _603;
    }
    highp float _611;
    if (_610)
    {
        _611 = 0.0;
    }
    else
    {
        _611 = (2.0 * ((float(i1.x) - 1.0) / (float(i1.x + i1.y) - 2.0))) - 1.0;
    }
    highp float dw = _611;
    highp vec3 res = tx[7] + (t * ((0.666666686534881591796875 * sw) * dw));
    highp vec3 lo = min(min(tx[6], tx[7]), tx[8]);
    highp vec3 hi = max(max(tx[6], tx[7]), tx[8]);
    FragColor = vec4(clamp(res, lo, hi), 1.0);
}

