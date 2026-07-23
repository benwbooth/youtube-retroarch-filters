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
    highp float Lanczos4_OutputGamma;
    highp float L4_ANTI_RINGING;
    highp float L4_LINEAR_GAMMA;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 weight4(highp float x)
{
    highp vec4 Sample = max(abs(vec4(x - 1.5, x - 0.5, x + 0.5, x + 1.5) * 6.283185482025146484375), vec4(9.9999997473787516355514526367188e-06));
    return (sin(Sample) * sin(Sample / vec4(4.0))) / (Sample * Sample);
}

void main()
{
    highp vec2 ps = params.SourceSize.zw;
    highp vec2 pos = vTexCoord + (ps * vec2(0.5, 0.0));
    highp vec2 fp = fract(pos / ps);
    highp vec2 xystart = ((vec2(-3.5) - fp) * ps) + pos;
    highp float ypos = xystart.y + (ps.y * 4.0);
    highp vec3 C0 = texture(Source, vec2(xystart.x, ypos)).xyz;
    highp vec3 C1 = texture(Source, vec2(xystart.x + ps.x, ypos)).xyz;
    highp vec3 C2 = texture(Source, vec2(xystart.x + (ps.x * 2.0), ypos)).xyz;
    highp vec3 C3 = texture(Source, vec2(xystart.x + (ps.x * 3.0), ypos)).xyz;
    highp vec3 C4 = texture(Source, vec2(xystart.x + (ps.x * 4.0), ypos)).xyz;
    highp vec3 C5 = texture(Source, vec2(xystart.x + (ps.x * 5.0), ypos)).xyz;
    highp vec3 C6 = texture(Source, vec2(xystart.x + (ps.x * 6.0), ypos)).xyz;
    highp vec3 C7 = texture(Source, vec2(xystart.x + (ps.x * 7.0), ypos)).xyz;
    highp float param = 0.0 - (fp.x * 0.5);
    highp vec4 w1 = weight4(param);
    highp float param_1 = 0.5 - (fp.x * 0.5);
    highp vec4 w2 = weight4(param_1);
    highp vec3 color = (mat4x3(vec3(C0), vec3(C2), vec3(C4), vec3(C6)) * w1) + (mat4x3(vec3(C1), vec3(C3), vec3(C5), vec3(C7)) * w2);
    color /= vec3(dot(w1 + w2, vec4(1.0)));
    if (params.L4_ANTI_RINGING == 1.0)
    {
        highp vec3 aux = color;
        highp vec3 min_sample = min(min(C2, C3), min(C4, C5));
        highp vec3 max_sample = max(max(C2, C3), max(C4, C5));
        color = clamp(color, min_sample, max_sample);
        color = mix(aux, color, step(vec3(0.0), (C2 - C3) * (C4 - C5)));
    }
    color = mix(color, pow(color, vec3(1.0 / params.Lanczos4_OutputGamma, 1.0 / params.Lanczos4_OutputGamma, 1.0 / params.Lanczos4_OutputGamma)), vec3(params.L4_LINEAR_GAMMA));
    FragColor = vec4(color, 1.0);
}

