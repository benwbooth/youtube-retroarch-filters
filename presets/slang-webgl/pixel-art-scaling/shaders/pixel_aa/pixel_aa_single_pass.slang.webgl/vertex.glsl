#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OutputSize;
    uint Rotation;
    float PIX_AA_SHARP;
    float PIX_AA_SUBPX;
    float PIX_AA_SUBPX_ORIENTATION;
};

uniform Push param;

layout(location = 0) in vec4 Position;
out vec2 tx_coord;
layout(location = 1) in vec2 TexCoord;
out vec2 trans_lb;
out vec2 trans_ub;
out float trans_slope;
out vec2 sub_tx_offset;

void calculate_pixel_aa_params(vec2 tx_per_px, float sharpness, uint subpx_orientation, uint rotation, out vec2 trans_lb_1, out vec2 trans_ub_1, out float trans_slope_1, out vec2 sub_tx_offset_1)
{
    float sharpness_upper = min(1.0, sharpness);
    trans_lb_1 = (vec2(0.5) - (tx_per_px * 0.5)) * sharpness_upper;
    trans_ub_1 = vec2(1.0) - ((vec2(1.0) - (vec2(0.5) + (tx_per_px * 0.5))) * sharpness_upper);
    trans_slope_1 = max(1.0, sharpness);
    sub_tx_offset_1 = (tx_per_px / vec2(3.0)) * vec2(vec4(1.0, 0.0, -1.0, 0.0)[(rotation + subpx_orientation) % 4u], vec4(1.0, 0.0, -1.0, 0.0)[((rotation + subpx_orientation) + 3u) % 4u]);
}

void main()
{
    gl_Position = global.MVP * Position;
    tx_coord = TexCoord * param.SourceSize.xy;
    vec2 param_1 = param.SourceSize.xy * param.OutputSize.zw;
    float param_2 = param.PIX_AA_SHARP;
    uint param_3 = uint(param.PIX_AA_SUBPX_ORIENTATION);
    uint param_4 = param.Rotation;
    vec2 param_5 = trans_lb;
    vec2 param_6 = trans_ub;
    float param_7 = trans_slope;
    vec2 param_8 = sub_tx_offset;
    calculate_pixel_aa_params(param_1, param_2, param_3, param_4, param_5, param_6, param_7, param_8);
    trans_lb = param_5;
    trans_ub = param_6;
    trans_slope = param_7;
    sub_tx_offset = param_8;
}

