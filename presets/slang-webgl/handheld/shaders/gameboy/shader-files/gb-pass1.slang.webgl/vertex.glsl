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
out vec2 blur_coords_lower_bound;
out vec2 blur_coords_upper_bound;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
    texel = registers.SourceSize.zw;
    blur_coords_down = vTexCoord + vec2(0.0, texel.y);
    blur_coords_up = vTexCoord + vec2(0.0, -texel.y);
    blur_coords_right = vTexCoord + vec2(texel.x, 0.0);
    blur_coords_left = vTexCoord + vec2(-texel.x, 0.0);
    blur_coords_lower_bound = vec2(0.0);
    blur_coords_upper_bound = texel * (registers.OutputSize.xy - vec2(2.0));
}

