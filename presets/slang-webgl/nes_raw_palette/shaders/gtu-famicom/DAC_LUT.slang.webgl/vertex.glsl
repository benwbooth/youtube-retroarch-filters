#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
    uint FrameCount;
};

uniform UBO global;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float colorPhase;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    vec2 pos = (vTexCoord * global.OutputSize.xy) - vec2(0.5);
    colorPhase = ((8.00010013580322265625 + pos.x) + (pos.y * 4.00010013580322265625)) + (float(global.FrameCount) * 4.00010013580322265625);
}

