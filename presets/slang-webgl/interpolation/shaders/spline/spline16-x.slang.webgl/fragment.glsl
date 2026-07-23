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
    highp float Spline16_OutputGamma;
    highp float S16_ANTI_RINGING;
    highp float S16_LINEAR_GAMMA;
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
        return ((((x - 1.7999999523162841796875) * x) - 0.20000000298023223876953125) * x) + 1.0;
    }
    else
    {
        if ((x >= 1.0) && (x < 2.0))
        {
            return ((((((-0.3333333432674407958984375) * x) + 1.7999999523162841796875) * x) - 3.06666660308837890625) * x) + 1.60000002384185791015625;
        }
        else
        {
            return 0.0;
        }
    }
}

highp vec4 weight4(highp float x)
{
    highp float param = x - 2.0;
    highp float _65 = weight(param);
    highp float param_1 = x - 1.0;
    highp float _69 = weight(param_1);
    highp float param_2 = x;
    highp float _72 = weight(param_2);
    highp float param_3 = x + 1.0;
    highp float _76 = weight(param_3);
    return vec4(_65, _69, _72, _76);
}

void main()
{
    highp vec2 ps = params.SourceSize.zw;
    highp vec2 pos = vTexCoord + (ps * vec2(0.5, 0.0));
    highp vec2 fp = fract(pos / ps);
    highp vec2 xystart = ((vec2(-1.5) - fp) * ps) + pos;
    highp float ypos = xystart.y + (ps.y * 2.0);
    highp vec3 C0 = texture(Source, vec2(xystart.x, ypos)).xyz;
    highp vec3 C1 = texture(Source, vec2(xystart.x + ps.x, ypos)).xyz;
    highp vec3 C2 = texture(Source, vec2(xystart.x + (ps.x * 2.0), ypos)).xyz;
    highp vec3 C3 = texture(Source, vec2(xystart.x + (ps.x * 3.0), ypos)).xyz;
    highp float param = 1.0 - fp.x;
    highp vec4 w = weight4(param);
    highp float sum = dot(w, vec4(1.0));
    w /= vec4(sum);
    highp vec3 color = mat4x3(vec3(C0), vec3(C1), vec3(C2), vec3(C3)) * w;
    if (params.S16_ANTI_RINGING == 1.0)
    {
        highp vec3 aux = color;
        highp vec3 min_sample = min(min(C0, C1), min(C2, C3));
        highp vec3 max_sample = max(max(C0, C1), max(C2, C3));
        color = clamp(color, min_sample, max_sample);
        color = mix(aux, color, step(vec3(0.0), (C0 - C1) * (C2 - C3)));
    }
    color = mix(color, pow(color, vec3(1.0 / params.Spline16_OutputGamma, 1.0 / params.Spline16_OutputGamma, 1.0 / params.Spline16_OutputGamma)), vec3(params.S16_LINEAR_GAMMA));
    FragColor = vec4(color, 1.0);
}

