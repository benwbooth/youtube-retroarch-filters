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
    highp float CURVE_HEIGHT;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float CtG(highp vec3 RGB)
{
    return sqrt(0.3333333432674407958984375 * (((RGB * RGB).x + (RGB * RGB).y) + (RGB * RGB).z));
}

void main()
{
    highp vec2 tex = vTexCoord;
    highp float px = params.SourceSize.z;
    highp float py = params.SourceSize.w;
    highp vec3 c19 = clamp(texture(Source, vTexCoord + vec2((-3.0) * px, 0.0)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c21 = clamp(texture(Source, vTexCoord + vec2((-2.0) * px, -py)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c10 = clamp(texture(Source, vTexCoord + vec2((-2.0) * px, 0.0)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c20 = clamp(texture(Source, vTexCoord + vec2((-2.0) * px, py)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c24 = clamp(texture(Source, vTexCoord + vec2(-px, (-2.0) * py)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c1 = clamp(texture(Source, vTexCoord + vec2(-px, -py)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c4 = clamp(texture(Source, vTexCoord + vec2(-px, 0.0)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c6 = clamp(texture(Source, vTexCoord + vec2(-px, py)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c15 = clamp(texture(Source, vTexCoord + vec2(-px, 2.0 * py)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c22 = clamp(texture(Source, vTexCoord + vec2(0.0, (-3.0) * py)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c9 = clamp(texture(Source, vTexCoord + vec2(0.0, (-2.0) * py)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c2 = clamp(texture(Source, vTexCoord + vec2(0.0, -py)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c0 = clamp(texture(Source, vTexCoord).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c7 = clamp(texture(Source, vTexCoord + vec2(0.0, py)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c12 = clamp(texture(Source, vTexCoord + vec2(0.0, 2.0 * py)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c13 = clamp(texture(Source, vTexCoord + vec2(0.0, 3.0 * py)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c23 = clamp(texture(Source, vTexCoord + vec2(px, (-2.0) * py)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c3 = clamp(texture(Source, vTexCoord + vec2(px, -py)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c5 = clamp(texture(Source, vTexCoord + vec2(px, 0.0)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c8 = clamp(texture(Source, vTexCoord + vec2(px, py)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c14 = clamp(texture(Source, vTexCoord + vec2(px, 2.0 * py)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c18 = clamp(texture(Source, vTexCoord + vec2(2.0 * px, -py)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c11 = clamp(texture(Source, vTexCoord + vec2(2.0 * px, 0.0)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c17 = clamp(texture(Source, vTexCoord + vec2(2.0 * px, py)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 c16 = clamp(texture(Source, vTexCoord + vec2(3.0 * px, 0.0)).xyz, vec3(0.0), vec3(1.0));
    highp vec3 blur = ((((((c2 + c4) + c5) + c7) * 2.0) + (((c1 + c3) + c6) + c8)) + (c0 * 4.0)) / vec3(16.0);
    highp float blur_Y = ((blur.x * 0.3333333432674407958984375) + (blur.y * 0.3333333432674407958984375)) + (blur.z * 0.3333333432674407958984375);
    highp float _480 = length(((((((((abs(blur - c0) + abs(blur - c1)) + abs(blur - c2)) + abs(blur - c3)) + abs(blur - c4)) + abs(blur - c5)) + abs(blur - c6)) + abs(blur - c7)) + abs(blur - c8)) + ((((abs(blur - c9) + abs(blur - c10)) + abs(blur - c11)) + abs(blur - c12)) * 0.25));
    highp float edge = _480 * 0.3333333432674407958984375;
    edge *= min(0.800000011920928955078125 + (2.7000000476837158203125 * pow(2.0, (-7.400000095367431640625) * blur_Y)), 3.2000000476837158203125);
    highp vec3 param = c0;
    highp float c0_Y = CtG(param);
    highp vec3 param_1 = c1;
    highp vec3 param_2 = c2;
    highp vec3 param_3 = c3;
    highp vec3 param_4 = c4;
    highp vec3 param_5 = c5;
    highp vec3 param_6 = c6;
    highp vec3 param_7 = c7;
    highp vec3 param_8 = c8;
    highp vec3 param_9 = c9;
    highp vec3 param_10 = c10;
    highp vec3 param_11 = c11;
    highp vec3 param_12 = c12;
    highp vec3 param_13 = c13;
    highp vec3 param_14 = c14;
    highp vec3 param_15 = c15;
    highp vec3 param_16 = c16;
    highp vec3 param_17 = c17;
    highp vec3 param_18 = c18;
    highp vec3 param_19 = c19;
    highp vec3 param_20 = c20;
    highp vec3 param_21 = c21;
    highp vec3 param_22 = c22;
    highp vec3 param_23 = c23;
    highp vec3 param_24 = c24;
    highp float kernel[25] = float[](c0_Y, CtG(param_1), CtG(param_2), CtG(param_3), CtG(param_4), CtG(param_5), CtG(param_6), CtG(param_7), CtG(param_8), CtG(param_9), CtG(param_10), CtG(param_11), CtG(param_12), CtG(param_13), CtG(param_14), CtG(param_15), CtG(param_16), CtG(param_17), CtG(param_18), CtG(param_19), CtG(param_20), CtG(param_21), CtG(param_22), CtG(param_23), CtG(param_24));
    highp float mdiff_c0 = 0.02999999932944774627685546875 + (4.0 * ((((abs(kernel[0] - kernel[2]) + abs(kernel[0] - kernel[4])) + abs(kernel[0] - kernel[5])) + abs(kernel[0] - kernel[7])) + (0.25 * (((abs(kernel[0] - kernel[1]) + abs(kernel[0] - kernel[3])) + abs(kernel[0] - kernel[6])) + abs(kernel[0] - kernel[8])))));
    highp float mdiff_c9 = (((abs(kernel[9] - kernel[2]) + abs(kernel[9] - kernel[24])) + abs(kernel[9] - kernel[23])) + abs(kernel[9] - kernel[22])) + (0.5 * (abs(kernel[9] - kernel[1]) + abs(kernel[9] - kernel[3])));
    highp float mdiff_c10 = (((abs(kernel[10] - kernel[20]) + abs(kernel[10] - kernel[19])) + abs(kernel[10] - kernel[21])) + abs(kernel[10] - kernel[4])) + (0.5 * (abs(kernel[10] - kernel[1]) + abs(kernel[10] - kernel[6])));
    highp float mdiff_c11 = (((abs(kernel[11] - kernel[17]) + abs(kernel[11] - kernel[5])) + abs(kernel[11] - kernel[18])) + abs(kernel[11] - kernel[16])) + (0.5 * (abs(kernel[11] - kernel[3]) + abs(kernel[11] - kernel[8])));
    highp float mdiff_c12 = (((abs(kernel[12] - kernel[13]) + abs(kernel[12] - kernel[15])) + abs(kernel[12] - kernel[7])) + abs(kernel[12] - kernel[14])) + (0.5 * (abs(kernel[12] - kernel[6]) + abs(kernel[12] - kernel[8])));
    highp vec4 weights = vec4(min(mdiff_c0 / mdiff_c9, 2.0), min(mdiff_c0 / mdiff_c10, 2.0), min(mdiff_c0 / mdiff_c11, 2.0), min(mdiff_c0 / mdiff_c12, 2.0));
    highp float neg_laplace = (((0.25 * (((kernel[2] + kernel[4]) + kernel[5]) + kernel[7])) + (((kernel[1] + kernel[3]) + kernel[6]) + kernel[8])) + ((((kernel[9] * weights.x) + (kernel[10] * weights.y)) + (kernel[11] * weights.z)) + (kernel[12] * weights.w))) / ((((5.0 + weights.x) + weights.y) + weights.z) + weights.w);
    highp float sharpen_val = (0.00999999977648258209228515625 + (params.CURVE_HEIGHT / (((params.CURVE_HEIGHT * 1.5) * pow(edge, 3.5)) + 0.5))) - (params.CURVE_HEIGHT / ((8192.0 * pow(edge * 2.2000000476837158203125, 4.5)) + 0.5));
    highp float sharpdiff = (c0_Y - neg_laplace) * (sharpen_val * 0.800000011920928955078125);
    for (int i = 0; i < 2; i++)
    {
        int _961 = 1 + i;
        for (int i1 = _961; i1 < (25 - i); i1++)
        {
            highp float temp = kernel[i1 - 1];
            kernel[i1 - 1] = min(kernel[i1 - 1], kernel[i1]);
            kernel[i1] = max(temp, kernel[i1]);
        }
        int _999 = 23 - i;
        for (int i2 = _999; i2 > i; i2--)
        {
            highp float temp_1 = kernel[i2 - 1];
            kernel[i2 - 1] = min(kernel[i2 - 1], kernel[i2]);
            kernel[i2] = max(temp_1, kernel[i2]);
        }
    }
    highp float nmax = max((kernel[23] + kernel[24]) / 2.0, c0_Y);
    highp float nmin = min((kernel[0] + kernel[1]) / 2.0, c0_Y);
    highp float nmax_scale = max(1.0 / ((nmax - c0_Y) + 0.0040000001899898052215576171875), 10.0);
    highp float nmin_scale = max(1.0 / ((c0_Y - nmin) + 0.01600000075995922088623046875), 10.0);
    sharpdiff = mix(tanh(max(sharpdiff, 0.0) * nmax_scale) / nmax_scale, max(sharpdiff, 0.0), 0.166999995708465576171875) + mix(tanh(min(sharpdiff, 0.0) * nmin_scale) / nmin_scale, min(sharpdiff, 0.0), 0.25);
    FragColor = c0.xyzz + vec4(sharpdiff);
}

