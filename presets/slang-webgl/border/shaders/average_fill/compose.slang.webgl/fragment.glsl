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
    highp vec4 OutputSize;
    uint Rotation;
    highp float EXTEND_H;
    highp float EXTEND_V;
    highp float CORNER_BLEND_MODE;
    highp float FILL_GAMMA;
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
    highp float PIX_AA_SHARP;
    highp float PIX_AA_SUBPX;
    highp float PIX_AA_SUBPX_ORIENTATION;
};

uniform Push param;

uniform highp sampler2D Left;
uniform highp sampler2D Top;
uniform highp sampler2D Bottom;
uniform highp sampler2D Input;
uniform highp sampler2D Right;

in highp vec2 tx_coord;
in highp vec4 input_corners;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 input_center;
in highp vec2 scale_i2o;
in highp vec2 cropped_input_size;
in highp vec2 vTexCoord;
in highp vec2 trans_lb;
in highp vec2 trans_ub;
in highp float trans_slope;
in highp vec2 sub_tx_offset;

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

highp vec2 transform(highp vec2 x, highp vec2 input_center_1, highp vec2 scale, highp vec2 output_center)
{
    return ((x - input_center_1) * scale) + output_center;
}

highp vec3 blend_corner(highp vec3 a, highp vec3 b, highp float wa, highp float wb, highp vec2 coord, highp vec2 corner_coord, highp vec2 gap_size)
{
    switch (int(param.CORNER_BLEND_MODE))
    {
        case 0:
        {
            return b;
        }
        case 1:
        {
            return a;
        }
        case 2:
        {
            return mix(a, b, vec3(wa / (wa + wb)));
        }
        default:
        {
            highp vec2 delta = (coord - corner_coord) / gap_size;
            highp float angle = atan(abs(delta.y), abs(delta.x)) / 1.57079637050628662109375;
            return mix(a, b, vec3(smoothstep(0.0, 1.0, angle)));
        }
    }
}

highp vec2 slopestep(highp vec2 edge0, highp vec2 edge1, inout highp vec2 x, highp float slope)
{
    x = clamp((x - edge0) / (edge1 - edge0), vec2(0.0), vec2(1.0));
    highp vec2 s = sign(x - vec2(0.5));
    highp vec2 o = (vec2(1.0) + s) * 0.5;
    return o - ((s * 0.5) * pow((o - (s * x)) * 2.0, vec2(slope)));
}

highp vec3 pixel_aa(highp sampler2D tex, highp vec2 tx_coord_1, highp vec2 tx_to_uv, highp vec2 trans_lb_1, highp vec2 trans_ub_1, highp float trans_slope_1)
{
    highp vec2 period = floor(tx_coord_1 - vec2(0.5));
    highp vec2 phase = (tx_coord_1 - vec2(0.5)) - period;
    highp vec2 param_1 = trans_lb_1;
    highp vec2 param_2 = trans_ub_1;
    highp vec2 param_3 = phase;
    highp float param_4 = trans_slope_1;
    highp vec2 _145 = slopestep(param_1, param_2, param_3, param_4);
    highp vec2 offset = _145;
    return texture(tex, ((period + vec2(0.5)) + offset) * tx_to_uv).xyz;
}

highp vec3 pixel_aa_subpx(highp sampler2D tex, highp vec2 tx_coord_1, highp vec2 sub_tx_offset_1, highp vec2 tx_to_uv, highp vec2 trans_lb_1, highp vec2 trans_ub_1, highp float trans_slope_1)
{
    highp vec2 period = floor((tx_coord_1 - sub_tx_offset_1) - vec2(0.5));
    highp vec2 phase = ((tx_coord_1 - sub_tx_offset_1) - vec2(0.5)) - period;
    highp vec2 param_1 = trans_lb_1;
    highp vec2 param_2 = trans_ub_1;
    highp vec2 param_3 = phase;
    highp float param_4 = trans_slope_1;
    highp vec2 _183 = slopestep(param_1, param_2, param_3, param_4);
    highp vec2 offset = _183;
    highp vec3 res;
    res.x = texture(tex, ((period + vec2(0.5)) + offset) * tx_to_uv).x;
    period = floor(tx_coord_1 - vec2(0.5));
    phase = (tx_coord_1 - vec2(0.5)) - period;
    highp vec2 param_5 = trans_lb_1;
    highp vec2 param_6 = trans_ub_1;
    highp vec2 param_7 = phase;
    highp float param_8 = trans_slope_1;
    highp vec2 _214 = slopestep(param_5, param_6, param_7, param_8);
    offset = _214;
    res.y = texture(tex, ((period + vec2(0.5)) + offset) * tx_to_uv).y;
    period = floor((tx_coord_1 + sub_tx_offset_1) - vec2(0.5));
    phase = ((tx_coord_1 + sub_tx_offset_1) - vec2(0.5)) - period;
    highp vec2 param_9 = trans_lb_1;
    highp vec2 param_10 = trans_ub_1;
    highp vec2 param_11 = phase;
    highp float param_12 = trans_slope_1;
    highp vec2 _248 = slopestep(param_9, param_10, param_11, param_12);
    offset = _248;
    res.z = texture(tex, ((period + vec2(0.5)) + offset) * tx_to_uv).z;
    return res;
}

