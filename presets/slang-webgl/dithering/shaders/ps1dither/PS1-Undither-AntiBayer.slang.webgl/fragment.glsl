#version 300 es
precision highp float;
precision highp int;

const float _35[16] = float[](-4.0, 0.0, -3.0, 1.0, 2.0, -2.0, 3.0, -1.0, -3.0, 1.0, -4.0, 0.0, 3.0, -1.0, 2.0, -2.0);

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
    highp vec3 OriginPass = texture(Source, vTexCoord).xyz;
    highp float PatternX = ceil(((mod(vTexCoord.x * params.SourceSize.x, 4.000010013580322265625) - 0.5) / 3.0) * 3.0);
    highp float PatternY = ceil(((mod(vTexCoord.y * params.SourceSize.y, 4.000010013580322265625) - 0.5) / 3.0) * 3.0);
    highp float Pattern = _35[int(PatternX + (PatternY * 4.0))];
    highp vec3 Result = OriginPass;
    Result = (((Result * 255.0) - vec3(Pattern)) - vec3(round(Pattern * 0.25) * 2.0)) / vec3(255.0);
    FragColor = vec4(Result, 1.0);
}

