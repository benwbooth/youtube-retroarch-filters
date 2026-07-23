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
    int FrameDirection;
    highp float wiggle;
    highp float smear;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D play;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float onOff(highp float a, highp float b, highp float c, highp float framecount)
{
    return step(c, sin((framecount * 0.001000000047497451305389404296875) + (a * cos((framecount * 0.001000000047497451305389404296875) * b))));
}

highp vec2 jumpy(highp vec2 uv, highp float framecount)
{
    highp vec2 look = uv;
    highp float window = 1.0 / (1.0 + ((80.0 * (look.y - mod(framecount / 4.0, 1.0))) * (look.y - mod(framecount / 4.0, 1.0))));
    highp float param = 4.0;
    highp float param_1 = 4.0;
    highp float param_2 = 0.300000011920928955078125;
    highp float param_3 = framecount;
    look.x += (((((0.0500000007450580596923828125 * sin((look.y * 10.0) + framecount)) / 20.0) * onOff(param, param_1, param_2, param_3)) * (0.5 + cos(framecount * 20.0))) * window);
    highp float param_4 = 2.0;
    highp float param_5 = 3.0;
    highp float param_6 = 0.89999997615814208984375;
    highp float param_7 = framecount;
    highp float vShift = (((0.100000001490116119384765625 * params.wiggle) * 0.4000000059604644775390625) * onOff(param_4, param_5, param_6, param_7)) * ((sin(framecount) * sin(framecount * 20.0)) + (0.5 + ((0.100000001490116119384765625 * sin(framecount * 200.0)) * cos(framecount))));
    look.y = mod(look.y - (0.00999999977648258209228515625 * vShift), 1.0);
    return look;
}

highp vec2 Circle(highp float Start, highp float Points, highp float Point)
{
    highp float Rad = (6.283184051513671875 * (1.0 / Points)) * (Point + Start);
    return vec2(-(0.300000011920928955078125 + Rad), cos(Rad));
}

highp vec3 Blur(highp vec2 uv, highp float d)
{
    highp float t = sin((mod(float(params.FrameCount), 7.0) * 5.0) + (uv.y * 5.0)) / 10.0;
    highp float b = 1.0;
    t = 0.0;
    highp vec2 PixelOffset = vec2(d + (0.0005000000237487256526947021484375 * t), 0.0);
    highp float Start = 0.14285714924335479736328125;
    highp vec2 Scale = PixelOffset * 5.280000209808349609375;
    highp float param = Start;
    highp float param_1 = 14.0;
    highp float param_2 = 0.0;
    highp vec3 N0 = texture(Source, uv + (Circle(param, param_1, param_2) * Scale)).xyz;
    highp float param_3 = Start;
    highp float param_4 = 14.0;
    highp float param_5 = 1.0;
    highp vec3 N1 = texture(Source, uv + (Circle(param_3, param_4, param_5) * Scale)).xyz;
    highp float param_6 = Start;
    highp float param_7 = 14.0;
    highp float param_8 = 2.0;
    highp vec3 N2 = texture(Source, uv + (Circle(param_6, param_7, param_8) * Scale)).xyz;
    highp float param_9 = Start;
    highp float param_10 = 14.0;
    highp float param_11 = 3.0;
    highp vec3 N3 = texture(Source, uv + (Circle(param_9, param_10, param_11) * Scale)).xyz;
    highp float param_12 = Start;
    highp float param_13 = 14.0;
    highp float param_14 = 4.0;
    highp vec3 N4 = texture(Source, uv + (Circle(param_12, param_13, param_14) * Scale)).xyz;
    highp float param_15 = Start;
    highp float param_16 = 14.0;
    highp float param_17 = 5.0;
    highp vec3 N5 = texture(Source, uv + (Circle(param_15, param_16, param_17) * Scale)).xyz;
    highp float param_18 = Start;
    highp float param_19 = 14.0;
    highp float param_20 = 6.0;
    highp vec3 N6 = texture(Source, uv + (Circle(param_18, param_19, param_20) * Scale)).xyz;
    highp float param_21 = Start;
    highp float param_22 = 14.0;
    highp float param_23 = 7.0;
    highp vec3 N7 = texture(Source, uv + (Circle(param_21, param_22, param_23) * Scale)).xyz;
    highp float param_24 = Start;
    highp float param_25 = 14.0;
    highp float param_26 = 8.0;
    highp vec3 N8 = texture(Source, uv + (Circle(param_24, param_25, param_26) * Scale)).xyz;
    highp float param_27 = Start;
    highp float param_28 = 14.0;
    highp float param_29 = 9.0;
    highp vec3 N9 = texture(Source, uv + (Circle(param_27, param_28, param_29) * Scale)).xyz;
    highp float param_30 = Start;
    highp float param_31 = 14.0;
    highp float param_32 = 10.0;
    highp vec3 N10 = texture(Source, uv + (Circle(param_30, param_31, param_32) * Scale)).xyz;
    highp float param_33 = Start;
    highp float param_34 = 14.0;
    highp float param_35 = 11.0;
    highp vec3 N11 = texture(Source, uv + (Circle(param_33, param_34, param_35) * Scale)).xyz;
    highp float param_36 = Start;
    highp float param_37 = 14.0;
    highp float param_38 = 12.0;
    highp vec3 N12 = texture(Source, uv + (Circle(param_36, param_37, param_38) * Scale)).xyz;
    highp float param_39 = Start;
    highp float param_40 = 14.0;
    highp float param_41 = 13.0;
    highp vec3 N13 = texture(Source, uv + (Circle(param_39, param_40, param_41) * Scale)).xyz;
    highp vec3 N14 = texture(Source, uv).xyz;
    highp vec4 clr = texture(Source, uv);
    highp float W = 0.066666670143604278564453125;
    highp vec3 _455 = ((((((((((((((N0 * W) + (N1 * W)) + (N2 * W)) + (N3 * W)) + (N4 * W)) + (N5 * W)) + (N6 * W)) + (N7 * W)) + (N8 * W)) + (N9 * W)) + (N10 * W)) + (N11 * W)) + (N12 * W)) + (N13 * W)) + (N14 * W);
    clr.x = _455.x;
    clr.y = _455.y;
    clr.z = _455.z;
    return clr.xyz * b;
}

