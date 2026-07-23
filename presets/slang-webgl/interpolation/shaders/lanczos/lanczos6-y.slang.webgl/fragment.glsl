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
    highp float LANCZOS6_ANTI_RINGING;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 weight3(highp float x)
{
    highp vec3 Sample = max(abs(vec3(x - 1.5, x - 0.5, x + 0.5) * 6.283185482025146484375), vec3(9.9999997473787516355514526367188e-06));
    return (sin(Sample) * sin(Sample / vec3(6.0))) / (Sample * Sample);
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
    highp float param = (-1.0) - (fp.y * 0.5);
    highp vec3 w1 = weight3(param);
    highp float param_1 = (-0.5) - (fp.y * 0.5);
    highp vec3 w2 = weight3(param_1);
    highp float param_2 = 2.0 - (fp.y * 0.5);
    highp vec3 w3 = weight3(param_2);
    highp float param_3 = 2.5 - (fp.y * 0.5);
    highp vec3 w4 = weight3(param_3);
    highp vec3 color = (((mat3(vec3(C0), vec3(C2), vec3(C4)) * w1) + (mat3(vec3(C1), vec3(C3), vec3(C5)) * w2)) + (mat3(vec3(C6), vec3(C8), vec3(CA)) * w3)) + (mat3(vec3(C7), vec3(C9), vec3(CB)) * w4);
    color /= vec3(dot(((w1 + w2) + w3) + w4, vec3(1.0)));
    if (params.LANCZOS6_ANTI_RINGING == 1.0)
    {
        highp vec3 aux = color;
        highp vec3 min_sample = min(min(C4, C5), min(C6, C7));
        highp vec3 max_sample = max(max(C4, C5), max(C6, C7));
        color = clamp(color, min_sample, max_sample);
        color = mix(aux, color, step(vec3(0.0), (C4 - C5) * (C6 - C7)));
    }
    FragColor = vec4(color, 1.0);
}

