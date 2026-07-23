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
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp vec4 REFSize;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D REF;

in highp vec2 vTexCoord;
in highp vec4 t1;
in highp float scale_factor;
layout(location = 0) out highp vec4 FragColor;

highp vec4 remapFrom01(highp vec4 v, highp vec4 low, highp vec4 high)
{
    return floor(mix(low, high, v) + vec4(0.5));
}

highp float c_df(highp vec3 c1, highp vec3 c2)
{
    highp vec3 df = abs(c1 - c2);
    return (df.x + df.y) + df.z;
}

void main()
{
    highp vec2 fp = fract(vTexCoord * params.REFSize.xy) - vec2(0.5);
    highp vec2 pxcoord = floor(vTexCoord * params.REFSize.xy) / params.REFSize.xy;
    highp vec4 UL = texture(Source, (pxcoord + (t1.xy * 0.25)) + (t1.zw * 0.25));
    highp vec4 UR = texture(Source, (pxcoord + (t1.xy * 0.75)) + (t1.zw * 0.25));
    highp vec4 DL = texture(Source, (pxcoord + (t1.xy * 0.25)) + (t1.zw * 0.75));
    highp vec4 DR = texture(Source, (pxcoord + (t1.xy * 0.75)) + (t1.zw * 0.75));
    highp vec4 param = UL;
    highp vec4 param_1 = vec4(-64.0);
    highp vec4 param_2 = vec4(64.0);
    highp vec4 ulparam = remapFrom01(param, param_1, param_2);
    highp vec4 param_3 = UR;
    highp vec4 param_4 = vec4(-64.0);
    highp vec4 param_5 = vec4(64.0);
    highp vec4 urparam = remapFrom01(param_3, param_4, param_5);
    highp vec4 param_6 = DL;
    highp vec4 param_7 = vec4(-64.0);
    highp vec4 param_8 = vec4(64.0);
    highp vec4 dlparam = remapFrom01(param_6, param_7, param_8);
    highp vec4 param_9 = DR;
    highp vec4 param_10 = vec4(-64.0);
    highp vec4 param_11 = vec4(64.0);
    highp vec4 drparam = remapFrom01(param_9, param_10, param_11);
    highp vec3 E = texture(REF, vTexCoord).xyz;
    highp float info = ulparam.w;
    ResType _181;
    _181._m0 = modf(info / 1.99989998340606689453125, _181._m1);
    info = _181._m1;
    highp vec3 ay;
    ay.z = floor(_181._m0 + 0.5);
    ResType _189;
    _189._m0 = modf(info / 1.99989998340606689453125, _189._m1);
    info = _189._m1;
    ay.y = floor(_189._m0 + 0.5);
    ResType _197;
    _197._m0 = modf(info / 1.99989998340606689453125, _197._m1);
    info = _197._m1;
    ay.x = floor(_197._m0 + 0.5);
    ResType _206;
    _206._m0 = modf(info / 1.99989998340606689453125, _206._m1);
    info = _206._m1;
    highp vec3 ax;
    ax.z = floor(_206._m0 + 0.5);
    ResType _214;
    _214._m0 = modf(info / 1.99989998340606689453125, _214._m1);
    info = _214._m1;
    ax.y = floor(_214._m0 + 0.5);
    ax.x = floor(info + 0.5);
    highp vec2 iq;
    iq.x = dot(ax, vec3(4.0, 2.0, 1.0)) - 1.99989998340606689453125;
    iq.y = dot(ay, vec3(4.0, 2.0, 1.0)) - 1.99989998340606689453125;
    highp vec3 PX = texture(REF, (vTexCoord + (t1.xy * iq.x)) + (t1.zw * iq.y)).xyz;
    info = urparam.w;
    ResType _258;
    _258._m0 = modf(info / 1.99989998340606689453125, _258._m1);
    info = _258._m1;
    ay.z = floor(_258._m0 + 0.5);
    ResType _266;
    _266._m0 = modf(info / 1.99989998340606689453125, _266._m1);
    info = _266._m1;
    ay.y = floor(_266._m0 + 0.5);
    ResType _274;
    _274._m0 = modf(info / 1.99989998340606689453125, _274._m1);
    info = _274._m1;
    ay.x = floor(_274._m0 + 0.5);
    ResType _282;
    _282._m0 = modf(info / 1.99989998340606689453125, _282._m1);
    info = _282._m1;
    ax.z = floor(_282._m0 + 0.5);
    ResType _290;
    _290._m0 = modf(info / 1.99989998340606689453125, _290._m1);
    info = _290._m1;
    ax.y = floor(_290._m0 + 0.5);
    ax.x = floor(info + 0.5);
    iq.x = dot(ax, vec3(4.0, 2.0, 1.0)) - 1.99989998340606689453125;
    iq.y = dot(ay, vec3(4.0, 2.0, 1.0)) - 1.99989998340606689453125;
    highp vec3 PY = texture(REF, (vTexCoord + (t1.xy * iq.x)) + (t1.zw * iq.y)).xyz;
    info = dlparam.w;
    ResType _329;
    _329._m0 = modf(info / 1.99989998340606689453125, _329._m1);
    info = _329._m1;
    ay.z = floor(_329._m0 + 0.5);
    ResType _337;
    _337._m0 = modf(info / 1.99989998340606689453125, _337._m1);
    info = _337._m1;
    ay.y = floor(_337._m0 + 0.5);
    ResType _345;
    _345._m0 = modf(info / 1.99989998340606689453125, _345._m1);
    info = _345._m1;
    ay.x = floor(_345._m0 + 0.5);
    ResType _353;
    _353._m0 = modf(info / 1.99989998340606689453125, _353._m1);
    info = _353._m1;
    ax.z = floor(_353._m0 + 0.5);
    ResType _361;
    _361._m0 = modf(info / 1.99989998340606689453125, _361._m1);
    info = _361._m1;
    ax.y = floor(_361._m0 + 0.5);
    ax.x = floor(info + 0.5);
    iq.x = dot(ax, vec3(4.0, 2.0, 1.0)) - 1.99989998340606689453125;
    iq.y = dot(ay, vec3(4.0, 2.0, 1.0)) - 1.99989998340606689453125;
    highp vec3 PZ = texture(REF, (vTexCoord + (t1.xy * iq.x)) + (t1.zw * iq.y)).xyz;
    info = drparam.w;
    ResType _400;
    _400._m0 = modf(info / 1.99989998340606689453125, _400._m1);
    info = _400._m1;
    ay.z = floor(_400._m0 + 0.5);
    ResType _408;
    _408._m0 = modf(info / 1.99989998340606689453125, _408._m1);
    info = _408._m1;
    ay.y = floor(_408._m0 + 0.5);
    ResType _416;
    _416._m0 = modf(info / 1.99989998340606689453125, _416._m1);
    info = _416._m1;
    ay.x = floor(_416._m0 + 0.5);
    ResType _424;
    _424._m0 = modf(info / 1.99989998340606689453125, _424._m1);
    info = _424._m1;
    ax.z = floor(_424._m0 + 0.5);
    ResType _432;
    _432._m0 = modf(info / 1.99989998340606689453125, _432._m1);
    info = _432._m1;
    ax.y = floor(_432._m0 + 0.5);
    ax.x = floor(info + 0.5);
    iq.x = dot(ax, vec3(4.0, 2.0, 1.0)) - 1.99989998340606689453125;
    iq.y = dot(ay, vec3(4.0, 2.0, 1.0)) - 1.99989998340606689453125;
    highp vec3 PW = texture(REF, (vTexCoord + (t1.xy * iq.x)) + (t1.zw * iq.y)).xyz;
    highp vec3 fp1 = vec3(fp, -1.0);
    highp vec4 inc = vec4(abs(ulparam.x / ulparam.y), abs(urparam.x / urparam.y), abs(dlparam.x / dlparam.y), abs(drparam.x / drparam.y));
    highp vec4 level = max(inc, vec4(1.0) / inc);
    highp vec4 fx;
    fx.x = clamp(((dot(fp1, ulparam.xyz) * scale_factor) / (8.0 * level.x)) + 0.5, 0.0, 1.0);
    fx.y = clamp(((dot(fp1, urparam.xyz) * scale_factor) / (8.0 * level.y)) + 0.5, 0.0, 1.0);
    fx.z = clamp(((dot(fp1, dlparam.xyz) * scale_factor) / (8.0 * level.z)) + 0.5, 0.0, 1.0);
    fx.w = clamp(((dot(fp1, drparam.xyz) * scale_factor) / (8.0 * level.w)) + 0.5, 0.0, 1.0);
    highp vec3 c1 = mix(E, PX, vec3(fx.x));
    highp vec3 c2 = mix(E, PY, vec3(fx.y));
    highp vec3 c3 = mix(E, PZ, vec3(fx.z));
    highp vec3 c4 = mix(E, PW, vec3(fx.w));
    highp vec3 color = c1;
    highp vec3 param_12 = c2;
    highp vec3 param_13 = E;
    highp vec3 param_14 = color;
    highp vec3 param_15 = E;
    bvec3 _607 = bvec3(c_df(param_12, param_13) > c_df(param_14, param_15));
    color = vec3(_607.x ? c2.x : color.x, _607.y ? c2.y : color.y, _607.z ? c2.z : color.z);
    highp vec3 param_16 = c3;
    highp vec3 param_17 = E;
    highp vec3 param_18 = color;
    highp vec3 param_19 = E;
    bvec3 _622 = bvec3(c_df(param_16, param_17) > c_df(param_18, param_19));
    color = vec3(_622.x ? c3.x : color.x, _622.y ? c3.y : color.y, _622.z ? c3.z : color.z);
    highp vec3 param_20 = c4;
    highp vec3 param_21 = E;
    highp vec3 param_22 = color;
    highp vec3 param_23 = E;
    bvec3 _637 = bvec3(c_df(param_20, param_21) > c_df(param_22, param_23));
    color = vec3(_637.x ? c4.x : color.x, _637.y ? c4.y : color.y, _637.z ? c4.z : color.z);
    FragColor = vec4(color, 1.0);
}

