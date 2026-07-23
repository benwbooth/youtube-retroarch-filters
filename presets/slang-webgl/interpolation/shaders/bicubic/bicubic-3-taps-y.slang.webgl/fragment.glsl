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
    highp float B;
    highp float C;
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
    highp float w0 = ((((((-params.B) - (6.0 * params.C)) * f3.x) + (((6.0 * params.B) + (30.0 * params.C)) * f2.x)) + ((((-12.0) * params.B) - (48.0 * params.C)) * f.x)) + ((8.0 * params.B) + (24.0 * params.C))) / 6.0;
    highp float w1 = (((((12.0 - (9.0 * params.B)) - (6.0 * params.C)) * f3.y) + ((((-18.0) + (12.0 * params.B)) + (6.0 * params.C)) * f2.y)) + (6.0 - (2.0 * params.B))) / 6.0;
    highp float w3 = ((((((-params.B) - (6.0 * params.C)) * f3.z) + (((6.0 * params.B) + (30.0 * params.C)) * f2.z)) + ((((-12.0) * params.B) - (48.0 * params.C)) * f.z)) + ((8.0 * params.B) + (24.0 * params.C))) / 6.0;
    highp float w2 = ((1.0 - w0) - w1) - w3;
    highp vec3 Weight = vec3(w0, w1 + w2, w3);
    highp vec3 Sample = vec3(tc - 1.0, tc + (w2 / Weight.y), tc + 2.0) * params.SourceSize.w;
    highp vec3 C0 = texture(Source, vec2(vTexCoord.x, Sample.x)).xyz;
    highp vec3 C1 = texture(Source, vec2(vTexCoord.x, Sample.y)).xyz;
    highp vec3 C2 = texture(Source, vec2(vTexCoord.x, Sample.z)).xyz;
    highp vec3 color = mat3(vec3(C0), vec3(C1), vec3(C2)) * Weight;
    FragColor = vec4(color, 1.0);
}

