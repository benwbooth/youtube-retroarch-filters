#version 300 es

struct UBO
{
    vec4 OutputSize;
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    float crtFrame;
    float crtReflection;
};

uniform Push params;

layout(location = 0) in vec4 Position;
layout(location = 1) in vec2 TexCoord;
out vec2 light_coord;
out vec2 frame_coord;
out vec2 vTexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vec2 middle = vec2(0.5);
    vec2 center = TexCoord - middle;
    float s4_3_ratio = ((global.OutputSize.y / 3.0) * 4.0) / global.OutputSize.x;
    float s16_9_ratio = ((global.OutputSize.y / 9.0) * 16.0) / global.OutputSize.x;
    light_coord = middle + (center / vec2(s4_3_ratio / 0.986000001430511474609375, 1.0));
    frame_coord = middle + (center / vec2(s16_9_ratio, 1.0));
    vTexCoord = TexCoord;
}

