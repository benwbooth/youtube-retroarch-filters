#version 300 es
precision highp float;
precision highp int;

struct ResType
{
    highp float _m0;
    highp float _m1;
};

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
};

uniform UBO global;

struct Push
{
    highp float XBR_BLENDING;
};

uniform Push params;

uniform highp sampler2D XbrSource;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec4 t1;
in highp vec4 t2;
in highp float aa_factor;
layout(location = 0) out highp vec4 FragColor;

highp vec4 LT(highp vec4 A, highp vec4 B)
{
    return vec4(lessThan(A, B));
}

highp vec4 remapFrom01(highp vec4 v, highp vec4 low, highp vec4 high)
{
    return floor(mix(low, high, v) + vec4(0.5));
}

highp mat2x4 unpack_info2(inout highp float i)
{
    ResType _113;
    _113._m0 = modf(i / 2.0, _113._m1);
    i = _113._m1;
    highp mat2x4 info;
    info[0].x = floor(_113._m0 + 0.5);
    ResType _121;
    _121._m0 = modf(i / 2.0, _121._m1);
    i = _121._m1;
    info[0].y = floor(_121._m0 + 0.5);
    ResType _129;
    _129._m0 = modf(i / 2.0, _129._m1);
    i = _129._m1;
    info[0].z = floor(_129._m0 + 0.5);
    ResType _137;
    _137._m0 = modf(i / 2.0, _137._m1);
    i = _137._m1;
    info[0].w = floor(_137._m0 + 0.5);
    ResType _146;
    _146._m0 = modf(i / 2.0, _146._m1);
    i = _146._m1;
    info[1].x = floor(_146._m0 + 0.5);
    ResType _154;
    _154._m0 = modf(i / 2.0, _154._m1);
    i = _154._m1;
    info[1].y = floor(_154._m0 + 0.5);
    ResType _162;
    _162._m0 = modf(i / 2.0, _162._m1);
    i = _162._m1;
    info[1].z = floor(_162._m0 + 0.5);
    info[1].w = i;
    return info;
}

highp vec4 unpack_info(inout highp float i)
{
    ResType _75;
    _75._m0 = modf(i / 2.0, _75._m1);
    i = _75._m1;
    highp vec4 info;
    info.x = floor(_75._m0 + 0.5);
    ResType _85;
    _85._m0 = modf(i / 2.0, _85._m1);
    i = _85._m1;
    info.y = floor(_85._m0 + 0.5);
    ResType _94;
    _94._m0 = modf(i / 2.0, _94._m1);
    i = _94._m1;
    info.z = floor(_94._m0 + 0.5);
    info.w = i;
    return info;
}

highp float dist(highp vec3 A, highp vec3 B)
{
    return dot(abs(A - B), vec3(0.2626999914646148681640625, 0.677999973297119140625, 0.0593000017106533050537109375));
}

