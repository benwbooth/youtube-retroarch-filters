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
    highp float OFFSET;
    highp float DEBLUR;
    highp float SMART;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec4 t2;
in highp vec4 t1;
in highp vec4 t3;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp float min8(highp vec4 a4, highp vec4 b4)
{
    highp vec4 ab4 = min(a4, b4);
    highp vec2 ab2 = min(ab4.xy, ab4.zw);
    return min(ab2.x, ab2.y);
}

highp float max8(highp vec4 a4, highp vec4 b4)
{
    highp vec4 ab4 = max(a4, b4);
    highp vec2 ab2 = max(ab4.xy, ab4.zw);
    return max(ab2.x, ab2.y);
}

void main()
{
    highp vec3 c11 = texture(Source, t2.yw).xyz;
    highp vec3 c00 = texture(Source, t1.xw).xyz;
    highp vec3 c20 = texture(Source, t1.zw).xyz;
    highp vec3 c22 = texture(Source, t3.zw).xyz;
    highp vec3 c02 = texture(Source, t3.xw).xyz;
    highp vec3 c10 = texture(Source, t1.yw).xyz;
    highp vec3 c21 = texture(Source, t2.zw).xyz;
    highp vec3 c12 = texture(Source, t3.yw).xyz;
    highp vec3 c01 = texture(Source, t2.xw).xyz;
    highp mat4x3 chv = mat4x3(vec3(c10), vec3(c01), vec3(c21), vec3(c12));
    highp mat4x3 cdi = mat4x3(vec3(c00), vec3(c02), vec3(c20), vec3(c22));
    highp vec4 CHV = vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625) * chv;
    highp vec4 CDI = vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625) * cdi;
    highp float C11 = dot(c11, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    highp vec4 param = CHV;
    highp vec4 param_1 = CDI;
    highp float mn1 = min8(param, param_1);
    highp vec4 param_2 = CHV;
    highp vec4 param_3 = CDI;
    highp float mx1 = max8(param_2, param_3);
    highp vec2 mnmx = vec2(min(C11, mn1), max(C11, mx1));
    highp vec2 dif = abs(vec2(C11) - mnmx) + vec2(9.9999997473787516355514526367188e-05);
    dif = pow(dif, vec2(params.DEBLUR));
    highp float D11 = dot(dif, mnmx.yx) / (dif.x + dif.y);
    highp float k11 = 1.0 / (abs(C11 - D11) + 9.9999997473787516355514526367188e-05);
    highp vec4 khv = vec4(1.0) / (abs(CHV - vec4(D11)) + vec4(9.9999997473787516355514526367188e-05));
    highp vec4 kdi = vec4(1.0) / (abs(CDI - vec4(D11)) + vec4(9.9999997473787516355514526367188e-05));
    highp float avg = (dot(khv + kdi, vec4(1.0)) + k11) / 10.0;
    khv = max(khv - vec4(avg), vec4(0.0));
    kdi = max(kdi - vec4(avg), vec4(0.0));
    k11 = max(k11 - avg, 0.0);
    highp vec3 d11 = (((chv * khv) + (cdi * kdi)) + (c11 * (k11 + 9.9999997473787516355514526367188e-05))) / vec3((dot(khv + kdi, vec4(1.0)) + k11) + 9.9999997473787516355514526367188e-05);
    highp float contrast = mnmx.y - mnmx.x;
    c11 = mix(c11, d11, vec3(clamp((1.75 * contrast) - 0.125, 0.0, 1.0)));
    c11 = mix(d11, c11, vec3(params.SMART));
    FragColor = vec4(c11, 1.0);
}

