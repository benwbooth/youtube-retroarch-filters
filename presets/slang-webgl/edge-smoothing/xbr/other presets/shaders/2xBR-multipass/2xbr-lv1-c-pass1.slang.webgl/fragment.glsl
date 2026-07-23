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
    highp vec4 OutputSize;
    highp vec4 xBR_lv1_mp_refpassSize;
    highp vec4 SourceSize;
};

uniform UBO global;

uniform highp sampler2D xBR_lv1_mp_refpass;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec4 t1;
layout(location = 0) out highp vec4 FragColor;
highp mat4x2 sym_vectors;

highp float remapFrom01(highp float v, highp float high)
{
    return (high * v) + 0.5;
}

highp vec2 unpack_info(inout highp float i)
{
    ResType _41;
    _41._m0 = modf(i / 2.0, _41._m1);
    i = _41._m1;
    highp vec2 info;
    info.x = round(_41._m0);
    info.y = i;
    return info;
}

void main()
{
    sym_vectors = mat4x2(vec2(1.0), vec2(1.0, -1.0), vec2(-1.0), vec2(-1.0, 1.0));
    highp vec2 OriginalCoord = floor(global.xBR_lv1_mp_refpassSize.xy * vTexCoord);
    OriginalCoord = (OriginalCoord + vec2(0.5)) * global.xBR_lv1_mp_refpassSize.zw;
    highp vec2 pos = fract(vTexCoord * global.SourceSize.xy) - vec2(0.5);
    highp vec2 dir = sign(pos);
    highp vec2 g1 = dir * t1.xy;
    highp vec2 g2 = dir * t1.zw;
    highp vec3 F = texture(xBR_lv1_mp_refpass, OriginalCoord + g1).xyz;
    highp vec3 H = texture(xBR_lv1_mp_refpass, OriginalCoord + g2).xyz;
    highp vec3 E = texture(xBR_lv1_mp_refpass, OriginalCoord).xyz;
    highp vec4 icomp = round(clamp(dir * sym_vectors, vec4(0.0), vec4(1.0)));
    highp float param = dot(texture(Source, vTexCoord), icomp);
    highp float param_1 = 255.0;
    highp float info = remapFrom01(param, param_1);
    highp float param_2 = info;
    highp vec2 _152 = unpack_info(param_2);
    highp vec2 flags = _152;
    highp float edr = flags.x;
    highp float px = flags.y;
    highp vec3 color = mix(E, mix(H, F, vec3(px)), vec3(edr * 0.5));
    FragColor = vec4(color, 1.0);
}

