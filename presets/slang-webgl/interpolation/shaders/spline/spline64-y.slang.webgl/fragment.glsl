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
    highp float S64_ANTI_RINGING;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float weight(inout highp float x)
{
    x = abs(x);
    if (x < 1.0)
    {
        return (((((1.1951220035552978515625 * x) - 2.194091320037841796875) * x) - 0.001030573737807571887969970703125) * x) + 1.0;
    }
    else
    {
        if ((x >= 1.0) && (x < 2.0))
        {
            return ((((((-0.585365831851959228515625) * x) + 3.14118862152099609375) * x) - 5.32600498199462890625) * x) + 2.770182132720947265625;
        }
        else
        {
            if ((x >= 2.0) && (x < 3.0))
            {
                return (((((0.14634145796298980712890625 * x) - 1.22432148456573486328125) * x) + 3.3411200046539306640625) * x) - 2.9556853771209716796875;
            }
            else
            {
                if ((x >= 3.0) && (x < 4.0))
                {
                    return ((((((-0.024390242993831634521484375) * x) + 0.2772243320941925048828125) * x) - 1.038131237030029296875) * x) + 1.2779114246368408203125;
                }
                else
                {
                    return 0.0;
                }
            }
        }
    }
}

highp vec4 weight4(highp float x)
{
    highp float param = x - 2.0;
    highp float _114 = weight(param);
    highp float param_1 = x - 1.0;
    highp float _118 = weight(param_1);
    highp float param_2 = x;
    highp float _121 = weight(param_2);
    highp float param_3 = x + 1.0;
    highp float _125 = weight(param_3);
    return vec4(_114, _118, _121, _125);
}

void main()
{
    highp vec2 ps = params.SourceSize.zw;
    highp vec2 pos = vTexCoord + (ps * vec2(0.0, 0.5));
    highp vec2 fp = fract(pos / ps);
    highp vec2 xystart = ((vec2(-3.5) - fp) * ps) + pos;
    highp float xpos = xystart.x + (ps.x * 4.0);
    highp vec3 C0 = texture(Source, vec2(xpos, xystart.y)).xyz;
    highp vec3 C1 = texture(Source, vec2(xpos, xystart.y + ps.y)).xyz;
    highp vec3 C2 = texture(Source, vec2(xpos, xystart.y + (ps.y * 2.0))).xyz;
    highp vec3 C3 = texture(Source, vec2(xpos, xystart.y + (ps.y * 3.0))).xyz;
    highp vec3 C4 = texture(Source, vec2(xpos, xystart.y + (ps.y * 4.0))).xyz;
    highp vec3 C5 = texture(Source, vec2(xpos, xystart.y + (ps.y * 5.0))).xyz;
    highp vec3 C6 = texture(Source, vec2(xpos, xystart.y + (ps.y * 6.0))).xyz;
    highp vec3 C7 = texture(Source, vec2(xpos, xystart.y + (ps.y * 7.0))).xyz;
    highp float param = (-1.0) - fp.y;
    highp vec4 w1 = weight4(param);
    highp float param_1 = 3.0 - fp.y;
    highp vec4 w2 = weight4(param_1);
    highp vec3 color = (mat4x3(vec3(C0), vec3(C1), vec3(C2), vec3(C3)) * w1) + (mat4x3(vec3(C4), vec3(C5), vec3(C6), vec3(C7)) * w2);
    color /= vec3(dot(w1 + w2, vec4(1.0)));
    if (params.S64_ANTI_RINGING == 1.0)
    {
        highp vec3 aux = color;
        highp vec3 min_sample = min(min(C2, C3), min(C4, C5));
        highp vec3 max_sample = max(max(C2, C3), max(C4, C5));
        color = clamp(color, min_sample, max_sample);
        color = mix(aux, color, step(vec3(0.0), (C2 - C3) * (C4 - C5)));
    }
    FragColor = vec4(color, 1.0);
}

