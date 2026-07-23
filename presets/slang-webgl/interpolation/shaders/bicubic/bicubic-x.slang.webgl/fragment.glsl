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
    highp float Bicubic_OutputGamma;
    highp float B_ANTI_RINGING;
    highp float B_LINEAR_GAMMA;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec4 t1;
in highp vec4 t2;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 fp = fract(vTexCoord * params.SourceSize.xy);
    highp vec3 C0 = texture(Source, t1.xy).xyz;
    highp vec3 C1 = texture(Source, t1.zw).xyz;
    highp vec3 C2 = texture(Source, t2.xy).xyz;
    highp vec3 C3 = texture(Source, t2.zw).xyz;
    highp vec4 Px = vec4((fp.x * fp.x) * fp.x, fp.x * fp.x, fp.x, 1.0) * mat4(vec4(-0.388888895511627197265625, 0.833333313465118408203125, -0.5, 0.0555555559694766998291015625), vec4(1.16666662693023681640625, -2.0, 0.0, 0.888888895511627197265625), vec4(-1.16666662693023681640625, 1.5, 0.5, 0.0555555559694766998291015625), vec4(0.388888895511627197265625, -0.3333333432674407958984375, 0.0, 0.0));
    highp vec3 color = mat4x3(vec3(C0), vec3(C1), vec3(C2), vec3(C3)) * Px;
    if (params.B_ANTI_RINGING == 1.0)
    {
        highp vec3 aux = color;
        highp vec3 min_sample = min(min(C0, C1), min(C2, C3));
        highp vec3 max_sample = max(max(C0, C1), max(C2, C3));
        color = clamp(color, min_sample, max_sample);
        color = mix(aux, color, step(vec3(0.0), (C0 - C1) * (C2 - C3)));
    }
    color = mix(color, pow(color, vec3(1.0 / params.Bicubic_OutputGamma, 1.0 / params.Bicubic_OutputGamma, 1.0 / params.Bicubic_OutputGamma)), vec3(params.B_LINEAR_GAMMA));
    FragColor = vec4(color, 1.0);
}

