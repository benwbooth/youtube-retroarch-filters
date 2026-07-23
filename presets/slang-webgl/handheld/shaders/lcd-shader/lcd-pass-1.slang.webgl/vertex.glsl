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
    float cell_scale;
    float triad_color_0_r;
    float triad_color_0_g;
    float triad_color_0_b;
    float triad_color_1_r;
    float triad_color_1_g;
    float triad_color_1_b;
    float triad_color_2_r;
    float triad_color_2_g;
    float triad_color_2_b;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float dX;
out float two_dX;
out float three_dX;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    float texel_width = params.SourceSize.z;
    dX = texel_width;
    two_dX = 2.0 * texel_width;
    three_dX = 3.0 * texel_width;
}

