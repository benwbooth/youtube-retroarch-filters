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
    highp float Spline36_OutputGamma;
    highp float S36_ANTI_RINGING;
    highp float S36_LINEAR_GAMMA;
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
        return (((((1.18181812763214111328125 * x) - 2.1674640178680419921875) * x) - 0.01435406692326068878173828125) * x) + 1.0;
    }
    else
    {
        if ((x >= 1.0) && (x < 2.0))
        {
            return ((((((-0.545454561710357666015625) * x) + 2.9282295703887939453125) * x) - 4.9665069580078125) * x) + 2.583732128143310546875;
        }
        else
        {
            if ((x >= 2.0) && (x < 3.0))
            {
                return (((((0.0909090936183929443359375 * x) - 0.760765552520751953125) * x) + 2.0765550136566162109375) * x) - 1.8373205661773681640625;
            }
            else
            {
                return 0.0;
            }
        }
    }
}

highp vec3 weight3(highp float x)
{
    highp float param = x - 1.0;
    highp float _91 = weight(param);
    highp float param_1 = x;
    highp float _94 = weight(param_1);
    highp float param_2 = x + 1.0;
    highp float _98 = weight(param_2);
    return vec3(_91, _94, _98);
}

void main()
{
    highp vec2 ps = params.SourceSize.zw;
    highp vec2 pos = vTexCoord + (ps * vec2(0.5, 0.0));
    highp vec2 fp = fract(pos / ps);
    highp vec2 xystart = ((vec2(-2.5) - fp) * ps) + pos;
    highp float ypos = xystart.y + (ps.y * 3.0);
    highp vec3 C0 = texture(Source, vec2(xystart.x, ypos)).xyz;
    highp vec3 C1 = texture(Source, vec2(xystart.x + ps.x, ypos)).xyz;
    highp vec3 C2 = texture(Source, vec2(xystart.x + (ps.x * 2.0), ypos)).xyz;
    highp vec3 C3 = texture(Source, vec2(xystart.x + (ps.x * 3.0), ypos)).xyz;
    highp vec3 C4 = texture(Source, vec2(xystart.x + (ps.x * 4.0), ypos)).xyz;
    highp vec3 C5 = texture(Source, vec2(xystart.x + (ps.x * 5.0), ypos)).xyz;
    highp float param = (-1.0) - fp.x;
    highp vec3 w1 = weight3(param);
    highp float param_1 = 2.0 - fp.x;
    highp vec3 w2 = weight3(param_1);
    highp float sum = dot(w1, vec3(1.0)) + dot(w2, vec3(1.0));
    w1 /= vec3(sum);
    w2 /= vec3(sum);
    highp vec3 color = (mat3(vec3(C0), vec3(C1), vec3(C2)) * w1) + (mat3(vec3(C3), vec3(C4), vec3(C5)) * w2);
    if (params.S36_ANTI_RINGING == 1.0)
    {
        highp vec3 aux = color;
        highp vec3 min_sample = min(min(C1, C2), min(C3, C4));
        highp vec3 max_sample = max(max(C1, C2), max(C3, C4));
        color = clamp(color, min_sample, max_sample);
        color = mix(aux, color, step(vec3(0.0), (C1 - C2) * (C3 - C4)));
    }
    color = mix(color, pow(color, vec3(1.0 / params.Spline36_OutputGamma, 1.0 / params.Spline36_OutputGamma, 1.0 / params.Spline36_OutputGamma)), vec3(params.S36_LINEAR_GAMMA));
    FragColor = vec4(color, 1.0);
}

