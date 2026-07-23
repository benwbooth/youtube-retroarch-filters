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
    highp float cropOverscan_x;
    highp float signalResolutionY;
    highp float signalResolutionI;
    highp float signalResolutionQ;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float d(highp float x, highp float b)
{
    return (3.1415927410125732421875 * b) * min(abs(x) + 0.5, 1.0 / b);
}

highp float e(highp float x, highp float b)
{
    return (3.1415927410125732421875 * b) * min(max(abs(x) - 0.5, (-1.0) / b), 1.0 / b);
}

void main()
{
    highp float offset = fract((vTexCoord.x * params.SourceSize.x) - 0.5);
    highp vec3 YIQ = vec3(0.0);
    highp vec3 RGB = vec3(0.0);
    highp float Y = params.signalResolutionY * params.SourceSize.z;
    highp float I = params.signalResolutionI * params.SourceSize.z;
    highp float Q = params.signalResolutionQ * params.SourceSize.z;
    highp float range = ceil(0.5 + (params.SourceSize.x / min(min(params.signalResolutionY, params.signalResolutionI), params.signalResolutionQ)));
    highp float _111 = 1.0 - range;
    for (highp float i = _111; i < (range + 1.0); i += 1.0)
    {
        highp float X = offset - i;
        highp vec3 c = texture(Source, vec2(vTexCoord.x - (X * params.SourceSize.z), vTexCoord.y)).xyz;
        highp float param = X;
        highp float param_1 = Y;
        highp float param_2 = X;
        highp float param_3 = Y;
        highp float param_4 = X;
        highp float param_5 = Y;
        highp float param_6 = X;
        highp float param_7 = Y;
        c.x *= ((((d(param, param_1) + sin(d(param_2, param_3))) - e(param_4, param_5)) - sin(e(param_6, param_7))) / 6.283185482025146484375);
        highp float param_8 = X;
        highp float param_9 = I;
        highp float param_10 = X;
        highp float param_11 = I;
        highp float param_12 = X;
        highp float param_13 = I;
        highp float param_14 = X;
        highp float param_15 = I;
        c.y *= ((((d(param_8, param_9) + sin(d(param_10, param_11))) - e(param_12, param_13)) - sin(e(param_14, param_15))) / 6.283185482025146484375);
        highp float param_16 = X;
        highp float param_17 = Q;
        highp float param_18 = X;
        highp float param_19 = Q;
        highp float param_20 = X;
        highp float param_21 = Q;
        highp float param_22 = X;
        highp float param_23 = Q;
        c.z *= ((((d(param_16, param_17) + sin(d(param_18, param_19))) - e(param_20, param_21)) - sin(e(param_22, param_23))) / 6.283185482025146484375);
        YIQ += c;
    }
    RGB.x = (YIQ.x + (0.95599997043609619140625 * YIQ.y)) + (0.620999991893768310546875 * YIQ.z);
    RGB.y = (YIQ.x - (0.272000014781951904296875 * YIQ.y)) - (0.647000014781951904296875 * YIQ.z);
    RGB.z = (YIQ.x - (1.10599994659423828125 * YIQ.y)) + (1.70299994945526123046875 * YIQ.z);
    FragColor = vec4(clamp(RGB, vec3(0.0), vec3(1.0)), 1.0);
}

