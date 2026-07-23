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
    highp float CS_SHARPNESS;
    highp float IR_SCALE;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec4 t1;
in highp vec4 t2;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

void main()
{
    highp vec3 B = texture(Source, t1.xy).xyz;
    highp vec3 D = texture(Source, t2.xw).xyz;
    highp vec3 E = texture(Source, t2.yw).xyz;
    highp vec3 F = texture(Source, t2.zw).xyz;
    highp vec3 H = texture(Source, t1.xw).xyz;
    highp vec3 color = (E * (1.0 + params.CS_SHARPNESS)) - ((((B + D) + F) + H) * (0.25 * params.CS_SHARPNESS));
    highp vec3 min_sample = min(min(E, min(D, F)), min(B, H));
    highp vec3 max_sample = max(max(E, max(D, F)), max(B, H));
    highp vec3 aux = color;
    color = clamp(color, min_sample, max_sample);
    color = mix(aux, color, step(vec3(-9.9999997473787516355514526367188e-06), ((E - D) * (F - E)) + ((E - B) * (H - E))));
    FragColor = vec4(color, 1.0);
}

