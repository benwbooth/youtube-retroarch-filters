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
    highp vec3 Sample1 = texture(Source, ((vTexCoord * params.SourceSize.xy) + vec2(0.0)) * params.SourceSize.zw).xyz;
    highp vec3 Sample2 = texture(Source, ((vTexCoord * params.SourceSize.xy) + vec2(1.0)) * params.SourceSize.zw).xyz;
    highp vec3 Sample3 = texture(Source, ((vTexCoord * params.SourceSize.xy) + vec2(1.0, 0.0)) * params.SourceSize.zw).xyz;
    highp vec3 Sample4 = texture(Source, ((vTexCoord * params.SourceSize.xy) + vec2(0.0, 1.0)) * params.SourceSize.zw).xyz;
    highp vec3 Average = (((Sample1 + Sample2) + Sample3) + Sample4) * 0.25;
    highp float Brightness = 1.0 - pow(1.0 - max(max(Average.x, Average.y), Average.z), 2.0);
    highp vec3 Sample2Diff = abs(Sample2 - Sample1);
    highp float Sample2DiffMax = max(max(Sample2Diff.x, Sample2Diff.y), Sample2Diff.z);
    highp vec3 Sample3Diff = abs(Sample3 - Sample1);
    highp float Sample3DiffMax = max(max(Sample3Diff.x, Sample3Diff.y), Sample3Diff.z);
    highp vec3 Sample4Diff = abs(Sample4 - Sample1);
    highp float Sample4DiffMax = max(max(Sample4Diff.x, Sample4Diff.y), Sample4Diff.z);
    highp float DiffLimit = ((Brightness * 4.0) + 2.0) / 32.0;
    Sample2 = mix(Sample1, Sample2, vec3(float(Sample2DiffMax < DiffLimit)));
    Sample3 = mix(Sample1, Sample3, vec3(float(Sample3DiffMax < DiffLimit)));
    Sample4 = mix(Sample1, Sample4, vec3(float(Sample4DiffMax < DiffLimit)));
    highp vec3 Mixing = ((Sample1 + Sample2) + Sample3) + Sample4;
    Mixing *= 0.25;
    highp vec3 Result = Mixing;
    FragColor = vec4(Result, 1.0);
}