void main()
{
    highp vec2 param_1 = vec2(param.EXTEND_H, param.EXTEND_V);
    uint param_2 = param.Rotation;
    highp vec2 extend_fill = get_rotated_size(param_1, param_2);
    if (tx_coord.x < input_corners.x)
    {
        if (extend_fill.x < 0.5)
        {
            FragColor = vec4(0.0, 0.0, 0.0, 1.0);
            return;
        }
        highp vec3 left = textureLod(Left, vec2(0.5), 9000.099609375).xyz;
        if (tx_coord.y < input_corners.y)
        {
            if (extend_fill.y < 0.5)
            {
                FragColor = vec4(0.0, 0.0, 0.0, 1.0);
                return;
            }
            highp vec3 top = textureLod(Top, vec2(0.5), 9000.099609375).xyz;
            highp vec2 param_3 = input_corners.xy;
            highp vec2 param_4 = input_center;
            highp vec2 param_5 = scale_i2o / param.OutputSize.xy;
            highp vec2 param_6 = vec2(0.5);
            highp vec2 content_corner = transform(param_3, param_4, param_5, param_6);
            highp vec3 param_7 = left;
            highp vec3 param_8 = top;
            highp float param_9 = cropped_input_size.y;
            highp float param_10 = cropped_input_size.x;
            highp vec2 param_11 = vTexCoord;
            highp vec2 param_12 = content_corner;
            highp vec2 param_13 = vec2(0.0) - content_corner;
            FragColor = vec4(blend_corner(param_7, param_8, param_9, param_10, param_11, param_12, param_13), 1.0);
            highp vec4 _422 = FragColor;
            highp vec3 _428 = pow(_422.xyz, vec3(param.FILL_GAMMA));
            FragColor.x = _428.x;
            FragColor.y = _428.y;
            FragColor.z = _428.z;
        }
        else
        {
            if (tx_coord.y < input_corners.w)
            {
                FragColor = vec4(pow(left, vec3(param.FILL_GAMMA)), 1.0);
            }
            else
            {
                if (extend_fill.y < 0.5)
                {
                    FragColor = vec4(0.0, 0.0, 0.0, 1.0);
                    return;
                }
                highp vec3 bottom = textureLod(Bottom, vec2(0.5), 9000.099609375).xyz;
                highp vec2 param_14 = input_corners.xw;
                highp vec2 param_15 = input_center;
                highp vec2 param_16 = scale_i2o / param.OutputSize.xy;
                highp vec2 param_17 = vec2(0.5);
                highp vec2 content_corner_1 = transform(param_14, param_15, param_16, param_17);
                highp vec3 param_18 = left;
                highp vec3 param_19 = bottom;
                highp float param_20 = cropped_input_size.y;
                highp float param_21 = cropped_input_size.x;
                highp vec2 param_22 = vTexCoord;
                highp vec2 param_23 = content_corner_1;
                highp vec2 param_24 = vec2(0.0, 1.0) - content_corner_1;
                FragColor = vec4(blend_corner(param_18, param_19, param_20, param_21, param_22, param_23, param_24), 1.0);
                highp vec4 _503 = FragColor;
                highp vec3 _508 = pow(_503.xyz, vec3(param.FILL_GAMMA));
                FragColor.x = _508.x;
                FragColor.y = _508.y;
                FragColor.z = _508.z;
            }
        }
    }
    else
    {
        if (tx_coord.x < input_corners.z)
        {
            if (tx_coord.y < input_corners.y)
            {
                if (extend_fill.y < 0.5)
                {
                    FragColor = vec4(0.0, 0.0, 0.0, 1.0);
                    return;
                }
                FragColor = vec4(textureLod(Top, vec2(0.5), 9000.099609375).xyz, 1.0);
                highp vec4 _543 = FragColor;
                highp vec3 _548 = pow(_543.xyz, vec3(param.FILL_GAMMA));
                FragColor.x = _548.x;
                FragColor.y = _548.y;
                FragColor.z = _548.z;
            }
            else
            {
                if (tx_coord.y < input_corners.w)
                {
                    bool _566 = param.FORCE_INTEGER_SCALING_H > 0.5;
                    bool _573;
                    if (_566)
                    {
                        _573 = param.FORCE_INTEGER_SCALING_V > 0.5;
                    }
                    else
                    {
                        _573 = _566;
                    }
                    if (_573)
                    {
                        FragColor = vec4(texture(Input, (floor(tx_coord) + vec2(0.5)) * param.InputSize.zw).xyz, 1.0);
                    }
                    else
                    {
                        highp vec3 _598;
                        if (param.PIX_AA_SUBPX < 0.5)
                        {
                            highp vec2 param_25 = tx_coord;
                            highp vec2 param_26 = param.InputSize.zw;
                            highp vec2 param_27 = trans_lb;
                            highp vec2 param_28 = trans_ub;
                            highp float param_29 = trans_slope;
                            _598 = pixel_aa(Input, param_25, param_26, param_27, param_28, param_29);
                        }
                        else
                        {
                            highp vec2 param_30 = tx_coord;
                            highp vec2 param_31 = sub_tx_offset;
                            highp vec2 param_32 = param.InputSize.zw;
                            highp vec2 param_33 = trans_lb;
                            highp vec2 param_34 = trans_ub;
                            highp float param_35 = trans_slope;
                            _598 = pixel_aa_subpx(Input, param_30, param_31, param_32, param_33, param_34, param_35);
                        }
                        FragColor.x = _598.x;
                        FragColor.y = _598.y;
                        FragColor.z = _598.z;
                    }
                }
                else
                {
                    if (extend_fill.y < 0.5)
                    {
                        FragColor = vec4(0.0, 0.0, 0.0, 1.0);
                        return;
                    }
                    FragColor = vec4(textureLod(Bottom, vec2(0.5), 9000.099609375).xyz, 1.0);
                    highp vec4 _655 = FragColor;
                    highp vec3 _660 = pow(_655.xyz, vec3(param.FILL_GAMMA));
                    FragColor.x = _660.x;
                    FragColor.y = _660.y;
                    FragColor.z = _660.z;
                }
            }
        }
        else
        {
            if (extend_fill.x < 0.5)
            {
                FragColor = vec4(0.0, 0.0, 0.0, 1.0);
                return;
            }
            highp vec3 right = textureLod(Right, vec2(0.5), 9000.099609375).xyz;
            if (tx_coord.y < input_corners.y)
            {
                if (extend_fill.y < 0.5)
                {
                    FragColor = vec4(0.0, 0.0, 0.0, 1.0);
                    return;
                }
                highp vec3 top_1 = textureLod(Top, vec2(0.5), 9000.099609375).xyz;
                highp vec2 param_36 = input_corners.zy;
                highp vec2 param_37 = input_center;
                highp vec2 param_38 = scale_i2o / param.OutputSize.xy;
                highp vec2 param_39 = vec2(0.5);
                highp vec2 content_corner_2 = transform(param_36, param_37, param_38, param_39);
                highp vec3 param_40 = right;
                highp vec3 param_41 = top_1;
                highp float param_42 = cropped_input_size.y;
                highp float param_43 = cropped_input_size.x;
                highp vec2 param_44 = vTexCoord;
                highp vec2 param_45 = content_corner_2;
                highp vec2 param_46 = vec2(1.0, 0.0) - content_corner_2;
                FragColor = vec4(blend_corner(param_40, param_41, param_42, param_43, param_44, param_45, param_46), 1.0);
                highp vec4 _733 = FragColor;
                highp vec3 _738 = pow(_733.xyz, vec3(param.FILL_GAMMA));
                FragColor.x = _738.x;
                FragColor.y = _738.y;
                FragColor.z = _738.z;
            }
            else
            {
                if (tx_coord.y < input_corners.w)
                {
                    FragColor = vec4(pow(right, vec3(param.FILL_GAMMA)), 1.0);
                }
                else
                {
                    if (extend_fill.y < 0.5)
                    {
                        FragColor = vec4(0.0, 0.0, 0.0, 1.0);
                        return;
                    }
                    highp vec3 bottom_1 = textureLod(Bottom, vec2(0.5), 9000.099609375).xyz;
                    highp vec2 param_47 = input_corners.zw;
                    highp vec2 param_48 = input_center;
                    highp vec2 param_49 = scale_i2o / param.OutputSize.xy;
                    highp vec2 param_50 = vec2(0.5);
                    highp vec2 content_corner_3 = transform(param_47, param_48, param_49, param_50);
                    highp vec3 param_51 = right;
                    highp vec3 param_52 = bottom_1;
                    highp float param_53 = cropped_input_size.y;
                    highp float param_54 = cropped_input_size.x;
                    highp vec2 param_55 = vTexCoord;
                    highp vec2 param_56 = content_corner_3;
                    highp vec2 param_57 = vec2(1.0) - content_corner_3;
                    FragColor = vec4(blend_corner(param_51, param_52, param_53, param_54, param_55, param_56, param_57), 1.0);
                    highp vec4 _810 = FragColor;
                    highp vec3 _815 = pow(_810.xyz, vec3(param.FILL_GAMMA));
                    FragColor.x = _815.x;
                    FragColor.y = _815.y;
                    FragColor.z = _815.z;
                }
            }
        }
    }
}

