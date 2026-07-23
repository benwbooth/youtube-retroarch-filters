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
    highp float trY;
    highp float trU;
    highp float trV;
};

uniform Push registers;

uniform highp sampler2D Source;

in highp vec4 t1;
in highp vec4 t2;
in highp vec4 t3;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
highp vec3 yuv_threshold;

bool diff(highp vec3 yuv1, highp vec3 yuv2)
{
    bvec3 res = greaterThan(abs((yuv1 + vec3(0.0, 0.5, 0.5)) - (yuv2 + vec3(0.0, 0.5, 0.5))), yuv_threshold);
    return (res.x || res.y) || res.z;
}

void main()
{
    yuv_threshold = vec3(registers.trY / 255.0, registers.trU / 255.0, registers.trV / 255.0);
    highp vec3 w1 = mat3(vec3(0.2989999949932098388671875, -0.1689999997615814208984375, 0.5), vec3(0.58700001239776611328125, -0.3310000002384185791015625, -0.4189999997615814208984375), vec3(0.114000000059604644775390625, 0.5, -0.0810000002384185791015625)) * texture(Source, t1.xw).xyz;
    highp vec3 w2 = mat3(vec3(0.2989999949932098388671875, -0.1689999997615814208984375, 0.5), vec3(0.58700001239776611328125, -0.3310000002384185791015625, -0.4189999997615814208984375), vec3(0.114000000059604644775390625, 0.5, -0.0810000002384185791015625)) * texture(Source, t1.yw).xyz;
    highp vec3 w3 = mat3(vec3(0.2989999949932098388671875, -0.1689999997615814208984375, 0.5), vec3(0.58700001239776611328125, -0.3310000002384185791015625, -0.4189999997615814208984375), vec3(0.114000000059604644775390625, 0.5, -0.0810000002384185791015625)) * texture(Source, t1.zw).xyz;
    highp vec3 w4 = mat3(vec3(0.2989999949932098388671875, -0.1689999997615814208984375, 0.5), vec3(0.58700001239776611328125, -0.3310000002384185791015625, -0.4189999997615814208984375), vec3(0.114000000059604644775390625, 0.5, -0.0810000002384185791015625)) * texture(Source, t2.xw).xyz;
    highp vec3 w5 = mat3(vec3(0.2989999949932098388671875, -0.1689999997615814208984375, 0.5), vec3(0.58700001239776611328125, -0.3310000002384185791015625, -0.4189999997615814208984375), vec3(0.114000000059604644775390625, 0.5, -0.0810000002384185791015625)) * texture(Source, t2.yw).xyz;
    highp vec3 w6 = mat3(vec3(0.2989999949932098388671875, -0.1689999997615814208984375, 0.5), vec3(0.58700001239776611328125, -0.3310000002384185791015625, -0.4189999997615814208984375), vec3(0.114000000059604644775390625, 0.5, -0.0810000002384185791015625)) * texture(Source, t2.zw).xyz;
    highp vec3 w7 = mat3(vec3(0.2989999949932098388671875, -0.1689999997615814208984375, 0.5), vec3(0.58700001239776611328125, -0.3310000002384185791015625, -0.4189999997615814208984375), vec3(0.114000000059604644775390625, 0.5, -0.0810000002384185791015625)) * texture(Source, t3.xw).xyz;
    highp vec3 w8 = mat3(vec3(0.2989999949932098388671875, -0.1689999997615814208984375, 0.5), vec3(0.58700001239776611328125, -0.3310000002384185791015625, -0.4189999997615814208984375), vec3(0.114000000059604644775390625, 0.5, -0.0810000002384185791015625)) * texture(Source, t3.yw).xyz;
    highp vec3 w9 = mat3(vec3(0.2989999949932098388671875, -0.1689999997615814208984375, 0.5), vec3(0.58700001239776611328125, -0.3310000002384185791015625, -0.4189999997615814208984375), vec3(0.114000000059604644775390625, 0.5, -0.0810000002384185791015625)) * texture(Source, t3.zw).xyz;
    highp vec3 param = w5;
    highp vec3 param_1 = w1;
    highp vec3 param_2 = w5;
    highp vec3 param_3 = w2;
    highp vec3 param_4 = w5;
    highp vec3 param_5 = w3;
    highp vec3 pattern_1 = vec3(float(diff(param, param_1)), float(diff(param_2, param_3)), float(diff(param_4, param_5)));
    highp vec3 param_6 = w5;
    highp vec3 param_7 = w4;
    highp vec3 param_8 = w5;
    highp vec3 param_9 = w6;
    highp vec3 pattern_2 = vec3(float(diff(param_6, param_7)), 0.0, float(diff(param_8, param_9)));
    highp vec3 param_10 = w5;
    highp vec3 param_11 = w7;
    highp vec3 param_12 = w5;
    highp vec3 param_13 = w8;
    highp vec3 param_14 = w5;
    highp vec3 param_15 = w9;
    highp vec3 pattern_3 = vec3(float(diff(param_10, param_11)), float(diff(param_12, param_13)), float(diff(param_14, param_15)));
    highp vec3 param_16 = w4;
    highp vec3 param_17 = w2;
    highp vec3 param_18 = w2;
    highp vec3 param_19 = w6;
    highp vec3 param_20 = w8;
    highp vec3 param_21 = w4;
    highp vec3 param_22 = w6;
    highp vec3 param_23 = w8;
    highp vec4 _cross = vec4(float(diff(param_16, param_17)), float(diff(param_18, param_19)), float(diff(param_20, param_21)), float(diff(param_22, param_23)));
    highp vec2 index;
    index.x = (dot(pattern_1, vec3(1.0, 2.0, 4.0)) + dot(pattern_2, vec3(8.0, 0.0, 16.0))) + dot(pattern_3, vec3(32.0, 64.0, 128.0));
    index.y = dot(_cross, vec4(1.0, 2.0, 4.0, 8.0));
    FragColor = vec4(index / vec2(255.0, 15.0), 0.0, 1.0);
}

