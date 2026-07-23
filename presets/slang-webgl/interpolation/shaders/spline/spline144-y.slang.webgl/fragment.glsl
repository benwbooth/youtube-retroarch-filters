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
    highp float S144_ANTI_RINGING;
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
        return (((((1.19614708423614501953125 * x) - 2.196141719818115234375) * x) - 5.3123767429497092962265014648438e-06) * x) + 1.0;
    }
    else
    {
        if ((x >= 1.0) && (x < 2.0))
        {
            return ((((((-0.588441312313079833984375) * x) + 3.1575915813446044921875) * x) - 5.353685855865478515625) * x) + 2.78453540802001953125;
        }
        else
        {
            if ((x >= 2.0) && (x < 3.0))
            {
                return (((((0.15761820971965789794921875 * x) - 1.3186380863189697265625) * x) + 3.598444461822509765625) * x) - 3.183282375335693359375;
            }
            else
            {
                if ((x >= 3.0) && (x < 4.0))
                {
                    return ((((((-0.0420315228402614593505859375) * x) + 0.477731406688690185546875) * x) - 1.78895342350006103515625) * x) + 2.202128887176513671875;
                }
                else
                {
                    if ((x >= 4.0) && (x < 5.0))
                    {
                        return (((((0.010507880710065364837646484375 * x) - 0.15095649659633636474609375) * x) + 0.717627704143524169921875) * x) - 1.12771129608154296875;
                    }
                    else
                    {
                        if ((x >= 5.0) && (x < 6.0))
                        {
                            return ((((((-0.0017513134516775608062744140625) * x) + 0.0304133556783199310302734375) * x) - 0.175177395343780517578125) * x) + 0.334467232227325439453125;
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

highp vec4 weight4(highp float x)
{
    highp float param = x - 2.0;
    highp float _160 = weight(param);
    highp float param_1 = x - 1.0;
    highp float _164 = weight(param_1);
    highp float param_2 = x;
    highp float _167 = weight(param_2);
    highp float param_3 = x + 1.0;
    highp float _171 = weight(param_3);
    return vec4(_160, _164, _167, _171);
}

void main()
{
    highp vec2 ps = params.SourceSize.zw;
    highp vec2 pos = vTexCoord + (ps * vec2(0.0, 0.5));
    highp vec2 fp = fract(pos / ps);
    highp vec2 xystart = ((vec2(-5.5) - fp) * ps) + pos;
    highp float xpos = xystart.x + (ps.x * 6.0);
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
    highp vec3 CA = texture(Source, vec2(xpos, xystart.y + (ps.y * 10.0))).xyz;
    highp vec3 CB = texture(Source, vec2(xpos, xystart.y + (ps.y * 11.0))).xyz;
    highp float param = (-3.0) - fp.y;
    highp vec4 w1 = weight4(param);
    highp float param_1 = 1.0 - fp.y;
    highp vec4 w2 = weight4(param_1);
    highp float param_2 = 5.0 - fp.y;
    highp vec4 w3 = weight4(param_2);
    highp vec3 color = ((mat4x3(vec3(C0), vec3(C1), vec3(C2), vec3(C3)) * w1) + (mat4x3(vec3(C4), vec3(C5), vec3(C6), vec3(C7)) * w2)) + (mat4x3(vec3(C8), vec3(C9), vec3(CA), vec3(CB)) * w3);
    color /= vec3(dot((w1 + w2) + w3, vec4(1.0)));
    if (params.S144_ANTI_RINGING == 1.0)
    {
        highp vec3 aux = color;
        highp vec3 min_sample = min(min(C4, C5), min(C6, C7));
        highp vec3 max_sample = max(max(C4, C5), max(C6, C7));
        color = clamp(color, min_sample, max_sample);
        color = mix(aux, color, step(vec3(0.0), (C4 - C5) * (C6 - C7)));
    }
    FragColor = vec4(color, 1.0);
}

