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
    float thickness;
    float glow;
    float sGamma;
    float tGamma;
    float highlights;
    float boost;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float thickness;
out float glow;
out float highlights;
out float boost;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    thickness = 0.5 + mix(0.0, 2.0, params.thickness);
    glow = mix(-0.5, 0.5, params.glow);
    highlights = mix(0.0, 1.0, params.highlights);
    boost = mix(0.0, 5.0, params.boost);
}

