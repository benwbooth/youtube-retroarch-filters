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
in highp vec4 lcd_subpx_rect2;
in highp vec2 subpx_offset_in_px;
in highp float half_px_size;
in highp vec2 tx_orig_offs;
in highp vec2 tx_to_px;
in highp vec2 tx_coord;
layout(location = 0) out highp vec4 FragColor;

highp float intersect_rect_area(highp vec4 px_square, highp vec4 rect)
{
    highp vec2 bl = max(px_square.xy, rect.xy);
    highp vec2 tr = min(px_square.zw, rect.zw);
    highp vec2 coverage = max(tr - bl, vec2(0.0));
    return coverage.x * coverage.y;
}

highp float subpx_coverage(highp vec4 px_square, highp vec2 subpx_orig)
{
    highp vec4 param_1 = px_square;
    highp vec4 param_2 = subpx_orig.xyxy + lcd_subpx_rect1;
    highp vec4 param_3 = px_square;
    highp vec4 param_4 = subpx_orig.xyxy + lcd_subpx_rect2;
    return intersect_rect_area(param_1, param_2) + intersect_rect_area(param_3, param_4);
}

highp vec3 pixel_color(highp vec2 tx_orig)
{
    highp vec4 param_1 = vec4((-subpx_offset_in_px) - vec2(half_px_size), (-subpx_offset_in_px) + vec2(half_px_size));
    highp vec2 param_2 = tx_orig + vec2(tx_orig_offs.x - (tx_to_px.x / 3.0), tx_orig_offs.y);
    highp vec4 param_3 = vec4(vec2(-half_px_size), vec2(half_px_size));
    highp vec2 param_4 = tx_orig + tx_orig_offs;
    highp vec4 param_5 = vec4(subpx_offset_in_px - vec2(half_px_size), subpx_offset_in_px + vec2(half_px_size));
    highp vec2 param_6 = tx_orig + vec2(tx_orig_offs.x + (tx_to_px.x / 3.0), tx_orig_offs.y);
    return vec3(subpx_coverage(param_1, param_2), subpx_coverage(param_3, param_4), subpx_coverage(param_5, param_6));
}

void main()
{
    ResType _165;
    _165._m0 = modf(tx_coord, _165._m1);
    highp vec2 tx_coord_i = _165._m1;
    highp vec2 tx_coord_f = _165._m0;
    highp vec2 tx_coord_off = (step(vec2(0.5), tx_coord_f) * 2.0) - vec2(1.0);
    highp vec2 tx_coord_offs[4] = vec2[](vec2(0.0), vec2(tx_coord_off.x, 0.0), vec2(0.0, tx_coord_off.y), tx_coord_off);
    highp vec3 samples[4] = vec3[](texture(Source, ((tx_coord_i + tx_coord_offs[0]) + vec2(0.5)) * param.OriginalSize.zw).xyz, texture(Source, ((tx_coord_i + tx_coord_offs[1]) + vec2(0.5)) * param.OriginalSize.zw).xyz, texture(Source, ((tx_coord_i + tx_coord_offs[2]) + vec2(0.5)) * param.OriginalSize.zw).xyz, texture(Source, ((tx_coord_i + tx_coord_offs[3]) + vec2(0.5)) * param.OriginalSize.zw).xyz);
    highp vec2 param_1 = (tx_coord_offs[0] - tx_coord_f) * tx_to_px;
    highp vec2 param_2 = (tx_coord_offs[1] - tx_coord_f) * tx_to_px;
    highp vec2 param_3 = (tx_coord_offs[2] - tx_coord_f) * tx_to_px;
    highp vec2 param_4 = (tx_coord_offs[3] - tx_coord_f) * tx_to_px;
    highp vec3 res = ((((pixel_color(param_1) * samples[0]) + (pixel_color(param_2) * samples[1])) + (pixel_color(param_3) * samples[2])) + (pixel_color(param_4) * samples[3])) / vec3((4.0 * half_px_size) * half_px_size);
    FragColor = vec4(sqrt(res), 1.0);
}

