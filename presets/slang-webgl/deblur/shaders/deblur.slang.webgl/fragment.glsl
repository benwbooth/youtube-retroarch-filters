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

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp vec3 dt;
highp vec3 dtt;

void main()
{
    dt = vec3(1.0);
    dtt = vec3(9.9999997473787516355514526367188e-05);
    highp vec2 tex = vTexCoord;
    highp vec2 texsize = params.SourceSize.xy;
    highp float dx = params.OFFSET / texsize.x;
    highp float dy = params.OFFSET / texsize.y;
    highp vec4 yx = vec4(dx, dy, -dx, -dy);
    highp vec2 xx = vec2(dx, 0.0);
    highp vec2 yy = vec2(0.0, dy);
    highp vec3 c11 = texture(Source, tex).xyz;
    highp vec3 c00 = texture(Source, tex + yx.zw).xyz;
    highp vec3 c20 = texture(Source, tex + yx.xw).xyz;
    highp vec3 c22 = texture(Source, tex + yx.xy).xyz;
    highp vec3 c02 = texture(Source, tex + yx.zy).xyz;
    highp vec3 c10 = texture(Source, tex - yy).xyz;
    highp vec3 c21 = texture(Source, tex + xx).xyz;
    highp vec3 c12 = texture(Source, tex + yy).xyz;
    highp vec3 c01 = texture(Source, tex - xx).xyz;
    highp vec3 mn1 = min(min(c00, c01), c02);
    highp vec3 mn2 = min(min(c10, c11), c12);
    highp vec3 mn3 = min(min(c20, c21), c22);
    highp vec3 mx1 = max(max(c00, c01), c02);
    highp vec3 mx2 = max(max(c10, c11), c12);
    highp vec3 mx3 = max(max(c20, c21), c22);
    mn1 = min(min(mn1, mn2), mn3);
    mx1 = max(max(mx1, mx2), mx3);
    highp vec3 contrast = mx1 - mn1;
    highp vec3 dif1 = abs(c11 - mn1) + dtt;
    highp vec3 dif2 = abs(c11 - mx1) + dtt;
    highp float DB1 = params.DEBLUR;
    dif1 = vec3(pow(dif1.x, DB1), pow(dif1.y, DB1), pow(dif1.z, DB1));
    dif2 = vec3(pow(dif2.x, DB1), pow(dif2.y, DB1), pow(dif2.z, DB1));
    highp vec3 d11 = vec3(((dif1.x * mx1.x) + (dif2.x * mn1.x)) / (dif1.x + dif2.x), ((dif1.y * mx1.y) + (dif2.y * mn1.y)) / (dif1.y + dif2.y), ((dif1.z * mx1.z) + (dif2.z * mn1.z)) / (dif1.z + dif2.z));
    highp float k10 = 1.0 / (dot(abs(c10 - d11), dt) + 9.9999997473787516355514526367188e-05);
    highp float k01 = 1.0 / (dot(abs(c01 - d11), dt) + 9.9999997473787516355514526367188e-05);
    highp float k11 = 1.0 / (dot(abs(c11 - d11), dt) + 9.9999997473787516355514526367188e-05);
    highp float k21 = 1.0 / (dot(abs(c21 - d11), dt) + 9.9999997473787516355514526367188e-05);
    highp float k12 = 1.0 / (dot(abs(c12 - d11), dt) + 9.9999997473787516355514526367188e-05);
    highp float k00 = 1.0 / (dot(abs(c00 - d11), dt) + 9.9999997473787516355514526367188e-05);
    highp float k02 = 1.0 / (dot(abs(c02 - d11), dt) + 9.9999997473787516355514526367188e-05);
    highp float k20 = 1.0 / (dot(abs(c20 - d11), dt) + 9.9999997473787516355514526367188e-05);
    highp float k22 = 1.0 / (dot(abs(c22 - d11), dt) + 9.9999997473787516355514526367188e-05);
    highp float avg = ((((((((k10 + k01) + k11) + k21) + k12) + k00) + k02) + k20) + k22) / 30.0;
    k10 = max(k10 - avg, 0.0);
    k01 = max(k01 - avg, 0.0);
    k11 = max(k11 - avg, 0.0);
    k21 = max(k21 - avg, 0.0);
    k12 = max(k12 - avg, 0.0);
    k00 = max(k00 - avg, 0.0);
    k02 = max(k02 - avg, 0.0);
    k20 = max(k20 - avg, 0.0);
    k22 = max(k22 - avg, 0.0);
    d11 = ((((((((((c10 * k10) + (c01 * k01)) + (c11 * k11)) + (c21 * k21)) + (c12 * k12)) + (c00 * k00)) + (c02 * k02)) + (c20 * k20)) + (c22 * k22)) + (c11 * 9.9999997473787516355514526367188e-05)) / vec3(((((((((k10 + k01) + k11) + k21) + k12) + k00) + k02) + k20) + k22) + 9.9999997473787516355514526367188e-05);
    c11 = mix(c11, d11, clamp((contrast * 1.75) - vec3(0.125), vec3(0.0), vec3(1.0)));
    c11 = mix(d11, c11, vec3(params.SMART));
    FragColor = vec4(c11, 1.0);
}

