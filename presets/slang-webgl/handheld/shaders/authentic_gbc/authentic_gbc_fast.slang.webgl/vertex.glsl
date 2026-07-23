#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 OriginalSize;
    vec4 OutputSize;
    uint Rotation;
    float AUTH_GBC_BRIG;
    float AUTH_GBC_BLUR;
    float AUTH_GBC_SUBPX;
    float AUTH_GBC_SUBPX_ORIENTATION;
};

uniform Push param;

layout(location = 0) in vec4 Position;
layout(location = 1) in vec2 TexCoord;
out vec4 lcd_subpx_rect1;
out vec4 lcd_subpx_rect2;
out vec2 subpx_offset_in_px;
out vec2 tx_coord;
out vec2 tx_to_px;
out vec2 tx_orig_offs;
out float half_px_size;

void calculate_lcd_params(vec2 source_size, vec2 output_size, uint rotation, float use_subpx, uint subpx_orientation, float brightness_boost, vec2 tex_coord, out vec4 lcd_subpx_rect1_1, out vec4 lcd_subpx_rect2_1, out vec2 subpx_offset_in_px_1, out vec2 tx_coord_1, inout vec2 tx_to_px_1, out vec2 tx_orig_offs_1)
{
    subpx_offset_in_px_1 = vec2(vec4(1.0, 0.0, -1.0, 0.0)[(rotation + subpx_orientation) % 4u], vec4(1.0, 0.0, -1.0, 0.0)[((rotation + subpx_orientation) + 3u) % 4u]) * (use_subpx / 3.0);
    tx_coord_1 = tex_coord * source_size;
    tx_to_px_1 = output_size / source_size;
    vec2 lcd_subpx_size_in_px = tx_to_px_1 * mix(vec2(0.296000003814697265625, 0.910000026226043701171875), vec2(0.75, 0.930000007152557373046875), vec2(brightness_boost));
    vec2 notch_size_in_px = tx_to_px_1 * mix(vec2(0.115000002086162567138671875, 0.16599999368190765380859375), vec2(0.2899999916553497314453125, 0.17000000178813934326171875), vec2(brightness_boost));
    lcd_subpx_rect1_1 = vec4(0.0, 0.0, lcd_subpx_size_in_px - vec2(0.0, notch_size_in_px.y));
    lcd_subpx_rect2_1 = vec4(notch_size_in_px.x, lcd_subpx_size_in_px.y - notch_size_in_px.y, lcd_subpx_size_in_px);
    tx_orig_offs_1 = (tx_to_px_1 - lcd_subpx_size_in_px) * 0.5;
}

void main()
{
    gl_Position = global.MVP * Position;
    vec2 param_1 = param.OriginalSize.xy;
    vec2 param_2 = param.OutputSize.xy;
    uint param_3 = param.Rotation;
    float param_4 = param.AUTH_GBC_SUBPX;
    uint param_5 = uint(param.AUTH_GBC_SUBPX_ORIENTATION);
    float param_6 = param.AUTH_GBC_BRIG;
    vec2 param_7 = TexCoord;
    vec4 param_8 = lcd_subpx_rect1;
    vec4 param_9 = lcd_subpx_rect2;
    vec2 param_10 = subpx_offset_in_px;
    vec2 param_11 = tx_coord;
    vec2 param_12 = tx_to_px;
    vec2 param_13 = tx_orig_offs;
    calculate_lcd_params(param_1, param_2, param_3, param_4, param_5, param_6, param_7, param_8, param_9, param_10, param_11, param_12, param_13);
    lcd_subpx_rect1 = param_8;
    lcd_subpx_rect2 = param_9;
    subpx_offset_in_px = param_10;
    tx_coord = param_11;
    tx_to_px = param_12;
    tx_orig_offs = param_13;
    float eff_blur_in_px = ((0.699999988079071044921875 * param.AUTH_GBC_BLUR) * min(tx_to_px.x, tx_to_px.y)) * 0.5;
    half_px_size = 0.5 * clamp(1.0 + eff_blur_in_px, 1.0, min(tx_to_px.x, tx_to_px.y));
}

