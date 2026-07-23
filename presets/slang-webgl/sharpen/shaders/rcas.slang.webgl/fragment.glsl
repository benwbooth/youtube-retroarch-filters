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
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    uint FrameCount;
    highp float RCAS_STRENGTH;
    highp float RCAS_DENOISE;
};

uniform Push param;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 offset = vec4(1.0, 0.0, 1.0, -1.0) * param.SourceSize.zzww;
    highp vec3 sample_n = texture(Source, vTexCoord + offset.yz).xyz;
    highp vec3 sample_w = texture(Source, vTexCoord - offset.xy).xyz;
    highp vec3 sample_m = texture(Source, vTexCoord).xyz;
    highp vec3 sample_e = texture(Source, vTexCoord + offset.xy).xyz;
    highp vec3 sample_s = texture(Source, vTexCoord + offset.yw).xyz;
    highp vec3 max_edges = max(max(sample_n, sample_s), max(sample_e, sample_w));
    highp vec3 min_edges = min(min(sample_n, sample_s), min(sample_e, sample_w));
    highp vec3 sum_edges = ((sample_n + sample_e) + sample_s) + sample_w;
    highp vec3 edge = min(min_edges / max_edges, (vec3(1.0) - max_edges) / (vec3(1.0) - min_edges)) * (-0.25);
    highp float edges = clamp(max(edge.x, max(edge.y, edge.z)), -0.1875, 0.0);
    highp float w = edges * param.RCAS_STRENGTH;
    if (param.RCAS_DENOISE > 0.5)
    {
        highp float luma_n = (0.5 * (sample_n.z + sample_n.x)) + sample_n.y;
        highp float luma_w = (0.5 * (sample_w.z + sample_w.x)) + sample_w.y;
        highp float luma_m = (0.5 * (sample_m.z + sample_m.x)) + sample_m.y;
        highp float luma_e = (0.5 * (sample_e.z + sample_e.x)) + sample_e.y;
        highp float luma_s = (0.5 * (sample_s.z + sample_s.x)) + sample_s.y;
        highp float nz = (0.25 * (((luma_n + luma_w) + luma_e) + luma_s)) - luma_m;
        nz = clamp(abs(nz) / (max(max(max(max(luma_n, luma_w), luma_m), luma_e), luma_s) - min(min(min(min(luma_n, luma_w), luma_m), luma_e), luma_s)), 0.0, 1.0);
        nz = 1.0 - (0.5 * nz);
        w *= nz;
    }
    highp vec3 col = (sample_m + (sum_edges * w)) / vec3((w * 4.0) + 1.0);
    col = clamp(col, vec3(0.0), vec3(1.0));
    FragColor = vec4(col, 1.0);
}

