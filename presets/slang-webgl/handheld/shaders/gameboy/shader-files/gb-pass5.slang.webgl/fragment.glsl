#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 OutputSize;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp float video_scale;
    highp float border_texture_scale;
    highp float border_brightness;
    highp float gb_x_offset;
    highp float gb_y_offset;
};

uniform Push registers;

uniform highp sampler2D Source;
uniform highp sampler2D BORDER;

in highp vec2 vTexCoord;
in highp vec2 tex_border;
layout(location = 0) out highp vec4 FragColor;
highp vec2 middle;
highp vec2 border_scale;
highp vec2 offset_xy;

void main()
{
    middle = vec2(0.5);
    border_scale = (vec2(3200.0, 1600.0) * registers.video_scale) / vec2(registers.border_texture_scale);
    offset_xy = (vec2(registers.gb_x_offset, -registers.gb_y_offset) * registers.SourceSize.zw) * 5.0;
    highp vec4 frame = texture(Source, vTexCoord);
    highp vec4 border = texture(BORDER, tex_border);
    FragColor = mix(frame, border * registers.border_brightness, vec4(border.w));
}

