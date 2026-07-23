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
    highp vec4 SourceSize;
    highp vec4 OutputSize;
    uint Rotation;
    highp float FORCE_ASPECT_RATIO;
    highp float ASPECT_H;
    highp float ASPECT_V;
    highp float FORCE_INTEGER_SCALING_H;
    highp float FORCE_INTEGER_SCALING_V;
    highp float OVERSCALE;
    highp float OS_CROP_TOP;
    highp float OS_CROP_BOTTOM;
    highp float OS_CROP_LEFT;
    highp float OS_CROP_RIGHT;
    highp float SHIFT_H;
    highp float SHIFT_V;
    highp float CENTER_AFTER_CROPPING;
};

uniform Push param;

uniform highp sampler2D Source;

in highp vec2 tx_coord;
in highp vec4 input_corners;
in highp vec2 input_center;
in highp vec2 scale_i2o;
in highp vec2 output_center;
in highp vec4 px_rect;
layout(location = 0) out highp vec4 FragColor;

highp vec2 transform(highp vec2 x, highp vec2 input_center_1, highp vec2 scale, highp vec2 output_center_1)
{
    return ((x - input_center_1) * scale) + output_center_1;
}

highp float intersect_rect_area(highp vec4 px_square, highp vec4 rect)
{
    highp vec2 bl = max(px_square.xy, rect.xy);
    highp vec2 tr = min(px_square.zw, rect.zw);
    highp vec2 coverage = max(tr - bl, vec2(0.0));
    return coverage.x * coverage.y;
}

void main()
{
    ResType _75;
    _75._m0 = modf(clamp(tx_coord, input_corners.xy, input_corners.zw), _75._m1);
    highp vec2 tx_coord_i = _75._m1;
    highp vec2 tx_coord_f = _75._m0;
    highp vec2 tx_coord_off = (step(vec2(0.5), tx_coord_f) * 2.0) - vec2(1.0);
    highp vec2 tx_origins[4] = vec2[](tx_coord_i, tx_coord_i + vec2(tx_coord_off.x, 0.0), tx_coord_i + vec2(0.0, tx_coord_off.y), tx_coord_i + tx_coord_off);
    highp vec3 samples[4] = vec3[](texture(Source, (tx_origins[0] + vec2(0.5)) * param.SourceSize.zw).xyz, texture(Source, (tx_origins[1] + vec2(0.5)) * param.SourceSize.zw).xyz, texture(Source, (tx_origins[2] + vec2(0.5)) * param.SourceSize.zw).xyz, texture(Source, (tx_origins[3] + vec2(0.5)) * param.SourceSize.zw).xyz);
    samples[0] *= samples[0];
    samples[1] *= samples[1];
    samples[2] *= samples[2];
    samples[3] *= samples[3];
    highp vec2 param_1 = tx_origins[0];
    highp vec2 param_2 = input_center;
    highp vec2 param_3 = scale_i2o;
    highp vec2 param_4 = output_center;
    tx_origins[0] = transform(param_1, param_2, param_3, param_4);
    highp vec2 param_5 = tx_origins[1];
    highp vec2 param_6 = input_center;
    highp vec2 param_7 = scale_i2o;
    highp vec2 param_8 = output_center;
    tx_origins[1] = transform(param_5, param_6, param_7, param_8);
    highp vec2 param_9 = tx_origins[2];
    highp vec2 param_10 = input_center;
    highp vec2 param_11 = scale_i2o;
    highp vec2 param_12 = output_center;
    tx_origins[2] = transform(param_9, param_10, param_11, param_12);
    highp vec2 param_13 = tx_origins[3];
    highp vec2 param_14 = input_center;
    highp vec2 param_15 = scale_i2o;
    highp vec2 param_16 = output_center;
    tx_origins[3] = transform(param_13, param_14, param_15, param_16);
    highp vec4 param_17 = px_rect;
    highp vec4 param_18 = vec4(tx_origins[0], tx_origins[0] + scale_i2o);
    highp vec4 param_19 = px_rect;
    highp vec4 param_20 = vec4(tx_origins[1], tx_origins[1] + scale_i2o);
    highp vec4 param_21 = px_rect;
    highp vec4 param_22 = vec4(tx_origins[2], tx_origins[2] + scale_i2o);
    highp vec4 param_23 = px_rect;
    highp vec4 param_24 = vec4(tx_origins[3], tx_origins[3] + scale_i2o);
    highp vec3 res = (((samples[0] * intersect_rect_area(param_17, param_18)) + (samples[1] * intersect_rect_area(param_19, param_20))) + (samples[2] * intersect_rect_area(param_21, param_22))) + (samples[3] * intersect_rect_area(param_23, param_24));
    FragColor = vec4(sqrt(res), 1.0);
}

