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

in highp vec2 vTexCoord;
in highp vec4 t1;
in highp vec4 t2;
in highp vec4 t3;
in highp vec4 t4;
in highp vec4 t5;
in highp vec4 t6;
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
    mx = 1.0;
    k = -1.10000002384185791015625;
    max_w = 0.75;
    min_w = 0.02999999932944774627685546875;
    lum_add = 0.3300000131130218505859375;
    highp vec3 c = texture(Source, vTexCoord).xyz;
    highp vec3 i1 = texture(Source, t1.xy).xyz;
    highp vec3 i2 = texture(Source, t2.xy).xyz;
    highp vec3 i3 = texture(Source, t3.xy).xyz;
    highp vec3 i4 = texture(Source, t4.xy).xyz;
    highp vec3 o1 = texture(Source, t5.xy).xyz;
    highp vec3 o3 = texture(Source, t6.xy).xyz;
    highp vec3 o2 = texture(Source, t5.zw).xyz;
    highp vec3 o4 = texture(Source, t6.zw).xyz;
    highp vec3 s1 = texture(Source, t1.zw).xyz;
    highp vec3 s2 = texture(Source, t2.zw).xyz;
    highp vec3 s3 = texture(Source, t3.zw).xyz;
    highp vec3 s4 = texture(Source, t4.zw).xyz;
    highp float ko1 = dot(abs(o1 - c), dt);
    highp float ko2 = dot(abs(o2 - c), dt);
    highp float ko3 = dot(abs(o3 - c), dt);
    highp float ko4 = dot(abs(o4 - c), dt);
    highp float k1 = min(dot(abs(i1 - i3), dt), max(ko1, ko3));
    highp float k2 = min(dot(abs(i2 - i4), dt), max(ko2, ko4));
    highp float w1 = k2;
    if (ko3 < ko1)
    {
        w1 *= (ko3 / ko1);
    }
    highp float w2 = k1;
    if (ko4 < ko2)
    {
        w2 *= (ko4 / ko2);
    }
    highp float w3 = k2;
    if (ko1 < ko3)
    {
        w3 *= (ko1 / ko3);
    }
    highp float w4 = k1;
    if (ko2 < ko4)
    {
        w4 *= (ko2 / ko4);
    }
    c = (((((o1 * w1) + (o2 * w2)) + (o3 * w3)) + (o4 * w4)) + (c * 0.001000000047497451305389404296875)) / vec3((((w1 + w2) + w3) + w4) + 0.001000000047497451305389404296875);
    w1 = (k * dot(abs(i1 - c) + abs(i3 - c), dt)) / ((0.125 * dot(i1 + i3, dt)) + lum_add);
    w2 = (k * dot(abs(i2 - c) + abs(i4 - c), dt)) / ((0.125 * dot(i2 + i4, dt)) + lum_add);
    w3 = (k * dot(abs(s1 - c) + abs(s3 - c), dt)) / ((0.125 * dot(s1 + s3, dt)) + lum_add);
    w4 = (k * dot(abs(s2 - c) + abs(s4 - c), dt)) / ((0.125 * dot(s2 + s4, dt)) + lum_add);
    w1 = clamp(w1 + mx, min_w, max_w);
    w2 = clamp(w2 + mx, min_w, max_w);
    w3 = clamp(w3 + mx, min_w, max_w);
    w4 = clamp(w4 + mx, min_w, max_w);
    FragColor = vec4(((((((i1 + i3) * w1) + ((i2 + i4) * w2)) + ((s1 + s3) * w3)) + ((s2 + s4) * w4)) + c) / vec3((2.0 * (((w1 + w2) + w3) + w4)) + 1.0), 1.0);
}

