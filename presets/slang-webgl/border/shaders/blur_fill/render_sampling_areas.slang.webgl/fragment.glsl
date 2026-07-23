#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 InputSize;
    highp vec4 FinalViewportSize;
    uint Rotation;
    highp float EXTEND_H;
    highp float EXTEND_V;
    highp float MIRROR_BLUR;
    highp float SAMPLE_SIZE;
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

layout(location = 0) out highp vec4 FragColor;
in highp vec2 tx_coord;
in highp vec4 input_corners;
in highp vec2 vTexCoord;

highp vec2 get_rotated_size(highp vec2 x, uint rotation)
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

highp float mirrored_repeat(highp float w, highp float x)
{
    highp float phase = mod(x, w);
    if (param.MIRROR_BLUR < 0.5)
    {
        return phase;
    }
    int period = int(x / w);
    highp float _142;
    if (((period % 2) == 1) != (x > 0.0))
    {
        _142 = phase;
    }
    else
    {
        _142 = w - phase;
    }
    return _142;
}

highp float extend_left(highp vec2 coord, highp vec4 input_corners_1)
{
    highp float param_1 = param.SAMPLE_SIZE;
    highp float param_2 = coord.x - input_corners_1.x;
    return input_corners_1.x + mirrored_repeat(param_1, param_2);
}

highp float extend_top(highp vec2 coord, highp vec4 input_corners_1)
{
    highp float param_1 = param.SAMPLE_SIZE;
    highp float param_2 = coord.y - input_corners_1.y;
    return input_corners_1.y + mirrored_repeat(param_1, param_2);
}

highp float extend_bottom(highp vec2 coord, highp vec4 input_corners_1)
{
    highp float param_1 = param.SAMPLE_SIZE;
    highp float param_2 = input_corners_1.w - coord.y;
    return input_corners_1.w - mirrored_repeat(param_1, param_2);
}

highp float min_of_vec4(highp vec4 i)
{
    return min(min(i.x, i.y), min(i.z, i.w));
}

int argmin(highp vec4 i)
{
    highp vec4 param_1 = i;
    highp vec4 m = vec4(min_of_vec4(param_1));
    highp vec4 ma = step(i, m) * vec4(0.0, -1.0, -2.0, -3.0);
    highp vec4 param_2 = ma;
    return -int(min_of_vec4(param_2));
}

highp float extend_right(highp vec2 coord, highp vec4 input_corners_1)
{
    highp float param_1 = param.SAMPLE_SIZE;
    highp float param_2 = input_corners_1.z - coord.x;
    return input_corners_1.z - mirrored_repeat(param_1, param_2);
}

