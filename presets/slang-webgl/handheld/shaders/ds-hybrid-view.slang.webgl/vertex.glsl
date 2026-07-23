#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 ds_hybrid_view_refpassSize;
    vec4 OutputSize;
    float screen_toggle;
    float show_both_screens;
    float filter_small;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out float ScaledScreenGap;
out float HalfScaledScreenGap;
out float VerticalAlignmentAdjustment;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    float screen_gap = mod(params.ds_hybrid_view_refpassSize.y, 192.0);
    ScaledScreenGap = screen_gap * params.ds_hybrid_view_refpassSize.w;
    HalfScaledScreenGap = (screen_gap * 0.5) * params.ds_hybrid_view_refpassSize.w;
    VerticalAlignmentAdjustment = (-0.25) + ((screen_gap * 0.5) * params.OutputSize.w);
    vTexCoord = TexCoord * 1.000010013580322265625;
    vTexCoord *= vec2(1.3329999446868896484375, 0.5 - HalfScaledScreenGap);
}

