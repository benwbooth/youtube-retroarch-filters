#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 InputSize;
    vec4 OutputSize;
    uint Rotation;
    float EXTEND_H;
    float EXTEND_V;
    float CORNER_BLEND_MODE;
    float FILL_GAMMA;
    float SAMPLE_SIZE;
    float FORCE_ASPECT_RATIO;
    float ASPECT_H;
    float ASPECT_V;
    float FORCE_INTEGER_SCALING_H;
    float FORCE_INTEGER_SCALING_V;
    float OVERSCALE;
    float OS_CROP_TOP;
    float OS_CROP_BOTTOM;
    float OS_CROP_LEFT;
    float OS_CROP_RIGHT;
    float SHIFT_H;
    float SHIFT_V;
    float CENTER_AFTER_CROPPING;
    float PIX_AA_SHARP;
    float PIX_AA_SUBPX;
    float PIX_AA_SUBPX_ORIENTATION;
};

uniform Push param;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 scale_i2o;
out vec2 input_center;
out vec2 tx_coord;
out vec4 input_corners;
out vec2 cropped_input_size;
out vec2 trans_lb;
out vec2 trans_ub;
out float trans_slope;
out vec2 sub_tx_offset;

vec4 get_rotated_crop(vec4 crop, uint rotation)
{
    switch (rotation)
    {
        case 1u:
        {
            return crop.yzwx;
        }
        case 2u:
        {
            return crop.zwxy;
        }
        case 3u:
        {
            return crop.wxyz;
        }
        default:
        {
            return crop;
        }
    }
}

vec2 get_rotated_size(vec2 x, uint rotation)
{
    switch (rotation)
    {
        case 1u:
        case 3u:
        {
            return x.yx;
        }
        default:
        {
            return x;
        }
    }
}

vec2 get_scale_i2o(inout vec2 input_size, vec2 output_size, inout vec4 crop, uint rotation, float center_after_cropping, float force_aspect_ratio, inout vec2 aspect, inout vec2 force_integer_scaling, float overscale)
{
    vec4 param_1 = crop;
    uint param_2 = rotation;
    crop = get_rotated_crop(param_1, param_2);
    vec2 param_3 = aspect;
    uint param_4 = rotation;
    aspect = get_rotated_size(param_3, param_4);
    vec2 _211;
    if (force_aspect_ratio < 0.5)
    {
        _211 = output_size * input_size.yx;
    }
    else
    {
        bool _221 = aspect.x < 0.5;
        bool _228;
        if (!_221)
        {
            _228 = aspect.y < 0.5;
        }
        else
        {
            _228 = _221;
        }
        vec2 _229;
        if (_228)
        {
            _229 = vec2(1.0);
        }
        else
        {
            _229 = vec2(aspect.x, aspect.y) * input_size.yx;
        }
        _211 = _229;
    }
    aspect = _211;
    vec2 _248;
    if (center_after_cropping > 0.5)
    {
        _248 = vec2(crop.y + crop.w, crop.x + crop.z);
    }
    else
    {
        _248 = vec2(min(crop.y, crop.w), min(crop.x, crop.z)) * 2.0;
    }
    input_size -= _248;
    vec2 param_5 = force_integer_scaling;
    uint param_6 = rotation;
    force_integer_scaling = get_rotated_size(param_5, param_6);
    vec2 scale;
    if ((output_size.x / (input_size.x * aspect.x)) < (output_size.y / (input_size.y * aspect.y)))
    {
        scale.x = mix(output_size.x / input_size.x, (output_size.y * aspect.x) / (input_size.y * aspect.y), overscale);
        bool _323 = force_integer_scaling.x > 0.5;
        bool _329;
        if (_323)
        {
            _329 = scale.x > 1.0;
        }
        else
        {
            _329 = _323;
        }
        if (_329)
        {
            scale.x = floor(scale.x);
        }
        scale.y = (scale.x * aspect.y) / aspect.x;
        bool _347 = force_integer_scaling.y > 0.5;
        bool _353;
        if (_347)
        {
            _353 = scale.y > 1.0;
        }
        else
        {
            _353 = _347;
        }
        if (_353)
        {
            scale.y = floor(scale.y);
        }
    }
    else
    {
        scale.y = mix(output_size.y / input_size.y, (output_size.x * aspect.y) / (input_size.x * aspect.x), overscale);
        bool _382 = force_integer_scaling.y > 0.5;
        bool _388;
        if (_382)
        {
            _388 = scale.y > 1.0;
        }
        else
        {
            _388 = _382;
        }
        if (_388)
        {
            scale.y = floor(scale.y);
        }
        scale.x = (scale.y * aspect.x) / aspect.y;
        bool _406 = force_integer_scaling.x > 0.5;
        bool _412;
        if (_406)
        {
            _412 = scale.x > 1.0;
        }
        else
        {
            _412 = _406;
        }
        if (_412)
        {
            scale.x = floor(scale.x);
        }
    }
    return scale;
}

