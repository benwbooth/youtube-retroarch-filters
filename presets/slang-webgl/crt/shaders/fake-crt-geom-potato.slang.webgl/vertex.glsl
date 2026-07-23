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
    float size;
    float warp;
    float border;
    float hheld_mode;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 screenscale;
out float maskpos;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
    screenscale = params.SourceSize.xy / params.OriginalSize.xy;
    maskpos = (vTexCoord.x * params.OutputSize.x) * screenscale.x;
}

