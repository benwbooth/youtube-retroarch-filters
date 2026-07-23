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
    highp float SB_BLUR_LEVEL;
    highp float SB_RED_THRESHOLD;
    highp float SB_GREEN_THRESHOLD;
    highp float SB_BLUE_THRESHOLD;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec4 t1;
in highp vec4 t2;
in highp vec4 t3;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

bool eq(highp vec3 c1, highp vec3 c2)
{
    highp vec3 df = abs(c1 - c2);
    bool _34 = df.x < params.SB_RED_THRESHOLD;
    bool _44;
    if (_34)
    {
        _44 = df.y < params.SB_GREEN_THRESHOLD;
    }
    else
    {
        _44 = _34;
    }
    bool _54;
    if (_44)
    {
        _54 = df.z < params.SB_BLUE_THRESHOLD;
    }
    else
    {
        _54 = _44;
    }
    return _54;
}

void main()
{
    highp vec3 A = texture(Source, t1.xw).xyz;
    highp vec3 B = texture(Source, t1.yw).xyz;
    highp vec3 C = texture(Source, t1.zw).xyz;
    highp vec3 D = texture(Source, t2.xw).xyz;
    highp vec3 E = texture(Source, t2.yw).xyz;
    highp vec3 F = texture(Source, t2.zw).xyz;
    highp vec3 G = texture(Source, t3.xw).xyz;
    highp vec3 H = texture(Source, t3.yw).xyz;
    highp vec3 I = texture(Source, t3.zw).xyz;
    highp vec3 sum = vec3(0.0);
    highp vec3 param = E;
    highp vec3 param_1 = F;
    bool _127 = eq(param, param_1);
    bool _135;
    if (_127)
    {
        highp vec3 param_2 = E;
        highp vec3 param_3 = H;
        _135 = eq(param_2, param_3);
    }
    else
    {
        _135 = _127;
    }
    bool _143;
    if (_135)
    {
        highp vec3 param_4 = E;
        highp vec3 param_5 = I;
        _143 = eq(param_4, param_5);
    }
    else
    {
        _143 = _135;
    }
    bool _151;
    if (_143)
    {
        highp vec3 param_6 = E;
        highp vec3 param_7 = B;
        _151 = eq(param_6, param_7);
    }
    else
    {
        _151 = _143;
    }
    bool _159;
    if (_151)
    {
        highp vec3 param_8 = E;
        highp vec3 param_9 = C;
        _159 = eq(param_8, param_9);
    }
    else
    {
        _159 = _151;
    }
    bool _167;
    if (_159)
    {
        highp vec3 param_10 = E;
        highp vec3 param_11 = A;
        _167 = eq(param_10, param_11);
    }
    else
    {
        _167 = _159;
    }
    bool _175;
    if (_167)
    {
        highp vec3 param_12 = E;
        highp vec3 param_13 = D;
        _175 = eq(param_12, param_13);
    }
    else
    {
        _175 = _167;
    }
    bool _183;
    if (_175)
    {
        highp vec3 param_14 = E;
        highp vec3 param_15 = G;
        _183 = eq(param_14, param_15);
    }
    else
    {
        _183 = _175;
    }
    if (_183)
    {
        sum = (((((((A + C) + D) + F) + G) + I) + B) + H) / vec3(8.0);
        E = mix(E, sum, vec3(params.SB_BLUR_LEVEL));
    }
    FragColor = vec4(E, 1.0);
}

