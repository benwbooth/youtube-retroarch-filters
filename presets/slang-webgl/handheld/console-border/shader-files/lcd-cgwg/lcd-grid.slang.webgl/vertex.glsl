#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
    float video_scale;
    float PAR;
    float GRID_STRENGTH;
    float gamma;
};

uniform UBO global;

layout(location = 0) in vec4 Position;
layout(location = 1) in vec2 TexCoord;
out vec2 vTexCoord;
vec2 middle;
vec2 screen_scale;
vec2 screen_ratio;

void main()
{
    middle = vec2(0.5);
    screen_scale = vec2(global.PAR, 1.0) * global.video_scale;
    screen_ratio = (global.OutputSize.xy * global.SourceSize.zw) / screen_scale;
    gl_Position = global.MVP * Position;
    vec2 diff = TexCoord - middle;
    vTexCoord = (middle + (diff * screen_ratio)) * 1.00010001659393310546875;
}

