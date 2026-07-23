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
    highp float CURVATURE;
    highp float SCANSPEED;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec2 curve(inout highp vec2 uv)
{
    uv = (uv - vec2(0.5)) * 2.0;
    uv *= 1.10000002384185791015625;
    uv.x *= (1.0 + pow(abs(uv.y) / 5.0, 2.0));
    uv.y *= (1.0 + pow(abs(uv.x) / 4.0, 2.0));
    uv = (uv / vec2(2.0)) + vec2(0.5);
    uv = (uv * 0.920000016689300537109375) + vec2(0.039999999105930328369140625);
    return uv;
}

highp vec3 sample_(highp sampler2D tex, highp vec2 tc)
{
    highp vec3 s = pow(texture(tex, tc).xyz, vec3(2.2000000476837158203125));
    return s;
}

highp vec3 blur(highp sampler2D tex, highp vec2 tc, highp float offs)
{
    highp vec4 xoffs = (vec4(-2.0, -1.0, 1.0, 2.0) * offs) / vec4(params.OutputSize.x);
    highp vec4 yoffs = (vec4(-2.0, -1.0, 1.0, 2.0) * offs) / vec4(params.OutputSize.y);
    highp vec3 color = vec3(0.0);
    highp vec2 param = tc + vec2(xoffs.x, yoffs.x);
    color += (sample_(tex, param) * 0.003659999929368495941162109375);
    highp vec2 param_1 = tc + vec2(xoffs.y, yoffs.x);
    color += (sample_(tex, param_1) * 0.01465000025928020477294921875);
    highp vec2 param_2 = tc + vec2(0.0, yoffs.x);
    color += (sample_(tex, param_2) * 0.0256399996578693389892578125);
    highp vec2 param_3 = tc + vec2(xoffs.z, yoffs.x);
    color += (sample_(tex, param_3) * 0.01465000025928020477294921875);
    highp vec2 param_4 = tc + vec2(xoffs.w, yoffs.x);
    color += (sample_(tex, param_4) * 0.003659999929368495941162109375);
    highp vec2 param_5 = tc + vec2(xoffs.x, yoffs.y);
    color += (sample_(tex, param_5) * 0.01465000025928020477294921875);
    highp vec2 param_6 = tc + vec2(xoffs.y, yoffs.y);
    color += (sample_(tex, param_6) * 0.058609999716281890869140625);
    highp vec2 param_7 = tc + vec2(0.0, yoffs.y);
    color += (sample_(tex, param_7) * 0.09523999691009521484375);
    highp vec2 param_8 = tc + vec2(xoffs.z, yoffs.y);
    color += (sample_(tex, param_8) * 0.058609999716281890869140625);
    highp vec2 param_9 = tc + vec2(xoffs.w, yoffs.y);
    color += (sample_(tex, param_9) * 0.01465000025928020477294921875);
    highp vec2 param_10 = tc + vec2(xoffs.x, 0.0);
    color += (sample_(tex, param_10) * 0.0256399996578693389892578125);
    highp vec2 param_11 = tc + vec2(xoffs.y, 0.0);
    color += (sample_(tex, param_11) * 0.09523999691009521484375);
    highp vec2 param_12 = tc + vec2(0.0);
    color += (sample_(tex, param_12) * 0.15017999708652496337890625);
    highp vec2 param_13 = tc + vec2(xoffs.z, 0.0);
    color += (sample_(tex, param_13) * 0.09523999691009521484375);
    highp vec2 param_14 = tc + vec2(xoffs.w, 0.0);
    color += (sample_(tex, param_14) * 0.0256399996578693389892578125);
    highp vec2 param_15 = tc + vec2(xoffs.x, yoffs.z);
    color += (sample_(tex, param_15) * 0.01465000025928020477294921875);
    highp vec2 param_16 = tc + vec2(xoffs.y, yoffs.z);
    color += (sample_(tex, param_16) * 0.058609999716281890869140625);
    highp vec2 param_17 = tc + vec2(0.0, yoffs.z);
    color += (sample_(tex, param_17) * 0.09523999691009521484375);
    highp vec2 param_18 = tc + vec2(xoffs.z, yoffs.z);
    color += (sample_(tex, param_18) * 0.058609999716281890869140625);
    highp vec2 param_19 = tc + vec2(xoffs.w, yoffs.z);
    color += (sample_(tex, param_19) * 0.01465000025928020477294921875);
    highp vec2 param_20 = tc + vec2(xoffs.x, yoffs.w);
    color += (sample_(tex, param_20) * 0.003659999929368495941162109375);
    highp vec2 param_21 = tc + vec2(xoffs.y, yoffs.w);
    color += (sample_(tex, param_21) * 0.01465000025928020477294921875);
    highp vec2 param_22 = tc + vec2(0.0, yoffs.w);
    color += (sample_(tex, param_22) * 0.0256399996578693389892578125);
    highp vec2 param_23 = tc + vec2(xoffs.z, yoffs.w);
    color += (sample_(tex, param_23) * 0.01465000025928020477294921875);
    highp vec2 param_24 = tc + vec2(xoffs.w, yoffs.w);
    color += (sample_(tex, param_24) * 0.003659999929368495941162109375);
    return color;
}