vec2 get_rotated_vector(vec2 x, uint rotation)
{
    switch (rotation)
    {
        case 1u:
        {
            return vec2(-x.y, x.x);
        }
        case 2u:
        {
            return -x;
        }
        case 3u:
        {
            return vec2(x.y, -x.x);
        }
        default:
        {
            return x;
        }
    }
}

vec2 get_input_center(vec2 input_size, vec2 output_size, vec2 scale_i2o_1, inout vec4 crop, inout vec2 shift, uint rotation, float center_after_cropping)
{
    vec4 param_1 = crop;
    uint param_2 = rotation;
    crop = get_rotated_crop(param_1, param_2);
    vec2 param_3 = shift;
    uint param_4 = rotation;
    shift = get_rotated_vector(param_3, param_4);
    return ((input_size + (vec2(crop.y - crop.w, crop.x - crop.z) * center_after_cropping)) * 0.5) + (((mod(input_size + output_size, vec2(2.0)) * 0.5) - shift) / scale_i2o_1);
}

vec2 transform(vec2 x, vec2 input_center_1, vec2 scale, vec2 output_center)
{
    return ((x - input_center_1) * scale) + output_center;
}

vec4 get_input_corners(vec2 input_size, inout vec4 crop, uint rotation)
{
    vec4 param_1 = crop;
    uint param_2 = rotation;
    crop = get_rotated_crop(param_1, param_2);
    return vec4(crop.y, crop.x, input_size.x - crop.w, input_size.y - crop.z);
}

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
    vTexCoord = TexCoord;
    vec4 crop = vec4(param.OS_CROP_TOP, param.OS_CROP_LEFT, param.OS_CROP_BOTTOM, param.OS_CROP_RIGHT);
    vec2 param_1 = param.InputSize.xy;
    vec2 param_2 = param.OutputSize.xy;
    vec4 param_3 = crop;
    uint param_4 = param.Rotation;
    float param_5 = param.CENTER_AFTER_CROPPING;
    float param_6 = param.FORCE_ASPECT_RATIO;
    vec2 param_7 = vec2(param.ASPECT_H, param.ASPECT_V);
    vec2 param_8 = vec2(param.FORCE_INTEGER_SCALING_H, param.FORCE_INTEGER_SCALING_V);
    float param_9 = param.OVERSCALE;
    vec2 _561 = get_scale_i2o(param_1, param_2, param_3, param_4, param_5, param_6, param_7, param_8, param_9);
    scale_i2o = _561;
    vec2 shift = vec2(param.SHIFT_H, param.SHIFT_V);
    vec2 param_10 = param.InputSize.xy;
    vec2 param_11 = param.OutputSize.xy;
    vec2 param_12 = scale_i2o;
    vec4 param_13 = crop;
    vec2 param_14 = shift;
    uint param_15 = param.Rotation;
    float param_16 = param.CENTER_AFTER_CROPPING;
    vec2 _591 = get_input_center(param_10, param_11, param_12, param_13, param_14, param_15, param_16);
    input_center = _591;
    vec2 param_17 = TexCoord;
    vec2 param_18 = vec2(0.5);
    vec2 param_19 = param.OutputSize.xy / scale_i2o;
    vec2 param_20 = input_center;
    tx_coord = transform(param_17, param_18, param_19, param_20);
    vec2 tx_per_px = vec2(1.0) / scale_i2o;
    vec2 param_21 = param.InputSize.xy;
    vec4 param_22 = crop;
    uint param_23 = param.Rotation;
    vec4 _620 = get_input_corners(param_21, param_22, param_23);
    input_corners = _620;
    vec4 param_24 = crop;
    uint param_25 = param.Rotation;
    vec4 rotated_crop = get_rotated_crop(param_24, param_25);
    cropped_input_size = param.InputSize.xy - vec2(rotated_crop.y + rotated_crop.w, rotated_crop.x + rotated_crop.z);
    vec2 param_26 = tx_per_px;
    float param_27 = param.PIX_AA_SHARP;
    uint param_28 = uint(param.PIX_AA_SUBPX_ORIENTATION);
    uint param_29 = param.Rotation;
    vec2 param_30 = trans_lb;
    vec2 param_31 = trans_ub;
    float param_32 = trans_slope;
    vec2 param_33 = sub_tx_offset;
    calculate_pixel_aa_params(param_26, param_27, param_28, param_29, param_30, param_31, param_32, param_33);
    trans_lb = param_30;
    trans_ub = param_31;
    trans_slope = param_32;
    sub_tx_offset = param_33;
}

