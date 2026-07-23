#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
};

uniform UBO global;

uniform highp sampler2D Source;

in highp vec4 t1;
in highp vec4 t2;
in highp vec4 t4;
in highp vec2 vTexCoord;
in highp vec4 t3;
layout(location = 0) out highp vec4 FragColor;
highp vec3 dt;
highp float mx;
highp float k;
highp float max_w;
highp float min_w;
highp float lum_add;

void main()
{
    dt = vec3(1.0);
    mx = 0.324999988079071044921875;
    k = -0.25;
    max_w = 0.25;
    min_w = -0.0500000007450580596923828125;
    lum_add = 0.25;
    highp vec3 c00 = texture(Source, t1.xy).xyz;
    highp vec3 c10 = texture(Source, t1.zw).xyz;
    highp vec3 c20 = texture(Source, t2.xy).xyz;
    highp vec3 c01 = texture(Source, t4.zw).xyz;
    highp vec3 c11 = texture(Source, vTexCoord).xyz;
    highp vec3 c21 = texture(Source, t2.zw).xyz;
    highp vec3 c02 = texture(Source, t4.xy).xyz;
    highp vec3 c12 = texture(Source, t3.zw).xyz;
    highp vec3 c22 = texture(Source, t3.xy).xyz;
    highp float md1 = dot(abs(c00 - c22), dt);
    highp float md2 = dot(abs(c02 - c20), dt);
    highp float w1 = dot(abs(c22 - c11), dt) * md2;
    highp float w2 = dot(abs(c02 - c11), dt) * md1;
    highp float w3 = dot(abs(c00 - c11), dt) * md2;
    highp float w4 = dot(abs(c20 - c11), dt) * md1;
    highp float t1_1 = w1 + w3;
    highp float t2_1 = w2 + w4;
    highp float ww = max(t1_1, t2_1) + 9.9999997473787516355514526367188e-05;
    c11 = (((((c00 * w1) + (c20 * w2)) + (c22 * w3)) + (c02 * w4)) + (c11 * ww)) / vec3((t1_1 + t2_1) + ww);
    highp float lc1 = k / ((0.119999997317790985107421875 * dot((c10 + c12) + c11, dt)) + lum_add);
    highp float lc2 = k / ((0.119999997317790985107421875 * dot((c01 + c21) + c11, dt)) + lum_add);
    w1 = clamp((lc1 * dot(abs(c11 - c10), dt)) + mx, min_w, max_w);
    w2 = clamp((lc2 * dot(abs(c11 - c21), dt)) + mx, min_w, max_w);
    w3 = clamp((lc1 * dot(abs(c11 - c12), dt)) + mx, min_w, max_w);
    w4 = clamp((lc2 * dot(abs(c11 - c01), dt)) + mx, min_w, max_w);
    FragColor = vec4(((((c10 * w1) + (c21 * w2)) + (c12 * w3)) + (c01 * w4)) + (c11 * ((((1.0 - w1) - w2) - w3) - w4)), 1.0);
}

