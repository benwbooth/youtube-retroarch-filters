#version 300 es

struct UBO
{
    mat4 MVP;
    float ia_FLIP_HORZ;
    float ia_FLIP_VERT;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    uint FrameCount;
    float ia_target_gamma;
    float ia_monitor_gamma;
    float ia_overscan_percent_x;
    float ia_overscan_percent_y;
    float ia_saturation;
    float ia_contrast;
    float ia_luminance;
    float ia_black_level;
    float ia_bright_boost;
    float ia_invert;
    float ia_R;
    float ia_G;
    float ia_B;
    float ia_ZOOM;
    float ia_XPOS;
    float ia_YPOS;
    float ia_TOPMASK;
    float ia_BOTMASK;
    float ia_LMASK;
    float ia_RMASK;
    float ia_GRAIN_STR;
    float ia_SHARPEN;
};

uniform Push registers;

layout(location = 0) in vec4 Position;
layout(location = 1) in vec2 TexCoord;
out vec2 vTexCoord;

void main()
{
    vec4 flip_pos = Position;
    if (global.ia_FLIP_HORZ > 0.5)
    {
        flip_pos.x = 1.0 - flip_pos.x;
    }
    if (global.ia_FLIP_VERT > 0.5)
    {
        flip_pos.y = 1.0 - flip_pos.y;
    }
    gl_Position = global.MVP * flip_pos;
    vec2 shift = vec2(0.5);
    vec2 overscan_coord = (((TexCoord - shift) / vec2(registers.ia_ZOOM)) * (vec2(1.0) - vec2(registers.ia_overscan_percent_x / 100.0, registers.ia_overscan_percent_y / 100.0))) + shift;
    vTexCoord = overscan_coord + vec2(registers.ia_XPOS, registers.ia_YPOS);
}

