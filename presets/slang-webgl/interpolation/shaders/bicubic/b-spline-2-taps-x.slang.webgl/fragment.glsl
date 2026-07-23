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
    highp float iTc = vTexCoord.x * params.SourceSize.x;
    highp float tc = floor(iTc - 0.5) + 0.5;
    highp float fp = iTc - tc;
    highp vec3 f = vec3(1.0 + fp, fp, 2.0 - fp);
    highp vec3 f2 = f * f;
    highp vec3 f3 = f2 * f;
    highp float w0 = ((((-f3.x) + (6.0 * f2.x)) - (12.0 * f.x)) + 8.0) / 6.0;
    highp float w1 = (((3.0 * f3.y) - (6.0 * f2.y)) + 4.0) / 6.0;
    highp float w2 = ((((-f3.z) + (6.0 * f2.z)) - (12.0 * f.z)) + 8.0) / 6.0;
    highp vec2 Weight = vec2(w0 + w1, (1.0 - w0) - w1);
    highp vec2 Sample = vec2((tc - 1.0) + (w1 / Weight.x), (tc + 1.0) + (w2 / Weight.y)) * params.SourceSize.z;
    highp vec3 C0 = texture(Source, vec2(Sample.x, vTexCoord.y)).xyz;
    highp vec3 C1 = texture(Source, vec2(Sample.y, vTexCoord.y)).xyz;
    highp vec3 color = mat2x3(vec3(C0), vec3(C1)) * Weight;
    FragColor = vec4(color, 1.0);
}

