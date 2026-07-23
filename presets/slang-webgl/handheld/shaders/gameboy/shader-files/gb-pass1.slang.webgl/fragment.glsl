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
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp float blending_mode;
    highp float adjacent_texel_alpha_blending;
};

uniform Push registers;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec2 blur_coords_up;
in highp vec2 blur_coords_lower_bound;
in highp vec2 blur_coords_upper_bound;
in highp vec2 blur_coords_down;
in highp vec2 blur_coords_right;
in highp vec2 blur_coords_left;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 texel;

highp float blending_modifier(highp float color)
{
    highp float blend_bool = float(int(color == 0.0));
    return clamp(blend_bool + registers.blending_mode, 0.0, 1.0);
}

void main()
{
    highp vec4 out_color = texture(Source, vTexCoord);
    highp vec2 blur_coords_up_clamped = clamp(blur_coords_up, blur_coords_lower_bound, blur_coords_upper_bound);
    highp vec2 blur_coords_down_clamped = clamp(blur_coords_down, blur_coords_lower_bound, blur_coords_upper_bound);
    highp vec2 blur_coords_right_clamped = clamp(blur_coords_right, blur_coords_lower_bound, blur_coords_upper_bound);
    highp vec2 blur_coords_left_clamped = clamp(blur_coords_left, blur_coords_lower_bound, blur_coords_upper_bound);
    highp vec4 adjacent_texel_1 = texture(Source, blur_coords_up_clamped);
    highp vec4 adjacent_texel_2 = texture(Source, blur_coords_down_clamped);
    highp vec4 adjacent_texel_3 = texture(Source, blur_coords_right_clamped);
    highp vec4 adjacent_texel_4 = texture(Source, blur_coords_left_clamped);
    highp float param = out_color.w;
    out_color.w -= ((((((out_color.w - adjacent_texel_1.w) + (out_color.w - adjacent_texel_2.w)) + (out_color.w - adjacent_texel_3.w)) + (out_color.w - adjacent_texel_4.w)) * registers.adjacent_texel_alpha_blending) * blending_modifier(param));
    FragColor = out_color;
}

