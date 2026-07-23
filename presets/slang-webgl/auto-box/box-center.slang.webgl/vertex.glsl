#version 300 es

struct UBO
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    mat4 MVP;
};

uniform UBO global;

layout(location = 0) in vec4 Position;
layout(location = 1) in vec2 TexCoord;
out vec2 vTexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vec2 box_scale = vec2(1.0);
    vec2 scale = (global.OutputSize.xy / global.SourceSize.xy) / box_scale;
    vec2 middle = vec2(0.5);
    vec2 diff = TexCoord - middle;
    vTexCoord = middle + (diff * scale);
}

