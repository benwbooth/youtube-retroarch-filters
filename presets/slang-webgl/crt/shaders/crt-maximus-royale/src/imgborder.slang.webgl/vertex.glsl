#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    float crtFrame;
    float bgMode;
    float bgR;
    float bgG;
    float bgB;
    float ledMode;
    float ledR;
    float ledG;
    float ledB;
    float ledSpeed;
    float ledBrightness;
};

uniform Push params;

layout(location = 0) in vec4 Position;
layout(location = 1) in vec2 TexCoord;
out vec2 screen_coord;
out vec2 screen_coord_fix;
out vec2 frame_coord;
out float screen_ratio;
out vec2 vTexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vec2 middle = vec2(0.5);
    vec2 center = TexCoord - middle;
    float s4_3_ratio = ((global.OutputSize.y / 3.0) * 4.0) / global.OutputSize.x;
    float s16_9_ratio = ((global.OutputSize.y / 9.0) * 16.0) / global.OutputSize.x;
    vec2 screen_coord_pre = center / vec2(s4_3_ratio, 1.0);
    screen_coord = middle + screen_coord_pre;
    screen_coord_fix = middle + (screen_coord_pre / vec2(0.97500002384185791015625));
    frame_coord = middle + (center / vec2(s16_9_ratio, 1.0));
    screen_ratio = global.OutputSize.x / global.OutputSize.y;
    vTexCoord = TexCoord;
}

