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
    highp float magnitude;
    highp float always_on;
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
    highp float vShift = (0.4000000059604644775390625 * onOff(param_4, param_5, param_6, param_7)) * ((sin(framecount) * sin(framecount * 20.0)) + (0.5 + ((0.100000001490116119384765625 * sin(framecount * 200.0)) * cos(framecount))));
    look.y = mod(look.y - (0.00999999977648258209228515625 * vShift), 1.0);
    return look;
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

highp vec3 distort(highp sampler2D tex, highp vec2 uv, highp float magnitude, highp float framecount)
{
    highp float mag = params.magnitude * 9.9999997473787516355514526367188e-05;
    highp vec2 offset_x = vec2(uv.x);
    highp vec2 param = vec2(mod(framecount, 9847.0) * 0.02999999932944774627685546875, uv.y * 0.4199999868869781494140625);
    highp vec2 param_1 = vec2(mod(framecount, 5583.0) * 0.20000000298023223876953125, uv.y);
    offset_x.x += ((rand(param) * 0.001000000047497451305389404296875) + (sin(rand(param_1)) * mag));
    highp vec2 param_2 = vec2(mod(framecount, 5583.0) * 0.0040000001899898052215576171875, uv.y * 0.00200000009499490261077880859375);
    offset_x.y += ((rand(param_2) * 0.0040000001899898052215576171875) + (sin(mod(framecount, 9847.0) * 9.0) * mag));
    return vec3(texture(tex, vec2(offset_x.x, uv.y)).x, texture(tex, vec2(offset_x.y, uv.y)).y, texture(tex, uv).z);
}

highp float hash(highp float n)
{
    return fract(sin(n) * 43758.546875);
}

highp float n(highp vec3 x)
{
    highp vec3 p = floor(x);
    highp vec3 f = fract(x);
    f = (f * f) * (vec3(3.0) - (f * 2.0));
    highp float n_1 = (p.x + (p.y * 57.0)) + (113.0 * p.z);
    highp float param = n_1 + 0.0;
    highp float param_1 = n_1 + 1.0;
    highp float param_2 = n_1 + 57.0;
    highp float param_3 = n_1 + 58.0;
    highp float param_4 = n_1 + 113.0;
    highp float param_5 = n_1 + 114.0;
    highp float param_6 = n_1 + 170.0;
    highp float param_7 = n_1 + 171.0;
    highp float res = mix(mix(mix(hash(param), hash(param_1), f.x), mix(hash(param_2), hash(param_3), f.x), f.y), mix(mix(hash(param_4), hash(param_5), f.x), mix(hash(param_6), hash(param_7), f.x), f.y), f.z);
    return res;
}

highp vec4 hash42(highp vec2 p)
{
    highp vec4 p4 = fract(p.xyxy * vec4(443.897491455078125, 397.29730224609375, 491.187103271484375, 470.78271484375));
    p4 += vec4(dot(p4.wzxy, p4 + vec4(19.1900005340576171875)));
    return fract(vec4(p4.x * p4.y, p4.x * p4.z, p4.y * p4.w, p4.x * p4.w));
}

highp float nn(highp vec2 p, highp float framecount)
{
    highp float y = p.y;
    highp float s = mod(framecount * 0.1500000059604644775390625, 4837.0);
    highp vec3 param = vec3((y * 0.00999999977648258209228515625) + s, 1.0, 1.0);
    highp vec3 param_1 = vec3(((y * 0.010999999940395355224609375) + 1000.0) + s, 1.0, 1.0);
    highp vec3 param_2 = vec3(((y * 0.5099999904632568359375) + 421.0) + s, 1.0, 1.0);
    highp float v = ((n(param) + 0.0) * (n(param_1) + 0.0)) * (n(param_2) + 0.0);
    highp vec2 param_3 = vec2(p.x + (framecount * 0.00999999977648258209228515625), p.y);
    v *= (hash42(param_3).x + 0.300000011920928955078125);
    v = pow(v + 0.300000011920928955078125, 1.0);
    if (v < 0.9900000095367431640625)
    {
        v = 0.0;
    }
    return v;
}

void main()
{
    highp float timer = float(params.FrameCount);
    highp vec2 param = vTexCoord;
    highp float param_1 = timer;
    highp vec2 param_2 = jumpy(param, param_1);
    highp float param_3 = params.magnitude;
    highp float param_4 = timer;
    highp vec3 res = distort(Source, param_2, param_3, param_4);
    highp vec2 param_5 = ((-vTexCoord) * params.SourceSize.y) * 4.0;
    highp float param_6 = timer;
    highp float col = nn(param_5, param_6);
    highp vec2 param_7 = vTexCoord;
    highp float param_8 = timer;
    highp vec2 param_9 = jumpy(param_7, param_8);
    highp float param_10 = params.magnitude;
    highp float param_11 = timer;
    highp vec3 play_osd = distort(play, param_9, param_10, param_11);
    highp vec2 param_12 = vTexCoord;
    highp float param_13 = timer;
    highp float overlay_alpha = texture(play, jumpy(param_12, param_13)).w;
    highp float _562;
    if ((mod(timer, 100.0) < 50.0) && (timer < 500.0))
    {
        highp vec2 param_14 = vTexCoord;
        highp float param_15 = timer;
        _562 = texture(play, jumpy(param_14, param_15)).w;
    }
    else
    {
        _562 = 0.0;
    }
    highp float show_overlay = _562;
    show_overlay = clamp(show_overlay + (params.always_on * overlay_alpha), 0.0, 1.0);
    res = mix(res, play_osd, vec3(show_overlay));
    FragColor = vec4(res + clamp(vec3(col), vec3(0.0), vec3(0.5)), 1.0);
}