highp vec3 sample_mirrored_frame(highp sampler2D tex, highp vec2 tx_coord_1, highp vec4 input_corners_1)
{
    highp vec2 param_1 = vec2(param.EXTEND_H, param.EXTEND_V);
    uint param_2 = param.Rotation;
    highp vec2 extend_fill = get_rotated_size(param_1, param_2);
    if (tx_coord_1.x < input_corners_1.x)
    {
        if (extend_fill.x < 0.5)
        {
            return vec3(0.0);
        }
        if (tx_coord_1.y < input_corners_1.y)
        {
            if (extend_fill.y < 0.5)
            {
                return vec3(0.0);
            }
            highp vec2 param_3 = tx_coord_1;
            highp vec4 param_4 = input_corners_1;
            highp vec2 param_5 = tx_coord_1;
            highp vec4 param_6 = input_corners_1;
            return texture(tex, vec2(extend_left(param_3, param_4), extend_top(param_5, param_6)) * param.InputSize.zw).xyz;
        }
        else
        {
            if (tx_coord_1.y < input_corners_1.w)
            {
                highp vec2 param_7 = tx_coord_1;
                highp vec4 param_8 = input_corners_1;
                return texture(tex, vec2(extend_left(param_7, param_8), tx_coord_1.y) * param.InputSize.zw).xyz;
            }
            else
            {
                if (extend_fill.y < 0.5)
                {
                    return vec3(0.0);
                }
                highp vec2 param_9 = tx_coord_1;
                highp vec4 param_10 = input_corners_1;
                highp vec2 param_11 = tx_coord_1;
                highp vec4 param_12 = input_corners_1;
                return texture(tex, vec2(extend_left(param_9, param_10), extend_bottom(param_11, param_12)) * param.InputSize.zw).xyz;
            }
        }
    }
    else
    {
        if (tx_coord_1.x < input_corners_1.z)
        {
            if (tx_coord_1.y < input_corners_1.y)
            {
                if (extend_fill.y < 0.5)
                {
                    return vec3(0.0);
                }
                highp vec2 param_13 = tx_coord_1;
                highp vec4 param_14 = input_corners_1;
                return texture(tex, vec2(tx_coord_1.x, extend_top(param_13, param_14)) * param.InputSize.zw).xyz;
            }
            else
            {
                if (tx_coord_1.y < input_corners_1.w)
                {
                    highp vec4 inner_corners = input_corners_1 + vec4(param.SAMPLE_SIZE, param.SAMPLE_SIZE, -param.SAMPLE_SIZE, -param.SAMPLE_SIZE);
                    bool _390 = any(lessThan(tx_coord_1, inner_corners.xy));
                    bool _399;
                    if (!_390)
                    {
                        _399 = any(greaterThanEqual(tx_coord_1, inner_corners.zw));
                    }
                    else
                    {
                        _399 = _390;
                    }
                    if (_399)
                    {
                        return texture(tex, tx_coord_1 * param.InputSize.zw).xyz;
                    }
                    highp vec4 distances = vec4(tx_coord_1.x - inner_corners.x, inner_corners.z - tx_coord_1.x, tx_coord_1.y - inner_corners.y, inner_corners.w - tx_coord_1.y);
                    highp vec4 param_15 = distances;
                    switch (argmin(param_15))
                    {
                        case 0:
                        {
                            highp vec2 param_16 = tx_coord_1;
                            highp vec4 param_17 = input_corners_1;
                            return texture(tex, vec2(extend_left(param_16, param_17), tx_coord_1.y) * param.InputSize.zw).xyz;
                        }
                        case 1:
                        {
                            highp vec2 param_18 = tx_coord_1;
                            highp vec4 param_19 = input_corners_1;
                            return texture(tex, vec2(extend_right(param_18, param_19), tx_coord_1.y) * param.InputSize.zw).xyz;
                        }
                        case 2:
                        {
                            highp vec2 param_20 = tx_coord_1;
                            highp vec4 param_21 = input_corners_1;
                            return texture(tex, vec2(tx_coord_1.x, extend_top(param_20, param_21)) * param.InputSize.zw).xyz;
                        }
                        default:
                        {
                            highp vec2 param_22 = tx_coord_1;
                            highp vec4 param_23 = input_corners_1;
                            return texture(tex, vec2(tx_coord_1.x, extend_bottom(param_22, param_23)) * param.InputSize.zw).xyz;
                        }
                    }
                }
                else
                {
                    if (extend_fill.y < 0.5)
                    {
                        return vec3(0.0);
                    }
                    highp vec2 param_24 = tx_coord_1;
                    highp vec4 param_25 = input_corners_1;
                    return texture(tex, vec2(tx_coord_1.x, extend_bottom(param_24, param_25)) * param.InputSize.zw).xyz;
                }
            }
        }
        else
        {
            if (extend_fill.x < 0.5)
            {
                return vec3(0.0);
            }
            if (tx_coord_1.y < input_corners_1.y)
            {
                if (extend_fill.y < 0.5)
                {
                    return vec3(0.0);
                }
                highp vec2 param_26 = tx_coord_1;
                highp vec4 param_27 = input_corners_1;
                highp vec2 param_28 = tx_coord_1;
                highp vec4 param_29 = input_corners_1;
                return texture(tex, vec2(extend_right(param_26, param_27), extend_top(param_28, param_29)) * param.InputSize.zw).xyz;
            }
            else
            {
                if (tx_coord_1.y < input_corners_1.w)
                {
                    highp vec2 param_30 = tx_coord_1;
                    highp vec4 param_31 = input_corners_1;
                    return texture(tex, vec2(extend_right(param_30, param_31), tx_coord_1.y) * param.InputSize.zw).xyz;
                }
                else
                {
                    if (extend_fill.y < 0.5)
                    {
                        return vec3(0.0);
                    }
                    highp vec2 param_32 = tx_coord_1;
                    highp vec4 param_33 = input_corners_1;
                    highp vec2 param_34 = tx_coord_1;
                    highp vec4 param_35 = input_corners_1;
                    return texture(tex, vec2(extend_right(param_32, param_33), extend_bottom(param_34, param_35)) * param.InputSize.zw).xyz;
                }
            }
        }
    }
}

void main()
{
    highp vec2 param_1 = tx_coord;
    highp vec4 param_2 = input_corners;
    FragColor = vec4(sample_mirrored_frame(Source, param_1, param_2), 1.0);
}

