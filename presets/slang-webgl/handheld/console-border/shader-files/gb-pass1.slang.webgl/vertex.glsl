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
    float blending_mode;
    float adjacent_texel_alpha_blending;
    float video_scale;
};

uniform Push registers;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 texel;
out vec2 blur_coords_down;
out vec2 blur_coords_up;
out vec2 blur_coords_right;
out vec2 blur_coords_left;
out vec2 blur_coords_downright;
out vec2 blur_coords_downleft;
out vec2 blur_coords_upright;
out vec2 blur_coords_upleft;
out vec2 blur_coords_lower_bound;
out vec2 blur_coords_upper_bound;
out vec2 lcd_bounds_upleft;
out vec2 lcd_bounds_downright;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    texel = registers.SourceSize.zw;
    blur_coords_down = vTexCoord + vec2(0.0, texel.y);
    blur_coords_up = vTexCoord + vec2(0.0, -texel.y);
    blur_coords_right = vTexCoord + vec2(texel.x, 0.0);
    blur_coords_left = vTexCoord + vec2(-texel.x, 0.0);
    blur_coords_downright = vTexCoord + vec2(texel.x, texel.y);
    blur_coords_downleft = vTexCoord + vec2(-texel.x, texel.y);
    blur_coords_upright = vTexCoord + vec2(texel.x, -texel.y);
    blur_coords_upleft = vTexCoord + vec2(-texel.x, -texel.y);
    blur_coords_lower_bound = vec2(0.0);
    blur_coords_upper_bound = texel * (registers.OutputSize.xy - vec2(2.0));
    vec2 half_lcd_size = vec2(0.5) * ((registers.OriginalSize.xy * registers.video_scale) / registers.OutputSize.xy);
    lcd_bounds_upleft = vec2(0.5) - half_lcd_size;
    lcd_bounds_downright = vec2(0.5) + half_lcd_size;
}

