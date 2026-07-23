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
    highp float INTERNAL_RES;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 texture2d_(highp sampler2D tex, highp vec2 coord, highp vec4 yx)
{
    highp vec3 s00 = texture(tex, coord + yx.zw).xyz;
    highp vec3 s20 = texture(tex, coord + yx.xw).xyz;
    highp vec3 s22 = texture(tex, coord + yx.xy).xyz;
    highp vec3 s02 = texture(tex, coord + yx.zy).xyz;
    highp float m1 = dot(abs(s00 - s22), vec3(1.0)) + 0.001000000047497451305389404296875;
    highp float m2 = dot(abs(s02 - s20), vec3(1.0)) + 0.001000000047497451305389404296875;
    return ((((s00 + s22) * m2) + ((s02 + s20) * m1)) * 0.5) / vec3(m1 + m2);
}

void main()
{
    highp vec2 size = (params.SourceSize.xy * 4.0) / vec2(params.INTERNAL_RES);
    highp vec2 inv_size = vec2(1.0) / size;
    highp vec4 yx = vec4(inv_size, -inv_size);
    highp vec2 OGL2Pos = vTexCoord * size;
    highp vec2 fp = fract(OGL2Pos);
    highp vec2 dx = vec2(inv_size.x, 0.0);
    highp vec2 dy = vec2(0.0, inv_size.y);
    highp vec2 g1 = vec2(inv_size.x, inv_size.y);
    highp vec2 g2 = vec2(-inv_size.x, inv_size.y);
    highp vec2 pC4 = (floor(OGL2Pos) * 1.00010001659393310546875) * inv_size;
    highp vec2 param = pC4 - dy;
    highp vec4 param_1 = yx;
    highp vec3 C1 = texture2d_(Source, param, param_1);
    highp vec2 param_2 = pC4 - g1;
    highp vec4 param_3 = yx;
    highp vec3 C0 = texture2d_(Source, param_2, param_3);
    highp vec2 param_4 = pC4 - g2;
    highp vec4 param_5 = yx;
    highp vec3 C2 = texture2d_(Source, param_4, param_5);
    highp vec2 param_6 = pC4 - dx;
    highp vec4 param_7 = yx;
    highp vec3 C3 = texture2d_(Source, param_6, param_7);
    highp vec2 param_8 = pC4;
    highp vec4 param_9 = yx;
    highp vec3 C4 = texture2d_(Source, param_8, param_9);
    highp vec2 param_10 = pC4 + dx;
    highp vec4 param_11 = yx;
    highp vec3 C5 = texture2d_(Source, param_10, param_11);
    highp vec2 param_12 = pC4 + g2;
    highp vec4 param_13 = yx;
    highp vec3 C6 = texture2d_(Source, param_12, param_13);
    highp vec2 param_14 = pC4 + dy;
    highp vec4 param_15 = yx;
    highp vec3 C7 = texture2d_(Source, param_14, param_15);
    highp vec2 param_16 = pC4 + g1;
    highp vec4 param_17 = yx;
    highp vec3 C8 = texture2d_(Source, param_16, param_17);
    highp float m1 = dot(abs(C0 - C4), vec3(1.0)) + 0.001000000047497451305389404296875;
    highp float m2 = dot(abs(C1 - C3), vec3(1.0)) + 0.001000000047497451305389404296875;
    highp vec3 ul = (((C0 + C4) * m2) + ((C1 + C3) * m1)) / vec3(m1 + m2);
    m1 = dot(abs(C1 - C5), vec3(1.0)) + 0.001000000047497451305389404296875;
    m2 = dot(abs(C2 - C4), vec3(1.0)) + 0.001000000047497451305389404296875;
    highp vec3 ur = (((C1 + C5) * m2) + ((C2 + C4) * m1)) / vec3(m1 + m2);
    m1 = dot(abs(C3 - C7), vec3(1.0)) + 0.001000000047497451305389404296875;
    m2 = dot(abs(C6 - C4), vec3(1.0)) + 0.001000000047497451305389404296875;
    highp vec3 dl = (((C3 + C7) * m2) + ((C6 + C4) * m1)) / vec3(m1 + m2);
    m1 = dot(abs(C4 - C8), vec3(1.0)) + 0.001000000047497451305389404296875;
    m2 = dot(abs(C5 - C7), vec3(1.0)) + 0.001000000047497451305389404296875;
    highp vec3 dr = (((C4 + C8) * m2) + ((C5 + C7) * m1)) / vec3(m1 + m2);
    highp vec3 c11 = ((((dr * fp.x) + (dl * (1.0 - fp.x))) * fp.y) + (((ur * fp.x) + (ul * (1.0 - fp.x))) * (1.0 - fp.y))) * 0.5;
    FragColor = vec4(c11, 1.0);
}

