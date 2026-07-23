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
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp float blending_mode;
    highp float adjacent_texel_alpha_blending;
    highp float video_scale;
};

uniform Push registers;

uniform highp sampler2D Source;

in highp vec2 blur_coords_lower_bound;
in highp vec2 blur_coords_upper_bound;
in highp vec2 blur_coords_left;
in highp vec2 blur_coords_right;
in highp vec2 blur_coords_up;
in highp vec2 blur_coords_down;
in highp vec2 blur_coords_upleft;
in highp vec2 blur_coords_upright;
in highp vec2 blur_coords_downleft;
in highp vec2 blur_coords_downright;
in highp vec2 vTexCoord;
in highp vec2 lcd_bounds_upleft;
in highp vec2 lcd_bounds_downright;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 texel;

highp float clamped_coord_alpha(highp vec2 blur_coords)
{
    highp vec2 clamped_coord = clamp(blur_coords, blur_coords_lower_bound, blur_coords_upper_bound);
    return texture(Source, clamped_coord).w;
}

highp vec4 blend_all_mode(inout highp vec4 out_color)
{
    highp vec2 param = blur_coords_up;
    highp vec2 param_1 = blur_coords_down;
    highp vec2 param_2 = blur_coords_right;
    highp vec2 param_3 = blur_coords_left;
    out_color.w += ((((((clamped_coord_alpha(param) - out_color.w) + (clamped_coord_alpha(param_1) - out_color.w)) + (clamped_coord_alpha(param_2) - out_color.w)) + (clamped_coord_alpha(param_3) - out_color.w)) / 4.0) * registers.adjacent_texel_alpha_blending);
    return out_color;
}

bool is_gap(highp vec2 coords_side_1, highp vec2 coords_side_2)
{
    highp float alpha_side_1 = texture(Source, coords_side_1).w;
    highp float alpha_side_2 = texture(Source, coords_side_2).w;
    return (alpha_side_1 == 0.0) && (alpha_side_2 == 0.0);
}

highp vec4 blend_gap_mode(inout highp vec4 out_color)
{
    if (out_color.w == 0.0)
    {
        highp vec2 param = blur_coords_left;
        highp vec2 param_1 = blur_coords_right;
        bool is_gap_horizontal = is_gap(param, param_1);
        highp vec2 param_2 = blur_coords_up;
        highp vec2 param_3 = blur_coords_down;
        bool is_gap_vertical = is_gap(param_2, param_3);
        if (is_gap_horizontal && is_gap_vertical)
        {
            highp vec2 param_4 = blur_coords_upleft;
            highp vec2 param_5 = blur_coords_upright;
            highp vec2 param_6 = blur_coords_downleft;
            highp vec2 param_7 = blur_coords_downright;
            out_color.w = ((((clamped_coord_alpha(param_4) - out_color.w) + (clamped_coord_alpha(param_5) - out_color.w)) + (clamped_coord_alpha(param_6) - out_color.w)) + (clamped_coord_alpha(param_7) - out_color.w)) / 4.0;
        }
        else
        {
            if (is_gap_horizontal)
            {
                highp vec2 param_8 = blur_coords_up;
                highp vec2 param_9 = blur_coords_down;
                out_color.w = ((clamped_coord_alpha(param_8) - out_color.w) + (clamped_coord_alpha(param_9) - out_color.w)) / 2.0;
            }
            else
            {
                if (is_gap_vertical)
                {
                    highp vec2 param_10 = blur_coords_right;
                    highp vec2 param_11 = blur_coords_left;
                    out_color.w = ((clamped_coord_alpha(param_10) - out_color.w) + (clamped_coord_alpha(param_11) - out_color.w)) / 2.0;
                }
            }
        }
        out_color.w *= registers.adjacent_texel_alpha_blending;
    }
    return out_color;
}

void main()
{
    highp vec4 out_color = texture(Source, vTexCoord);
    highp vec4 blended;
    if (registers.blending_mode == 1.0)
    {
        highp vec4 param = out_color;
        highp vec4 _235 = blend_all_mode(param);
        blended = _235;
    }
    else
    {
        highp vec4 param_1 = out_color;
        highp vec4 _239 = blend_gap_mode(param_1);
        blended = _239;
    }
    bool _247 = vTexCoord.x < lcd_bounds_upleft.x;
    bool _257;
    if (!_247)
    {
        _257 = vTexCoord.x > lcd_bounds_downright.x;
    }
    else
    {
        _257 = _247;
    }
    bool _267;
    if (!_257)
    {
        _267 = vTexCoord.y < lcd_bounds_upleft.y;
    }
    else
    {
        _267 = _257;
    }
    bool _276;
    if (!_267)
    {
        _276 = vTexCoord.y > lcd_bounds_downright.y;
    }
    else
    {
        _276 = _267;
    }
    if (_276)
    {
        blended = vec4(0.0);
    }
    FragColor = blended;
}