highp vec3 rgb2yiq(highp vec3 c)
{
    return vec3(((0.29890000820159912109375 * c.x) + (0.595899999141693115234375 * c.y)) + (0.21150000393390655517578125 * c.z), ((0.58700001239776611328125 * c.x) - (0.2743999958038330078125 * c.y)) - (0.52289998531341552734375 * c.z), ((0.114000000059604644775390625 * c.x) - (0.3215999901294708251953125 * c.y)) + (0.311399996280670166015625 * c.z));
}

highp vec3 yiq2rgb(highp vec3 c)
{
    return vec3(((1.0 * c.x) + (1.0 * c.y)) + (1.0 * c.z), ((0.95599997043609619140625 * c.x) - (0.272000014781951904296875 * c.y)) - (1.10599994659423828125 * c.z), ((0.620999991893768310546875 * c.x) - (0.64740002155303955078125 * c.y)) + (1.70459997653961181640625 * c.z));
}

void main()
{
    highp float d = 0.100000001490116119384765625 - (round(mod(mod(float(params.FrameCount), 7.0) / 3.0, 1.0)) * 0.100000001490116119384765625);
    highp vec2 param = vTexCoord;
    highp float param_1 = mod(float(params.FrameCount), 7.0);
    highp vec2 uv = jumpy(param, param_1);
    highp vec2 uv2 = uv;
    highp float s = ((9.9999997473787516355514526367188e-05 * params.wiggle) * (-d)) + ((9.9999997473787516355514526367188e-05 * params.wiggle) * sin(mod(float(params.FrameCount), 7.0)));
    highp float e = min(0.300000011920928955078125, pow((max(0.0, cos((uv.y * 4.0) + 0.300000011920928955078125) - 0.75) * (s + 0.5)) * 1.0, 3.0)) * 25.0;
    highp float r = mod(float(params.FrameCount), 7.0) * (2.0 * s);
    uv.x += abs(r * pow(min(0.0030000000260770320892333984375, (-uv.y) + (0.00999999977648258209228515625 * mod(mod(float(params.FrameCount), 7.0), 17.0))) * 3.0, 2.0));
    d = 0.05099999904632568359375 + abs(sin(s / 4.0));
    highp float c = max(9.9999997473787516355514526367188e-05, 0.00200000009499490261077880859375 * d) * params.smear;
    highp vec2 uvo = uv;
    highp vec2 param_2 = uv;
    highp float param_3 = c + (c * uv.x);
    highp vec3 _693 = Blur(param_2, param_3);
    highp vec4 final;
    final.x = _693.x;
    final.y = _693.y;
    final.z = _693.z;
    highp vec3 param_4 = final.xyz;
    highp float y = rgb2yiq(param_4).x;
    uv.x += (0.00999999977648258209228515625 * d);
    c *= 6.0;
    highp vec2 param_5 = uv;
    highp float param_6 = c;
    highp vec3 _718 = Blur(param_5, param_6);
    final.x = _718.x;
    final.y = _718.y;
    final.z = _718.z;
    highp vec3 param_7 = final.xyz;
    highp float i = rgb2yiq(param_7).y;
    uv.x += (0.004999999888241291046142578125 * d);
    c *= 2.5;
    highp vec2 param_8 = uv;
    highp float param_9 = c;
    highp vec3 _745 = Blur(param_8, param_9);
    final.x = _745.x;
    final.y = _745.y;
    final.z = _745.z;
    highp vec3 param_10 = final.xyz;
    highp float q = rgb2yiq(param_10).z;
    highp vec3 param_11 = vec3(y, i, q);
    final = vec4(yiq2rgb(param_11) - vec3(pow(s + (e * 2.0), 3.0)), 1.0);
    highp vec4 play_osd = texture(play, uv2);
    highp float _788;
    if (float(params.FrameDirection) > 0.5)
    {
        _788 = float(params.FrameCount);
    }
    else
    {
        _788 = 0.0;
    }
    highp float timer = _788;
    highp float _809;
    if (((mod(timer, 100.0) < 50.0) && (timer != 0.0)) && (timer < 500.0))
    {
        _809 = play_osd.w;
    }
    else
    {
        _809 = 0.0;
    }
    highp float show_overlay = _809;
    show_overlay = clamp(show_overlay, 0.0, 1.0);
    final = mix(final, play_osd, vec4(show_overlay));
    FragColor = final;
}

