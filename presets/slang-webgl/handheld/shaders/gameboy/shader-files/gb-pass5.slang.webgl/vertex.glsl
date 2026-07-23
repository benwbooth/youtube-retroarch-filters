#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 OutputSize;
    vec4 SourceSize;
    vec4 OriginalSize;
    float video_scale;
    float border_texture_scale;
    float border_brightness;
    float gb_x_offset;
    float gb_y_offset;
};

uniform Push registers;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 tex_border;
vec2 middle;
vec2 border_scale;
vec2 offset_xy;

void main()
{
    middle = vec2(0.5);
    border_scale = (vec2(3200.0, 1600.0) * registers.video_scale) / vec2(registers.border_texture_scale);
    offset_xy = (vec2(registers.gb_x_offset, -registers.gb_y_offset) * registers.SourceSize.zw) * 5.0;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord + offset_xy;
    vec2 diff = vTexCoord - middle;
    tex_border = middle + ((diff * registers.OutputSize.xy) / border_scale);
}

