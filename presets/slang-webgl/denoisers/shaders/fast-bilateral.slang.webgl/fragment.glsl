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
    highp float SIGMA_R;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp float sigma_d = 3.0;
    highp float sigma_r = params.SIGMA_R * 0.039999999105930328369140625;
    highp vec3 color = vec3(0.0);
    highp vec3 wsum = vec3(0.0);
    highp vec2 dx = vec2(1.0, 0.0) * params.SourceSize.zw;
    highp vec2 dy = vec2(0.0, 1.0) * params.SourceSize.zw;
    highp float sd2 = (2.0 * sigma_d) * sigma_d;
    highp float si2 = (2.0 * sigma_r) * sigma_r;
    highp vec2 tc = vTexCoord;
    highp vec3 center = texture(Source, (tc + (dx * 0.0)) + (dy * 0.0)).xyz;
    highp vec3 col = texture(Source, (tc + (dx * (-2.0))) + (dy * (-2.0))).xyz;
    highp float ds = 8.0;
    highp vec3 weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * (-1.0))) + (dy * (-2.0))).xyz;
    ds = 5.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * 0.0)) + (dy * (-2.0))).xyz;
    ds = 4.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * 1.0)) + (dy * (-2.0))).xyz;
    ds = 5.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * 2.0)) + (dy * (-2.0))).xyz;
    ds = 8.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * (-2.0))) + (dy * (-1.0))).xyz;
    ds = 5.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * (-1.0))) + (dy * (-1.0))).xyz;
    ds = 2.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * 0.0)) + (dy * (-1.0))).xyz;
    ds = 1.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * 1.0)) + (dy * (-1.0))).xyz;
    ds = 2.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * 2.0)) + (dy * (-1.0))).xyz;
    ds = 5.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * (-2.0))) + (dy * 0.0)).xyz;
    ds = 4.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * (-1.0))) + (dy * 0.0)).xyz;
    ds = 1.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * 0.0)) + (dy * 0.0)).xyz;
    ds = 0.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * 1.0)) + (dy * 0.0)).xyz;
    ds = 1.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * 2.0)) + (dy * 0.0)).xyz;
    ds = 4.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * (-2.0))) + (dy * 1.0)).xyz;
    ds = 5.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * (-1.0))) + (dy * 1.0)).xyz;
    ds = 2.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * 0.0)) + (dy * 1.0)).xyz;
    ds = 1.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * 1.0)) + (dy * 1.0)).xyz;
    ds = 2.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * 2.0)) + (dy * 1.0)).xyz;
    ds = 5.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * (-2.0))) + (dy * 2.0)).xyz;
    ds = 8.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * (-1.0))) + (dy * 2.0)).xyz;
    ds = 5.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * 0.0)) + (dy * 2.0)).xyz;
    ds = 4.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * 1.0)) + (dy * 2.0)).xyz;
    ds = 5.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    col = texture(Source, (tc + (dx * 2.0)) + (dy * 2.0)).xyz;
    ds = 8.0;
    weight = exp(((-(col - center)) * (col - center)) / vec3(si2)) * exp((-ds) / sd2);
    color += (weight * col);
    wsum += weight;
    color /= wsum;
    FragColor = vec4(color, 1.0);
}