highp float rand(highp vec2 co)
{
    highp float a = 12.98980045318603515625;
    highp float b = 78.233001708984375;
    highp float c = 43758.546875;
    highp float dt = dot(co, vec2(a, b));
    highp float sn = mod(dt, 3.1400001049041748046875);
    return fract(sin(sn) * c);
}

void main()
{
    highp vec2 q = (vTexCoord * params.OutputSize.xy) / params.OutputSize.xy;
    highp vec2 uv = q;
    highp vec2 param = uv;
    highp vec2 _454 = curve(param);
    uv = mix(uv, _454, vec2(params.CURVATURE));
    highp vec3 oricol = texture(Source, vec2(q.x, q.y)).xyz;
    highp float x = ((sin((0.100000001490116119384765625 * (float(params.FrameCount) / 60.0)) + (uv.y * 21.0)) * sin((0.23000000417232513427734375 * (float(params.FrameCount) / 60.0)) + (uv.y * 29.0))) * sin((0.300000011920928955078125 + (0.10999999940395355224609375 * (float(params.FrameCount) / 60.0))) + (uv.y * 31.0))) * 0.001700000022538006305694580078125;
    highp float o = (2.0 * mod((vTexCoord * params.OutputSize.xy).y, 2.0)) / params.OutputSize.x;
    x += o;
    highp vec2 param_1 = vec2(uv.x + 0.000899999984540045261383056640625, uv.y + 0.000899999984540045261383056640625);
    highp float param_2 = 1.2000000476837158203125;
    highp vec3 col;
    col.x = (1.0 * blur(Source, param_1, param_2).x) + 0.004999999888241291046142578125;
    highp vec2 param_3 = vec2(uv.x + 0.0, uv.y - 0.00150000001303851604461669921875);
    highp float param_4 = 1.2000000476837158203125;
    col.y = (1.0 * blur(Source, param_3, param_4).y) + 0.004999999888241291046142578125;
    highp vec2 param_5 = vec2(uv.x - 0.00150000001303851604461669921875, uv.y + 0.0);
    highp float param_6 = 1.2000000476837158203125;
    col.z = (1.0 * blur(Source, param_5, param_6).z) + 0.004999999888241291046142578125;
    highp vec2 param_7 = vec2(uv.x + 0.000899999984540045261383056640625, uv.y + 0.000899999984540045261383056640625);
    highp float param_8 = 2.25;
    col.x += ((0.20000000298023223876953125 * blur(Source, param_7, param_8).x) - 0.004999999888241291046142578125);
    highp vec2 param_9 = vec2(uv.x + 0.0, uv.y - 0.00150000001303851604461669921875);
    highp float param_10 = 1.75;
    col.y += ((0.20000000298023223876953125 * blur(Source, param_9, param_10).y) - 0.004999999888241291046142578125);
    highp vec2 param_11 = vec2(uv.x - 0.00150000001303851604461669921875, uv.y + 0.0);
    highp float param_12 = 1.25;
    col.z += ((0.20000000298023223876953125 * blur(Source, param_11, param_12).z) - 0.004999999888241291046142578125);
    highp float ghs = 0.0500000007450580596923828125;
    highp vec2 param_13 = vec2(0.0074999998323619365692138671875, -0.020250000059604644775390625) + vec2(uv.x + 0.001000000047497451305389404296875, uv.y + 0.001000000047497451305389404296875);
    highp float param_14 = 7.0;
    col.x += ((ghs * 0.7009999752044677734375) * blur(Source, param_13, param_14).x);
    highp vec2 param_15 = vec2(-0.0164999999105930328369140625, -0.014999999664723873138427734375) + vec2(uv.x + 0.0, uv.y - 0.00200000009499490261077880859375);
    highp float param_16 = 5.0;
    col.y += ((ghs * 0.41299998760223388671875) * blur(Source, param_15, param_16).y);
    highp vec2 param_17 = vec2(-0.014999999664723873138427734375, -0.0) + vec2(uv.x - 0.00200000009499490261077880859375, uv.y + 0.0);
    highp float param_18 = 3.0;
    col.z += ((ghs * 0.885999977588653564453125) * blur(Source, param_17, param_18).z);
    col = clamp((col * 0.4000000059604644775390625) + (((col * 0.60000002384185791015625) * col) * 1.0), vec3(0.0), vec3(1.0));
    highp float vig = 0.0 + ((((16.0 * uv.x) * uv.y) * (1.0 - uv.x)) * (1.0 - uv.y));
    vig = pow(vig, 0.300000011920928955078125);
    col *= vec3(vig);
    col *= vec3(0.949999988079071044921875, 1.0499999523162841796875, 0.949999988079071044921875);
    col = mix(col, col * col, vec3(0.300000011920928955078125)) * 3.7999999523162841796875;
    highp float scans = clamp(0.3499999940395355224609375 + (0.1500000059604644775390625 * sin((3.5 * ((float(params.FrameCount) / 60.0) * params.SCANSPEED)) + ((uv.y * params.OutputSize.y) * 1.5))), 0.0, 1.0);
    highp float s = pow(scans, 0.89999997615814208984375);
    col *= vec3(s);
    col *= (1.0 + (0.00150000001303851604461669921875 * sin(300.0 * (float(params.FrameCount) / 60.0))));
    col *= (vec3(1.0) - (vec3(clamp((mod((vTexCoord * params.OutputSize.xy).x + o, 2.0) - 1.0) * 2.0, 0.0, 1.0)) * 0.1500000059604644775390625));
    highp vec2 param_19 = uv + vec2(9.9999997473787516355514526367188e-05 * (float(params.FrameCount) / 60.0));
    highp vec2 param_20 = (uv + vec2(9.9999997473787516355514526367188e-05 * (float(params.FrameCount) / 60.0))) + vec2(0.300000011920928955078125);
    highp vec2 param_21 = (uv + vec2(9.9999997473787516355514526367188e-05 * (float(params.FrameCount) / 60.0))) + vec2(0.5);
    col *= (vec3(1.0) - (vec3(rand(param_19), rand(param_20), rand(param_21)) * 0.25));
    col = pow(col, vec3(0.449999988079071044921875));
    bool _867 = uv.x < 0.0;
    bool _874;
    if (!_867)
    {
        _874 = uv.x > 1.0;
    }
    else
    {
        _874 = _867;
    }
    if (_874)
    {
        col *= 0.0;
    }
    bool _881 = uv.y < 0.0;
    bool _888;
    if (!_881)
    {
        _888 = uv.y > 1.0;
    }
    else
    {
        _888 = _881;
    }
    if (_888)
    {
        col *= 0.0;
    }
    highp float comp = smoothstep(0.100000001490116119384765625, 0.89999997615814208984375, sin(float(params.FrameCount) / 60.0));
    FragColor = vec4(col, 1.0);
}

