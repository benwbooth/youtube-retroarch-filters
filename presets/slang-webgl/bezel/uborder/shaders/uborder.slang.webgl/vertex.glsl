#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
    uint FrameCount;
    float ub_border_top;
    float border_scale;
    float border_center_x;
    float border_center_y;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 border_uv;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    border_uv = vec2(0.5) + (((TexCoord - vec2(0.5)) - vec2(params.border_center_x, params.border_center_y)) / vec2(params.border_scale));
}

