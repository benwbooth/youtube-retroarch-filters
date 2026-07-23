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
};

uniform Push param;

layout(location = 0) in vec4 Position;
out vec4 px_rect;
layout(location = 1) in vec2 TexCoord;
out vec2 scale_i2o;
out vec2 input_center;
out vec2 tx_coord;
out vec2 output_center;
out vec4 input_corners;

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
    vec2 _200;
    if (force_aspect_ratio < 0.5)
    {
        _200 = output_size * input_size.yx;
    }
    else
    {
        bool _210 = aspect.x < 0.5;
        bool _217;
        if (!_210)
        {
            _217 = aspect.y < 0.5;
        }
        else
        {
            _217 = _210;
        }
        vec2 _218;
        if (_217)
        {
            _218 = vec2(1.0);
        }
        else
        {
            _218 = vec2(aspect.x, aspect.y) * input_size.yx;
        }
        _200 = _218;
    }
    aspect = _200;
    vec2 _237;
    if (center_after_cropping > 0.5)
    {
        _237 = vec2(crop.y + crop.w, crop.x + crop.z);
    }
    else
    {
        _237 = vec2(min(crop.y, crop.w), min(crop.x, crop.z)) * 2.0;
    }
    input_size -= _237;
    vec2 param_5 = force_integer_scaling;
    uint param_6 = rotation;
    force_integer_scaling = get_rotated_size(param_5, param_6);
    vec2 scale;
    if ((output_size.x / (input_size.x * aspect.x)) < (output_size.y / (input_size.y * aspect.y)))
    {
        scale.x = mix(output_size.x / input_size.x, (output_size.y * aspect.x) / (input_size.y * aspect.y), overscale);
        bool _312 = force_integer_scaling.x > 0.5;
        bool _318;
        if (_312)
        {
            _318 = scale.x > 1.0;
        }
        else
        {
            _318 = _312;
        }
        if (_318)
        {
            scale.x = floor(scale.x);
        }
        scale.y = (scale.x * aspect.y) / aspect.x;
        bool _336 = force_integer_scaling.y > 0.5;
        bool _342;
        if (_336)
        {
            _342 = scale.y > 1.0;
        }
        else
        {
            _342 = _336;
        }
        if (_342)
        {
            scale.y = floor(scale.y);
        }
    }
    else
    {
        scale.y = mix(output_size.y / input_size.y, (output_size.x * aspect.y) / (input_size.x * aspect.x), overscale);
        bool _371 = force_integer_scaling.y > 0.5;
        bool _377;
        if (_371)
        {
            _377 = scale.y > 1.0;
        }
        else
        {
            _377 = _371;
        }
        if (_377)
        {
            scale.y = floor(scale.y);
        }
        scale.x = (scale.y * aspect.x) / aspect.y;
        bool _395 = force_integer_scaling.x > 0.5;
        bool _401;
        if (_395)
        {
            _401 = scale.x > 1.0;
        }
        else
        {
            _401 = _395;
        }
        if (_401)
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

vec2 transform(vec2 x, vec2 input_center_1, vec2 scale, vec2 output_center_1)
{
    return ((x - input_center_1) * scale) + output_center_1;
}

vec4 get_input_corners(vec2 input_size, inout vec4 crop, uint rotation)
{
    vec4 param_1 = crop;
    uint param_2 = rotation;
    crop = get_rotated_crop(param_1, param_2);
    return vec4(crop.y, crop.x, input_size.x - crop.w, input_size.y - crop.z);
}

void main()
{
    gl_Position = global.MVP * Position;
    px_rect = vec4((TexCoord * param.OutputSize.xy) - vec2(0.5), (TexCoord * param.OutputSize.xy) + vec2(0.5));
    vec4 crop = vec4(param.OS_CROP_TOP, param.OS_CROP_LEFT, param.OS_CROP_BOTTOM, param.OS_CROP_RIGHT);
    vec2 param_1 = param.SourceSize.xy;
    vec2 param_2 = param.OutputSize.xy;
    vec4 param_3 = crop;
    uint param_4 = param.Rotation;
    float param_5 = param.CENTER_AFTER_CROPPING;
    float param_6 = param.FORCE_ASPECT_RATIO;
    vec2 param_7 = vec2(param.ASPECT_H, param.ASPECT_V);
    vec2 param_8 = vec2(param.FORCE_INTEGER_SCALING_H, param.FORCE_INTEGER_SCALING_V);
    float param_9 = param.OVERSCALE;
    vec2 _526 = get_scale_i2o(param_1, param_2, param_3, param_4, param_5, param_6, param_7, param_8, param_9);
    scale_i2o = _526;
    vec2 shift = vec2(param.SHIFT_H, param.SHIFT_V);
    vec2 param_10 = param.SourceSize.xy;
    vec2 param_11 = param.OutputSize.xy;
    vec2 param_12 = scale_i2o;
    vec4 param_13 = crop;
    vec2 param_14 = shift;
    uint param_15 = param.Rotation;
    float param_16 = param.CENTER_AFTER_CROPPING;
    vec2 _556 = get_input_center(param_10, param_11, param_12, param_13, param_14, param_15, param_16);
    input_center = _556;
    vec2 param_17 = TexCoord;
    vec2 param_18 = vec2(0.5);
    vec2 param_19 = param.OutputSize.xy / scale_i2o;
    vec2 param_20 = input_center;
    tx_coord = transform(param_17, param_18, param_19, param_20);
    output_center = param.OutputSize.xy * 0.5;
    vec2 param_21 = param.SourceSize.xy;
    vec4 param_22 = crop;
    uint param_23 = param.Rotation;
    vec4 _586 = get_input_corners(param_21, param_22, param_23);
    input_corners = _586;
}

