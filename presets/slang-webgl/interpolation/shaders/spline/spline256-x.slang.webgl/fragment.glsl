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
    highp float S256_ANTI_RINGING;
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
        return (((((1.1961524486541748046875 * x) - 2.1961524486541748046875) * x) - 2.7384112755157730134669691324234e-08) * x) + 1.0;
    }
    else
    {
        if ((x >= 1.0) && (x < 2.0))
        {
            return ((((((-0.588457167148590087890625) * x) + 3.157676219940185546875) * x) - 5.35382843017578125) * x) + 2.784609317779541015625;
        }
        else
        {
            if ((x >= 2.0) && (x < 3.0))
            {
                return (((((0.15767635405063629150390625 * x) - 1.31912434101104736328125) * x) + 3.599771022796630859375) * x) - 3.1844556331634521484375;
            }
            else
            {
                if ((x >= 3.0) && (x < 4.0))
                {
                    return ((((((-0.0422482080757617950439453125) * x) + 0.48019421100616455078125) * x) - 1.798175811767578125) * x) + 2.21348094940185546875;
                }
                else
                {
                    if ((x >= 4.0) && (x < 5.0))
                    {
                        return (((((0.011316484771668910980224609375 * x) - 0.16257290542125701904296875) * x) + 0.772850573062896728515625) * x) - 1.2144908905029296875;
                    }
                    else
                    {
                        if ((x >= 5.0) && (x < 6.0))
                        {
                            return ((((((-0.00301772914826869964599609375) * x) + 0.052405960857868194580078125) * x) - 0.30185222625732421875) * x) + 0.576328217983245849609375;
                        }
                        else
                        {
                            if ((x >= 6.0) && (x < 7.0))
                            {
                                return (((((0.0007544322870671749114990234375 * x) - 0.015364787541329860687255859375) * x) + 0.103929333388805389404296875) * x) - 0.2334010303020477294921875;
                            }
                            else
                            {
                                if ((x >= 7.0) && (x < 8.0))
                                {
                                    return ((((((-0.00012573871936183422803878784179688) * x) + 0.0029380139894783496856689453125) * x) - 0.02282036654651165008544921875) * x) + 0.0589082650840282440185546875;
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
        }
    }
}

highp vec4 weight4(highp float x)
{
    highp float param = x - 2.0;
    highp float _206 = weight(param);
    highp float param_1 = x - 1.0;
    highp float _210 = weight(param_1);
    highp float param_2 = x;
    highp float _213 = weight(param_2);
    highp float param_3 = x + 1.0;
    highp float _217 = weight(param_3);
    return vec4(_206, _210, _213, _217);
}

void main()
{
    highp vec2 ps = params.SourceSize.zw;
    highp vec2 pos = vTexCoord + (ps * vec2(0.5, 0.0));
    highp vec2 fp = fract(pos / ps);
    highp vec2 xystart = ((vec2(-7.5) - fp) * ps) + pos;
    highp float ypos = xystart.y + (ps.y * 8.0);
    highp vec3 C0 = texture(Source, vec2(xystart.x, ypos)).xyz;
    highp vec3 C1 = texture(Source, vec2(xystart.x + ps.x, ypos)).xyz;
    highp vec3 C2 = texture(Source, vec2(xystart.x + (ps.x * 2.0), ypos)).xyz;
    highp vec3 C3 = texture(Source, vec2(xystart.x + (ps.x * 3.0), ypos)).xyz;
    highp vec3 C4 = texture(Source, vec2(xystart.x + (ps.x * 4.0), ypos)).xyz;
    highp vec3 C5 = texture(Source, vec2(xystart.x + (ps.x * 5.0), ypos)).xyz;
    highp vec3 C6 = texture(Source, vec2(xystart.x + (ps.x * 6.0), ypos)).xyz;
    highp vec3 C7 = texture(Source, vec2(xystart.x + (ps.x * 7.0), ypos)).xyz;
    highp vec3 C8 = texture(Source, vec2(xystart.x + (ps.x * 8.0), ypos)).xyz;
    highp vec3 C9 = texture(Source, vec2(xystart.x + (ps.x * 9.0), ypos)).xyz;
    highp vec3 CA = texture(Source, vec2(xystart.x + (ps.x * 10.0), ypos)).xyz;
    highp vec3 CB = texture(Source, vec2(xystart.x + (ps.x * 11.0), ypos)).xyz;
    highp vec3 CC = texture(Source, vec2(xystart.x + (ps.x * 12.0), ypos)).xyz;
    highp vec3 CD = texture(Source, vec2(xystart.x + (ps.x * 13.0), ypos)).xyz;
    highp vec3 CE = texture(Source, vec2(xystart.x + (ps.x * 14.0), ypos)).xyz;
    highp vec3 CF = texture(Source, vec2(xystart.x + (ps.x * 15.0), ypos)).xyz;
    highp float param = (-5.0) - fp.x;
    highp vec4 w1 = weight4(param);
    highp float param_1 = (-1.0) - fp.x;
    highp vec4 w2 = weight4(param_1);
    highp float param_2 = 3.0 - fp.x;
    highp vec4 w3 = weight4(param_2);
    highp float param_3 = 7.0 - fp.x;
    highp vec4 w4 = weight4(param_3);
    highp vec3 _589 = (((mat4x3(vec3(C0), vec3(C1), vec3(C2), vec3(C3)) * w1) + (mat4x3(vec3(C4), vec3(C5), vec3(C6), vec3(C7)) * w2)) + (mat4x3(vec3(C8), vec3(C9), vec3(CA), vec3(CB)) * w3)) + (mat4x3(vec3(CC), vec3(CD), vec3(CE), vec3(CF)) * w4);
    highp vec3 color = _589;
    color /= vec3(dot(((w1 + w2) + w3) + w4, vec4(1.0)));
    if (params.S256_ANTI_RINGING == 1.0)
    {
        highp vec3 aux = color;
        highp vec3 min_sample = min(min(C6, C7), min(C8, C9));
        highp vec3 max_sample = max(max(C6, C7), max(C8, C9));
        color = clamp(color, min_sample, max_sample);
        color = mix(aux, color, step(vec3(0.0), (C6 - C7) * (C8 - C9)));
    }
    FragColor = vec4(color, 1.0);
}

