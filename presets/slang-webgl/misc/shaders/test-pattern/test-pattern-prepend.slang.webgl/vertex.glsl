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
    float tp_test_pattern;
    float tp_test_pattern_split;
    float tp_split_brightness;
    float tp_bars_stepcount;
    float tp_bars_spacing;
    float tp_bars_genesis;
    float tp_spectrum_zoom;
    float tp_nespal_palette;
    float tp_univ_border_left;
    float tp_univ_border_right;
    float tp_univ_border_top;
    float tp_univ_border_bottom;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

