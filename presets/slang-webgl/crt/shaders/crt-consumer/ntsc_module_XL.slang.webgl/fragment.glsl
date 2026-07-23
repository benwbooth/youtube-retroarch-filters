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
    highp float N_SYSTEM;
    highp float Luma_bw;
    highp float Chroma_bw;
    highp float U_RADIUS;
    highp float uModePAL;
    highp float c_gain;
    highp float COMB;
    highp float SVIDEO;
    highp float RY_boost;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 ogl2pos;
in highp float cycles;
in highp vec2 invdims;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float sinc(highp float x)
{
    if (abs(x) < 9.9999997473787516355514526367188e-06)
    {
        return 1.0;
    }
    return sin(3.141592502593994140625 * x) / (3.141592502593994140625 * x);
}

highp float hamming(highp float x, highp float radius)
{
    highp float n = (x + radius) / (2.0 * radius);
    return 0.540000021457672119140625 - (0.4600000083446502685546875 * cos(6.28318500518798828125 * n));
}

highp float ntsc_filter_weight(highp float offset, highp float bandwidth, highp float radius)
{
    highp float x = offset / radius;
    highp float param = x * bandwidth;
    highp float param_1 = offset;
    highp float param_2 = radius;
    return sinc(param) * hamming(param_1, param_2);
}

highp vec3 filter_ntsc(highp vec2 uv, highp float bandwidth_luma, highp float bandwidth_chroma, highp float radius, highp vec2 one)
{
    highp vec3 signal = vec3(0.0);
    highp float total_luma = 0.0;
    highp float total_chroma = 0.0;
    highp float _105;
    if (params.N_SYSTEM == 0.0)
    {
        _105 = mod(floor(ogl2pos.y), 3.0);
    }
    else
    {
        _105 = 0.0;
    }
    highp float line = _105;
    highp float _123;
    if (params.N_SYSTEM == 0.0)
    {
        _123 = mod(float(params.FrameCount), 2.0);
    }
    else
    {
        _123 = 0.0;
    }
    highp float time = _123;
    highp float pal_alt = 0.0;
    if (params.uModePAL == 1.0)
    {
        if (mod(floor(ogl2pos.y), 2.0) < 0.5)
        {
            pal_alt = 3.141592502593994140625;
        }
    }
    highp float _151 = -radius;
    highp float _267;
    highp float _286;
    highp vec2 _307;
    for (highp float i = _151; i <= radius; i += 1.0)
    {
        highp vec3 tap1 = mat3(vec3(0.29890000820159912109375, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(0.595899999141693115234375, -0.2743999958038330078125, -0.3215999901294708251953125), vec3(0.21150000393390655517578125, -0.52289998531341552734375, 0.311399996280670166015625)) * texture(Source, uv + vec2(i * one.x, 0.0)).xyz;
        highp vec3 tap2 = mat3(vec3(0.29890000820159912109375, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(0.595899999141693115234375, -0.2743999958038330078125, -0.3215999901294708251953125), vec3(0.21150000393390655517578125, -0.52289998531341552734375, 0.311399996280670166015625)) * texture(Source, (uv + vec2(i * one.x, 0.0)) - vec2(0.0, one.y)).xyz;
        highp float phase = ((((floor(ogl2pos.x * 2.0) + i) + line) + time) * 3.141592502593994140625) * cycles;
        phase += pal_alt;
        highp vec3 carrier1 = vec3(1.0, cos(phase), sin(phase));
        highp vec3 carrier2 = vec3(1.0, -carrier1.y, -carrier1.z);
        tap1 *= carrier1;
        tap2 *= carrier2;
        highp float param = i;
        highp float param_1 = bandwidth_luma;
        highp float param_2 = radius;
        highp float wl = ntsc_filter_weight(param, param_1, param_2);
        highp float param_3 = i;
        highp float param_4 = bandwidth_chroma;
        highp float param_5 = radius;
        highp float wc = ntsc_filter_weight(param_3, param_4, param_5);
        if (params.SVIDEO == 0.0)
        {
            _267 = dot(tap1, vec3(1.0));
        }
        else
        {
            _267 = dot(vec2(1.0), tap1.yz);
        }
        highp float compo1 = _267;
        highp float compo2 = dot(tap2, vec3(1.0));
        if (params.SVIDEO == 0.0)
        {
            _286 = (compo1 + compo2) * 0.5;
        }
        else
        {
            _286 = tap1.x;
        }
        highp float luma = _286;
        signal.x += (luma * wl);
        if (params.SVIDEO == 0.0)
        {
            _307 = (((carrier1.yz * (compo1 - (luma * params.COMB))) * vec2(wc)) * params.c_gain) * vec2(params.RY_boost, 1.0);
        }
        else
        {
            _307 = (((carrier1.yz * compo1) * vec2(wc)) * params.c_gain) * vec2(params.RY_boost, 1.0);
        }
        highp vec3 _348 = signal;
        highp vec2 _350 = _348.yz + _307;
        signal.y = _350.x;
        signal.z = _350.y;
        total_luma += wl;
        total_chroma += wc;
    }
    signal /= vec3(total_luma, total_chroma, total_chroma);
    return signal;
}

void main()
{
    highp vec2 one = vec2(invdims.x * 0.5, invdims.y * ((params.OriginalSize.y < 300.0) ? 0.5 : 1.0));
    highp vec2 param = vTexCoord;
    highp float param_1 = params.Luma_bw;
    highp float param_2 = params.Chroma_bw;
    highp float param_3 = params.U_RADIUS;
    highp vec2 param_4 = one;
    highp vec3 rgb = filter_ntsc(param, param_1, param_2, param_3, param_4);
    FragColor = vec4(mat3(vec3(1.0, 0.95599997043609619140625, 0.620999991893768310546875), vec3(1.0, -0.272000014781951904296875, -0.64740002155303955078125), vec3(1.0, -1.10599994659423828125, 1.70459997653961181640625)) * rgb, 1.0);
}

