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
    float cam_spot;
    float noise_intensity;
    float cam_loc_y;
    float cam_loc_x;
    float cam_zoom;
    float cam_angle_y;
    float cam_angle_x;
    float cam_fov;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = (global.MVP * Position) * vec4(1.0, -1.0, 1.0, 1.0);
    vTexCoord = TexCoord;
}

