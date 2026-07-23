#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    float combFilter;
    float phaseOffset;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float colorPhase;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    vec2 pos = (((vTexCoord * params.OutputSize.xy) * params.SourceSize.xy) * params.SourceSize.zw) - vec2(0.5);
    colorPhase = ((((8.0 + pos.x) + (pos.y * 4.0)) + (float(params.FrameCount) * 4.0)) + 4.0) + (params.phaseOffset * 12.0);
}

