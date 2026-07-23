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
    highp float RESOLUTION_X;
    highp float RESOLUTION_Y;
    highp float CONTRAST;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec4 t1;
in highp vec4 t2;
in highp vec4 t3;
in highp vec4 t4;
in highp vec4 t5;
in highp vec4 t6;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 c11 = texture(Source, vTexCoord).xyz;
    highp vec3 c00 = texture(Source, t1.xy).xyz;
    highp vec3 c20 = texture(Source, t1.zw).xyz;
    highp vec3 c22 = texture(Source, t2.xy).xyz;
    highp vec3 c02 = texture(Source, t2.zw).xyz;
    highp vec3 s00 = texture(Source, t3.xy).xyz;
    highp vec3 s20 = texture(Source, t3.zw).xyz;
    highp vec3 s22 = texture(Source, t4.xy).xyz;
    highp vec3 s02 = texture(Source, t4.zw).xyz;
    highp vec3 c01 = texture(Source, t5.xy).xyz;
    highp vec3 c21 = texture(Source, t5.zw).xyz;
    highp vec3 c10 = texture(Source, t6.xy).xyz;
    highp vec3 c12 = texture(Source, t6.zw).xyz;
    highp float d1 = dot(abs(c00 - c22), vec3(1.0)) + 9.9999997473787516355514526367188e-05;
    highp float d2 = dot(abs(c20 - c02), vec3(1.0)) + 9.9999997473787516355514526367188e-05;
    highp float hl = dot(abs(c01 - c21), vec3(1.0)) + 9.9999997473787516355514526367188e-05;
    highp float vl = dot(abs(c10 - c12), vec3(1.0)) + 9.9999997473787516355514526367188e-05;
    highp float m1 = dot(abs(s00 - s22), vec3(1.0)) + 0.001000000047497451305389404296875;
    highp float m2 = dot(abs(s02 - s20), vec3(1.0)) + 0.001000000047497451305389404296875;
    highp vec3 t1_1 = ((((c10 + c12) * hl) + ((c01 + c21) * vl)) + (c11 * (hl + vl))) / vec3(params.CONTRAST * (hl + vl));
    highp vec3 t2_1 = ((((c20 + c02) * d1) + ((c00 + c22) * d2)) + (c11 * (d1 + d2))) / vec3(params.CONTRAST * (d1 + d2));
    FragColor = vec4(((t1_1 + t2_1) + ((((s00 + s22) * m2) + ((s02 + s20) * m1)) / vec3(m1 + m2))) * 0.25, 1.0);
}

