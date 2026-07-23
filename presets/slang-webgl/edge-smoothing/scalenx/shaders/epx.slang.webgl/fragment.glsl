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

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

bool same(highp vec3 B, highp vec3 A0)
{
    return all(equal(B, A0));
}

bool notsame(highp vec3 B, highp vec3 A0)
{
    return any(notEqual(B, A0));
}

void main()
{
    highp vec3 P = texture(Source, vTexCoord + (vec2(0.0) * params.SourceSize.zw)).xyz;
    highp vec3 A = texture(Source, vTexCoord + (vec2(0.0, 1.0) * params.SourceSize.zw)).xyz;
    highp vec3 B = texture(Source, vTexCoord + (vec2(1.0, 0.0) * params.SourceSize.zw)).xyz;
    highp vec3 D = texture(Source, vTexCoord + (vec2(0.0, -1.0) * params.SourceSize.zw)).xyz;
    highp vec3 C = texture(Source, vTexCoord + (vec2(-1.0, 0.0) * params.SourceSize.zw)).xyz;
    highp vec3 one = P;
    highp vec3 two = P;
    highp vec3 three = P;
    highp vec3 four = P;
    highp vec3 param = C;
    highp vec3 param_1 = D;
    bool _117 = same(param, param_1);
    bool _125;
    if (_117)
    {
        highp vec3 param_2 = C;
        highp vec3 param_3 = A;
        _125 = notsame(param_2, param_3);
    }
    else
    {
        _125 = _117;
    }
    bool _133;
    if (_125)
    {
        highp vec3 param_4 = C;
        highp vec3 param_5 = B;
        _133 = notsame(param_4, param_5);
    }
    else
    {
        _133 = _125;
    }
    bvec3 _136 = bvec3(_133);
    one = vec3(_136.x ? C.x : P.x, _136.y ? C.y : P.y, _136.z ? C.z : P.z);
    highp vec3 param_6 = D;
    highp vec3 param_7 = B;
    bool _142 = same(param_6, param_7);
    bool _150;
    if (_142)
    {
        highp vec3 param_8 = D;
        highp vec3 param_9 = C;
        _150 = notsame(param_8, param_9);
    }
    else
    {
        _150 = _142;
    }
    bool _158;
    if (_150)
    {
        highp vec3 param_10 = D;
        highp vec3 param_11 = A;
        _158 = notsame(param_10, param_11);
    }
    else
    {
        _158 = _150;
    }
    bvec3 _161 = bvec3(_158);
    two = vec3(_161.x ? D.x : P.x, _161.y ? D.y : P.y, _161.z ? D.z : P.z);
    highp vec3 param_12 = A;
    highp vec3 param_13 = C;
    bool _167 = same(param_12, param_13);
    bool _175;
    if (_167)
    {
        highp vec3 param_14 = A;
        highp vec3 param_15 = B;
        _175 = notsame(param_14, param_15);
    }
    else
    {
        _175 = _167;
    }
    bool _183;
    if (_175)
    {
        highp vec3 param_16 = A;
        highp vec3 param_17 = D;
        _183 = notsame(param_16, param_17);
    }
    else
    {
        _183 = _175;
    }
    bvec3 _186 = bvec3(_183);
    three = vec3(_186.x ? A.x : P.x, _186.y ? A.y : P.y, _186.z ? A.z : P.z);
    highp vec3 param_18 = B;
    highp vec3 param_19 = A;
    bool _192 = same(param_18, param_19);
    bool _200;
    if (_192)
    {
        highp vec3 param_20 = B;
        highp vec3 param_21 = D;
        _200 = notsame(param_20, param_21);
    }
    else
    {
        _200 = _192;
    }
    bool _208;
    if (_200)
    {
        highp vec3 param_22 = B;
        highp vec3 param_23 = C;
        _208 = notsame(param_22, param_23);
    }
    else
    {
        _208 = _200;
    }
    bvec3 _211 = bvec3(_208);
    four = vec3(_211.x ? B.x : P.x, _211.y ? B.y : P.y, _211.z ? B.z : P.z);
    highp vec2 px = fract(vTexCoord * params.SourceSize.xy);
    highp vec3 _229;
    if (px.x < 0.5)
    {
        bvec3 _238 = bvec3(px.y < 0.5);
        _229 = vec3(_238.x ? one.x : three.x, _238.y ? one.y : three.y, _238.z ? one.z : three.z);
    }
    else
    {
        bvec3 _246 = bvec3(px.y < 0.5);
        _229 = vec3(_246.x ? two.x : four.x, _246.y ? two.y : four.y, _246.z ? two.z : four.z);
    }
    FragColor.x = _229.x;
    FragColor.y = _229.y;
    FragColor.z = _229.z;
    FragColor.w = 1.0;
}

