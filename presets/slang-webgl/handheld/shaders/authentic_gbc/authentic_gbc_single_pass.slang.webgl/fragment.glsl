#version 300 es
precision highp float;
precision highp int;

struct ResType
{
    highp vec2 _m0;
    highp vec2 _m1;
};

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint Rotation;
    highp float AUTH_GBC_BRIG;
    highp float AUTH_GBC_BLUR;
    highp float AUTH_GBC_SUBPX;
    highp float AUTH_GBC_SUBPX_ORIENTATION;
};

uniform Push param;

uniform highp sampler2D Source;

in highp vec4 lcd_subpx_rect1;
in highp float eff_blur_in_px;
in highp vec4 lcd_subpx_rect2;
in highp vec2 subpx_offset_in_px;
in highp vec2 tx_orig_offs;
in highp vec2 tx_to_px;
in highp vec2 tx_coord;
layout(location = 0) out highp vec4 FragColor;

highp float intersect_blurred_rect_area(highp vec4 px_square, highp vec4 rect, highp float blur)
{
    highp vec4 range = (rect.zw - rect.xy).xyxy;
    highp vec4 linear = clamp(px_square - rect.xyxy, vec4(0.0), range);
    if (blur < 9.9999999747524270787835121154785e-07)
    {
        return (linear.z - linear.x) * (linear.w - linear.y);
    }
    highp vec4 center = ((rect.xy + rect.zw) * 0.5).xyxy;
    highp vec4 dist_to_center = abs(px_square - center);
    highp vec4 blur_vec = vec4(blur);
    highp vec4 x_n = max(((max(range, blur_vec) + blur_vec) * 0.5) - dist_to_center, vec4(0.0)) / blur_vec;
    highp vec4 poly = ((((vec4(-0.36349999904632568359375) * x_n + vec4(0.7269999980926513671875)) * x_n + vec4(0.13650000095367431640625)) * x_n) * x_n) * min(range, blur_vec);
    highp vec4 transition = mix(poly, range - poly, step(center, px_square));
    highp vec4 res = mix(linear, transition, step((range - blur_vec) * 0.5, dist_to_center));
    return (res.z - res.x) * (res.w - res.y);
}

highp float subpx_coverage(highp vec4 px_square, highp vec2 subpx_orig)
{
    highp vec4 param_1 = px_square;
    highp vec4 param_2 = subpx_orig.xyxy + lcd_subpx_rect1;
    highp float param_3 = eff_blur_in_px;
    highp vec4 param_4 = px_square;
    highp vec4 param_5 = subpx_orig.xyxy + lcd_subpx_rect2;
    highp float param_6 = eff_blur_in_px;
    return intersect_blurred_rect_area(param_1, param_2, param_3) + intersect_blurred_rect_area(param_4, param_5, param_6);
}

highp vec3 pixel_color(highp vec2 tx_orig)
{
    highp vec4 param_1 = vec4((-subpx_offset_in_px) - vec2(0.5), (-subpx_offset_in_px) + vec2(0.5));
    highp vec2 param_2 = tx_orig + vec2(tx_orig_offs.x - (tx_to_px.x / 3.0), tx_orig_offs.y);
    highp vec4 param_3 = vec4(-0.5, -0.5, 0.5, 0.5);
    highp vec2 param_4 = tx_orig + tx_orig_offs;
    highp vec4 param_5 = vec4(subpx_offset_in_px - vec2(0.5), subpx_offset_in_px + vec2(0.5));
    highp vec2 param_6 = tx_orig + vec2(tx_orig_offs.x + (tx_to_px.x / 3.0), tx_orig_offs.y);
    return vec3(subpx_coverage(param_1, param_2), subpx_coverage(param_3, param_4), subpx_coverage(param_5, param_6));
}

void main()
{
    ResType _248;
    _248._m0 = modf(tx_coord, _248._m1);
    highp vec2 tx_coord_i = _248._m1;
    highp vec2 tx_coord_f = _248._m0;
    highp vec2 tx_coord_off = (step(vec2(0.5), tx_coord_f) * 2.0) - vec2(1.0);
    highp vec2 tx_coord_offs[4] = vec2[](vec2(0.0), vec2(tx_coord_off.x, 0.0), vec2(0.0, tx_coord_off.y), tx_coord_off);
    highp vec3 samples[4] = vec3[](texture(Source, ((tx_coord_i + tx_coord_offs[0]) + vec2(0.5)) * param.OriginalSize.zw).xyz, texture(Source, ((tx_coord_i + tx_coord_offs[1]) + vec2(0.5)) * param.OriginalSize.zw).xyz, texture(Source, ((tx_coord_i + tx_coord_offs[2]) + vec2(0.5)) * param.OriginalSize.zw).xyz, texture(Source, ((tx_coord_i + tx_coord_offs[3]) + vec2(0.5)) * param.OriginalSize.zw).xyz);
    samples[0] = pow(samples[0], vec3(2.2000000476837158203125));
    samples[1] = pow(samples[1], vec3(2.2000000476837158203125));
    samples[2] = pow(samples[2], vec3(2.2000000476837158203125));
    samples[3] = pow(samples[3], vec3(2.2000000476837158203125));
    highp vec2 param_1 = (tx_coord_offs[0] - tx_coord_f) * tx_to_px;
    highp vec2 param_2 = (tx_coord_offs[1] - tx_coord_f) * tx_to_px;
    highp vec2 param_3 = (tx_coord_offs[2] - tx_coord_f) * tx_to_px;
    highp vec2 param_4 = (tx_coord_offs[3] - tx_coord_f) * tx_to_px;
    highp vec3 res = (((pixel_color(param_1) * samples[0]) + (pixel_color(param_2) * samples[1])) + (pixel_color(param_3) * samples[2])) + (pixel_color(param_4) * samples[3]);
    FragColor = vec4(pow(res, vec3(0.4545454680919647216796875)), 1.0);
}

