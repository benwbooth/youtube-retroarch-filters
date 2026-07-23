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
    highp float Lanczos2_OutputGamma;
    highp float L2_ANTI_RINGING;
    highp float L2_LINEAR_GAMMA;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 weight4(highp float x)
{
    highp vec4 Sample = max(abs(vec4(x - 0.5, x, x + 0.5, x + 1.0) * 6.283185482025146484375), vec4(9.9999997473787516355514526367188e-06));
    return (sin(Sample) * sin(Sample / vec4(2.0))) / (Sample * Sample);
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
    highp float param = (-0.5) * fp.x;
    highp vec4 w = weight4(param);
    highp vec3 color = mat4x3(vec3(C0), vec3(C1), vec3(C2), vec3(C3)) * w;
    color /= vec3(dot(w, vec4(1.0)));
    if (params.L2_ANTI_RINGING == 1.0)
    {
        highp vec3 aux = color;
        highp vec3 min_sample = min(min(C0, C1), min(C2, C3));
        highp vec3 max_sample = max(max(C0, C1), max(C2, C3));
        color = clamp(color, min_sample, max_sample);
        color = mix(aux, color, step(vec3(0.0), (C0 - C1) * (C2 - C3)));
    }
    color = mix(color, pow(color, vec3(1.0 / params.Lanczos2_OutputGamma, 1.0 / params.Lanczos2_OutputGamma, 1.0 / params.Lanczos2_OutputGamma)), vec3(params.L2_LINEAR_GAMMA));
    FragColor = vec4(color, 1.0);
}

