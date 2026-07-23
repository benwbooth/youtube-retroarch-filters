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
    float ZOOM;
    float vert_pos;
    float horz_pos;
    float separation;
    float flicker;
    float height_mod;
    float swap_eye;
};

uniform Push params;

layout(location = 0) in vec4 Position;
layout(location = 1) in vec2 TexCoord;
out vec2 left_coord;
out vec2 right_coord;
out float timer;

void main()
{
    gl_Position = global.MVP * Position;
    vec2 temp_coord = TexCoord - vec2(0.5);
    temp_coord *= params.ZOOM;
    temp_coord *= vec2(2.0, 1.0 / params.height_mod);
    temp_coord += vec2(params.horz_pos, params.vert_pos);
    temp_coord += vec2(0.5);
    left_coord = temp_coord - vec2(0.5 + params.separation, 0.0);
    right_coord = temp_coord + vec2(0.5 + params.separation, 0.0);
    timer = abs(params.swap_eye - mod(float(params.FrameCount), 2.0));
}

