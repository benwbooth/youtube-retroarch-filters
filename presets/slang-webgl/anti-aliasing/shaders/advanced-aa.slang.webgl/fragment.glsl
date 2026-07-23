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
    highp float AA_RESOLUTION_X;
    highp float AA_RESOLUTION_Y;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec4 t1;
in highp vec4 t3;
in highp vec2 vTexCoord;
in highp vec4 t2;
in highp vec4 t4;
layout(location = 0) out highp vec4 FragColor;
highp vec3 dt;

void main()
{
    dt = vec3(1.0);
    highp vec3 c00 = texture(Source, t1.zw).xyz;
    highp vec3 c10 = texture(Source, t3.xy).xyz;
    highp vec3 c20 = texture(Source, t3.zw).xyz;
    highp vec3 c01 = texture(Source, t1.xy).xyz;
    highp vec3 c11 = texture(Source, vTexCoord).xyz;
    highp vec3 c21 = texture(Source, t2.xy).xyz;
    highp vec3 c02 = texture(Source, t2.zw).xyz;
    highp vec3 c12 = texture(Source, t4.xy).xyz;
    highp vec3 c22 = texture(Source, t4.zw).xyz;
    highp float d1 = dot(abs(c00 - c22), dt) + 9.9999997473787516355514526367188e-05;
    highp float d2 = dot(abs(c20 - c02), dt) + 9.9999997473787516355514526367188e-05;
    highp float hl = dot(abs(c01 - c21), dt) + 9.9999997473787516355514526367188e-05;
    highp float vl = dot(abs(c10 - c12), dt) + 9.9999997473787516355514526367188e-05;
    highp float k1 = 0.5 * (hl + vl);
    highp float k2 = 0.5 * (d1 + d2);
    highp vec3 t1_1 = ((((c10 + c12) * hl) + ((c01 + c21) * vl)) + (c11 * k1)) / vec3(2.5 * (hl + vl));
    highp vec3 t2_1 = ((((c20 + c02) * d1) + ((c00 + c22) * d2)) + (c11 * k2)) / vec3(2.5 * (d1 + d2));
    k1 = dot(abs(t1_1 - c11), dt) + 9.9999997473787516355514526367188e-05;
    k2 = dot(abs(t2_1 - c11), dt) + 9.9999997473787516355514526367188e-05;
    FragColor = vec4(((t2_1 * k1) + (t1_1 * k2)) / vec3(k1 + k2), 1.0);
}

