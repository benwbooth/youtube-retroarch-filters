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
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp float iTc = vTexCoord.y * params.SourceSize.y;
    highp float tc = floor(iTc - 0.5) + 0.5;
    highp float fp = iTc - tc;
    highp vec3 f = vec3(1.0 + fp, fp, 2.0 - fp);
    highp vec3 f2 = f * f;
    highp vec3 f3 = f2 * f;
    highp float w0 = ((((-0.5) * f3.x) + (2.5 * f2.x)) - (4.0 * f.x)) + 2.0;
    highp float w1 = ((1.5 * f3.y) - (2.5 * f2.y)) + 1.0;
    highp float w3 = ((((-0.5) * f3.z) + (2.5 * f2.z)) - (4.0 * f.z)) + 2.0;
    highp float w2 = ((1.0 - w0) - w1) - w3;
    highp vec3 Weight = vec3(w0, w1 + w2, w3);
    highp vec3 Sample = vec3(tc - 1.0, tc + (w2 / Weight.y), tc + 2.0) * params.SourceSize.w;
    highp vec3 C0 = texture(Source, vec2(vTexCoord.x, Sample.x)).xyz;
    highp vec3 C1 = texture(Source, vec2(vTexCoord.x, Sample.y)).xyz;
    highp vec3 C2 = texture(Source, vec2(vTexCoord.x, Sample.z)).xyz;
    highp vec3 color = mat3(vec3(C0), vec3(C1), vec3(C2)) * Weight;
    highp vec3 aux = color;
    highp vec3 min_sample = min(min(C0, C1), C2);
    highp vec3 max_sample = max(max(C0, C1), C2);
    color = clamp(color, min_sample, max_sample);
    color = mix(aux, color, step(vec3(0.0), (C0 - C1) * (C1 - C2)));
    FragColor = vec4(color, 1.0);
}