void main()
{
    highp vec2 fp = fract(vTexCoord * global.SourceSize.xy);
    highp vec3 B = texture(XbrSource, t1.xy).xyz;
    highp vec3 D = texture(XbrSource, t2.xw).xyz;
    highp vec3 E = texture(XbrSource, t2.yw).xyz;
    highp vec3 F = texture(XbrSource, t2.zw).xyz;
    highp vec3 H = texture(XbrSource, t1.xw).xyz;
    highp mat4x3 e = mat4x3(E, E, E, E);
    highp mat4x3 f = mat4x3(vec3(F), vec3(B), vec3(D), vec3(H));
    highp mat4x3 h = mat4x3(vec3(H), vec3(F), vec3(B), vec3(D));
    highp vec4 fx = (vec4(1.0, -1.0, -1.0, 1.0) * fp.y) + (vec4(1.0, 1.0, -1.0, -1.0) * fp.x);
    highp vec4 fx_l = (vec4(1.0, -1.0, -1.0, 1.0) * fp.y) + (vec4(0.5, 2.0, -0.5, -2.0) * fp.x);
    highp vec4 fx_u = (vec4(1.0, -1.0, -1.0, 1.0) * fp.y) + (vec4(2.0, 0.5, -2.0, -0.5) * fp.x);
    highp vec4 fx3_l = (vec4(6.0, -2.0, -6.0, 2.0) * fp.y) + (vec4(2.0, 6.0, -2.0, -6.0) * fp.x);
    highp vec4 fx3_u = (vec4(2.0, -6.0, -2.0, 6.0) * fp.y) + (vec4(6.0, 2.0, -6.0, -2.0) * fp.x);
    highp vec4 fx45;
    highp vec4 fx30;
    highp vec4 fx60;
    highp vec4 fx45i;
    highp vec4 fx15;
    highp vec4 fx75;
    if (params.XBR_BLENDING == 1.0)
    {
        highp vec4 delta = vec4(aa_factor);
        highp vec4 deltaL = vec4(0.5, 1.0, 0.5, 1.0) * aa_factor;
        highp vec4 deltaU = deltaL.yxwz;
        fx45 = clamp(vec4(0.5) + ((fx - vec4(1.5, 0.5, -0.5, 0.5)) / delta), vec4(0.0), vec4(1.0));
        fx30 = clamp(vec4(0.5) + ((fx_l - vec4(1.0, 1.0, -0.5, 0.0)) / deltaL), vec4(0.0), vec4(1.0));
        fx60 = clamp(vec4(0.5) + ((fx_u - vec4(2.0, 0.0, -1.0, 0.5)) / deltaU), vec4(0.0), vec4(1.0));
        fx45i = clamp(vec4(0.5) + (((fx - vec4(1.5, 0.5, -0.5, 0.5)) - vec4(0.25)) / delta), vec4(0.0), vec4(1.0));
        fx15 = clamp(vec4(0.5) + ((fx3_l - vec4(5.0, 3.0, -3.0, -1.0)) / deltaL), vec4(0.0), vec4(1.0));
        fx75 = clamp(vec4(0.5) + ((fx3_u - vec4(5.0, -1.0, -3.0, 3.0)) / deltaU), vec4(0.0), vec4(1.0));
    }
    else
    {
        highp vec4 param = vec4(1.5, 0.5, -0.5, 0.5);
        highp vec4 param_1 = fx;
        fx45 = LT(param, param_1);
        highp vec4 param_2 = vec4(1.0, 1.0, -0.5, 0.0);
        highp vec4 param_3 = fx_l;
        fx30 = LT(param_2, param_3);
        highp vec4 param_4 = vec4(2.0, 0.0, -1.0, 0.5);
        highp vec4 param_5 = fx_u;
        fx60 = LT(param_4, param_5);
        highp vec4 param_6 = vec4(1.75, 0.75, -0.25, 0.75);
        highp vec4 param_7 = fx;
        fx45i = LT(param_6, param_7);
        highp vec4 param_8 = vec4(5.0, 3.0, -3.0, -1.0);
        highp vec4 param_9 = fx3_l;
        fx15 = LT(param_8, param_9);
        highp vec4 param_10 = vec4(5.0, -1.0, -3.0, 3.0);
        highp vec4 param_11 = fx3_u;
        fx75 = LT(param_10, param_11);
    }
    highp vec4 info = texture(Source, vTexCoord);
    highp vec4 param_12 = info;
    highp vec4 param_13 = vec4(0.0);
    highp vec4 param_14 = vec4(255.0);
    highp vec4 i = remapFrom01(param_12, param_13, param_14);
    highp float param_15 = i.x;
    highp mat2x4 _467 = unpack_info2(param_15);
    highp mat2x4 edx = _467;
    highp float param_16 = i.y;
    highp mat2x4 _472 = unpack_info2(param_16);
    highp mat2x4 edy = _472;
    highp float param_17 = i.z;
    highp mat2x4 _477 = unpack_info2(param_17);
    highp mat2x4 edz = _477;
    highp vec4 edr = edx[0];
    highp vec4 edr_l = edy[0];
    highp vec4 edr_u = edz[0];
    highp float param_18 = i.w;
    highp vec4 _491 = unpack_info(param_18);
    highp vec4 edri = _491;
    highp vec4 edr3_l = edx[1];
    highp vec4 edr3_u = edy[1];
    highp vec4 px = edz[1];
    fx45i = edri * fx45i;
    fx45 = edr * fx45;
    fx30 = edr_l * fx30;
    fx60 = edr_u * fx60;
    fx15 = edr3_l * fx15;
    fx75 = edr3_u * fx75;
    highp vec4 maximos = max(max(max(fx15, fx30), max(fx60, fx75)), max(fx45, fx45i));
    highp vec3 res1 = mix(E, mix(H, F, vec3(px.x)), vec3(maximos.x));
    highp vec3 res2 = mix(E, mix(B, D, vec3(px.z)), vec3(maximos.z));
    highp vec3 param_19 = E;
    highp vec3 param_20 = res1;
    highp vec3 param_21 = E;
    highp vec3 param_22 = res2;
    highp vec3 res1a = mix(res1, res2, vec3(step(dist(param_19, param_20), dist(param_21, param_22))));
    res1 = mix(E, mix(F, B, vec3(px.y)), vec3(maximos.y));
    res2 = mix(E, mix(D, H, vec3(px.w)), vec3(maximos.w));
    highp vec3 param_23 = E;
    highp vec3 param_24 = res1;
    highp vec3 param_25 = E;
    highp vec3 param_26 = res2;
    highp vec3 res1b = mix(res1, res2, vec3(step(dist(param_23, param_24), dist(param_25, param_26))));
    highp vec3 param_27 = E;
    highp vec3 param_28 = res1a;
    highp vec3 param_29 = E;
    highp vec3 param_30 = res1b;
    highp vec3 res = mix(res1a, res1b, vec3(step(dist(param_27, param_28), dist(param_29, param_30))));
    FragColor = vec4(res, 1.0);
}

