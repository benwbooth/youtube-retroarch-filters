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
    highp float S100_ANTI_RINGING;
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
        return (((((1.19607841968536376953125 * x) - 2.196004390716552734375) * x) - 7.399186142720282077789306640625e-05) * x) + 1.0;
    }
    else
    {
        if ((x >= 1.0) && (x < 2.0))
        {
            return ((((((-0.588235318660736083984375) * x) + 3.156492710113525390625) * x) - 5.3518314361572265625) * x) + 2.7835738658905029296875;
        }
        else
        {
            if ((x >= 2.0) && (x < 3.0))
            {
                return (((((0.15686275064945220947265625 * x) - 1.31231963634490966796875) * x) + 3.5812060832977294921875) * x) - 3.1680355072021484375;
            }
            else
            {
                if ((x >= 3.0) && (x < 4.0))
                {
                    return ((((((-0.0392156876623630523681640625) * x) + 0.4457269608974456787109375) * x) - 1.66910839080810546875) * x) + 2.054605960845947265625;
                }
                else
                {
                    if ((x >= 4.0) && (x < 5.0))
                    {
                        return (((((0.0065359477885067462921142578125 * x) - 0.0938956737518310546875) * x) + 0.4463682472705841064453125) * x) - 0.70144283771514892578125;
                    }
                    else
                    {
                        return 0.0;
                    }
                }
            }
        }
    }
}

highp vec4 weight4(highp float x)
{
    highp float param = x - 2.0;
    highp float _137 = weight(param);
    highp float param_1 = x - 1.0;
    highp float _141 = weight(param_1);
    highp float param_2 = x;
    highp float _144 = weight(param_2);
    highp float param_3 = x + 1.0;
    highp float _148 = weight(param_3);
    return vec4(_137, _141, _144, _148);
}

void main()
{
    highp vec2 ps = params.SourceSize.zw;
    highp vec2 pos = vTexCoord + (ps * vec2(0.0, 0.5));
    highp vec2 fp = fract(pos / ps);
    highp vec2 xystart = ((vec2(-4.5) - fp) * ps) + pos;
    highp float xpos = xystart.x + (ps.x * 5.0);
    highp vec3 C0 = texture(Source, vec2(xpos, xystart.y)).xyz;
    highp vec3 C1 = texture(Source, vec2(xpos, xystart.y + ps.y)).xyz;
    highp vec3 C2 = texture(Source, vec2(xpos, xystart.y + (ps.y * 2.0))).xyz;
    highp vec3 C3 = texture(Source, vec2(xpos, xystart.y + (ps.y * 3.0))).xyz;
    highp vec3 C4 = texture(Source, vec2(xpos, xystart.y + (ps.y * 4.0))).xyz;
    highp vec3 C5 = texture(Source, vec2(xpos, xystart.y + (ps.y * 5.0))).xyz;
    highp vec3 C6 = texture(Source, vec2(xpos, xystart.y + (ps.y * 6.0))).xyz;
    highp vec3 C7 = texture(Source, vec2(xpos, xystart.y + (ps.y * 7.0))).xyz;
    highp vec3 C8 = texture(Source, vec2(xpos, xystart.y + (ps.y * 8.0))).xyz;
    highp vec3 C9 = texture(Source, vec2(xpos, xystart.y + (ps.y * 9.0))).xyz;
    highp float param = (-2.0) - fp.y;
    highp vec4 w1 = weight4(param);
    highp float param_1 = 2.0 - fp.y;
    highp vec4 w2 = weight4(param_1);
    highp float param_2 = 6.0 - fp.y;
    highp vec4 w3 = weight4(param_2);
    highp vec3 color = ((mat4x3(vec3(C0), vec3(C1), vec3(C2), vec3(C3)) * w1) + (mat4x3(vec3(C4), vec3(C5), vec3(C6), vec3(C7)) * w2)) + (mat2x3(vec3(C8), vec3(C9)) * w3.xy);
    color /= vec3(dot((w1 + w2) + vec4(w3.xy, 0.0, 0.0), vec4(1.0)));
    if (params.S100_ANTI_RINGING == 1.0)
    {
        highp vec3 aux = color;
        highp vec3 min_sample = min(min(C3, C4), min(C5, C6));
        highp vec3 max_sample = max(max(C3, C4), max(C5, C6));
        color = clamp(color, min_sample, max_sample);
        color = mix(aux, color, step(vec3(0.0), (C3 - C4) * (C5 - C6)));
    }
    FragColor = vec4(color, 1.0);
}

