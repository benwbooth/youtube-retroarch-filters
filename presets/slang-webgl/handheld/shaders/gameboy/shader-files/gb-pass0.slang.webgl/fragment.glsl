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
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp vec4 OriginalHistorySize1;
    highp float color_toggle;
    highp float pixel_size;
    highp float pixel_softness;
    highp float sharpening_amount;
    highp float integer_mode;
    highp float video_scale;
    highp float baseline_alpha;
    highp float grey_balance;
    highp float response_time;
    highp float brightness_mode;
    highp float sharp_mode;
    highp float pixel_shape;
    highp float palette;
    highp float auto_soften;
};

uniform Push registers;

uniform highp sampler2D Source;
uniform highp sampler2D OriginalHistory1;
uniform highp sampler2D OriginalHistory2;
uniform highp sampler2D OriginalHistory3;
uniform highp sampler2D OriginalHistory4;
uniform highp sampler2D OriginalHistory5;
uniform highp sampler2D OriginalHistory6;
uniform highp sampler2D OriginalHistory7;
uniform highp sampler2D COLOR_PALETTE;

in highp vec2 vTexCoord;
in highp vec2 scale_bounds;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 dot_size;
in highp vec2 one_texel;
in highp vec2 tx_coord;
in highp vec2 tx_to_px;
in highp vec2 dot_size_in_px;
in highp float effective_softness;
in highp float aa_compensation_factor;
in highp vec2 original_coord;
in highp vec2 screen_bounds;
in highp float video_scale_factor;

highp float intersect_line_segment(highp float pixel_start, highp float pixel_end, highp float dot_start, highp float dot_end)
{
    highp float overlap_start = max(pixel_start, dot_start);
    highp float overlap_end = min(pixel_end, dot_end);
    return max(overlap_end - overlap_start, 0.0);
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
    highp vec2 final_tex_coord = vTexCoord;
    if (registers.integer_mode > 0.5)
    {
        highp vec2 centered_coord = abs(vTexCoord - vec2(0.5));
        bool _96 = centered_coord.x > (scale_bounds.x * 0.5);
        bool _106;
        if (!_96)
        {
            _106 = centered_coord.y > (scale_bounds.y * 0.5);
        }
        else
        {
            _106 = _96;
        }
        if (_106)
        {
            FragColor = vec4(0.0);
            return;
        }
        final_tex_coord = ((vTexCoord - vec2(0.5)) / scale_bounds) + vec2(0.5);
    }
    highp vec3 foreground_source = texture(Source, final_tex_coord).xyz;
    highp vec3 curr_rgb = abs(vec3(1.0) - texture(Source, final_tex_coord).xyz);
    highp vec3 prev0_rgb = abs(vec3(1.0) - texture(OriginalHistory1, final_tex_coord).xyz);
    highp vec3 prev1_rgb = abs(vec3(1.0) - texture(OriginalHistory2, final_tex_coord).xyz);
    highp vec3 prev2_rgb = abs(vec3(1.0) - texture(OriginalHistory3, final_tex_coord).xyz);
    highp vec3 prev3_rgb = abs(vec3(1.0) - texture(OriginalHistory4, final_tex_coord).xyz);
    highp vec3 prev4_rgb = abs(vec3(1.0) - texture(OriginalHistory5, final_tex_coord).xyz);
    highp vec3 prev5_rgb = abs(vec3(1.0) - texture(OriginalHistory6, final_tex_coord).xyz);
    highp vec3 prev6_rgb = abs(vec3(1.0) - texture(OriginalHistory7, final_tex_coord).xyz);
    highp float is_on_dot = 0.0;
    if (registers.integer_mode > 0.5)
    {
        bool _218 = mod(final_tex_coord.x, dot_size.x) > one_texel.x;
        bool _229;
        if (_218)
        {
            _229 = mod(final_tex_coord.y, dot_size.y) > one_texel.y;
        }
        else
        {
            _229 = _218;
        }
        if (_229)
        {
            is_on_dot = 1.0;
        }
    }
    else
    {
        ResType _238;
        _238._m0 = modf(tx_coord, _238._m1);
        highp vec2 tx_coord_i = _238._m1;
        highp vec2 tx_coord_f = _238._m0;
        highp vec2 pixel_center = (tx_coord_f - vec2(0.5)) * tx_to_px;
        highp vec4 pixel_rect = vec4(pixel_center - (tx_to_px * 0.5), pixel_center + (tx_to_px * 0.5));
        highp vec4 dot_rect = vec4((-dot_size_in_px) * 0.5, dot_size_in_px * 0.5);
        highp float param = pixel_rect.x;
        highp float param_1 = pixel_rect.z;
        highp float param_2 = dot_rect.x;
        highp float param_3 = dot_rect.z;
        highp float x_coverage = intersect_line_segment(param, param_1, param_2, param_3) / tx_to_px.x;
        highp float param_4 = pixel_rect.y;
        highp float param_5 = pixel_rect.w;
        highp float param_6 = dot_rect.y;
        highp float param_7 = dot_rect.w;
        highp float y_coverage = intersect_line_segment(param_4, param_5, param_6, param_7) / tx_to_px.y;
        highp float rect_linear = x_coverage * y_coverage;
        highp float rect_sharpened;
        if (registers.sharp_mode < 0.5)
        {
            highp float sharp_factor = 1.0 / max(effective_softness, 0.001000000047497451305389404296875);
            rect_sharpened = pow(x_coverage, sharp_factor) * pow(y_coverage, sharp_factor);
        }
        else
        {
            highp float sigmoid_strength = 10.0 / max(effective_softness, 0.001000000047497451305389404296875);
            highp float x_sharp = 1.0 / (1.0 + exp((-sigmoid_strength) * (x_coverage - 0.5)));
            highp float y_sharp = 1.0 / (1.0 + exp((-sigmoid_strength) * (y_coverage - 0.5)));
            rect_sharpened = x_sharp * y_sharp;
        }
        highp float rect_coverage = mix(rect_linear, rect_sharpened, registers.sharpening_amount);
        highp vec4 param_8 = pixel_rect;
        highp vec4 param_9 = dot_rect;
        highp float circ_linear = intersect_rect_area(param_8, param_9) / (tx_to_px.x * tx_to_px.y);
        highp float circ_sharpened;
        if (registers.sharp_mode < 0.5)
        {
            circ_sharpened = pow(circ_linear, 1.0 / max(effective_softness, 0.001000000047497451305389404296875));
        }
        else
        {
            highp float sigmoid_strength_1 = 10.0 / max(effective_softness, 0.001000000047497451305389404296875);
            circ_sharpened = 1.0 / (1.0 + exp((-sigmoid_strength_1) * (circ_linear - 0.5)));
        }
        highp float circ_coverage = mix(circ_linear, circ_sharpened, registers.sharpening_amount);
        is_on_dot = mix(circ_coverage, rect_coverage, registers.pixel_shape);
    }
    highp vec3 input_rgb = curr_rgb;
    input_rgb += ((prev0_rgb - input_rgb) * registers.response_time);
    input_rgb += ((prev1_rgb - input_rgb) * pow(registers.response_time, 2.0));
    input_rgb += ((prev2_rgb - input_rgb) * pow(registers.response_time, 3.0));
    input_rgb += ((prev3_rgb - input_rgb) * pow(registers.response_time, 4.0));
    input_rgb += ((prev4_rgb - input_rgb) * pow(registers.response_time, 5.0));
    input_rgb += ((prev5_rgb - input_rgb) * pow(registers.response_time, 6.0));
    input_rgb += ((prev6_rgb - input_rgb) * pow(registers.response_time, 7.0));
    highp float brightness;
    if (registers.brightness_mode < 0.5)
    {
        brightness = (input_rgb.x + input_rgb.y) + input_rgb.z;
    }
    else
    {
        brightness = ((0.2125999927520751953125 * input_rgb.x) + (0.715200006961822509765625 * input_rgb.y)) + (0.072200000286102294921875 * input_rgb.z);
    }
    highp float grey_balance_adjusted = registers.grey_balance / aa_compensation_factor;
    if (registers.brightness_mode >= 0.5)
    {
        grey_balance_adjusted /= 3.0;
    }
    highp float rgb_to_alpha = (brightness / grey_balance_adjusted) + registers.baseline_alpha;
    highp vec3 foreground_color;
    if (registers.palette < 0.5)
    {
        foreground_color = texture(COLOR_PALETTE, vec2(0.75, 0.5)).xyz;
    }
    else
    {
        if (registers.palette < 1.5)
        {
            foreground_color = vec3(0.0670000016689300537109375, 0.097999997437000274658203125, 0.13300000131130218505859375);
        }
        else
        {
            if (registers.palette < 2.5)
            {
                foreground_color = vec3(0.125);
            }
            else
            {
                if (registers.palette < 3.5)
                {
                    foreground_color = vec3(0.0);
                }
                else
                {
                    if (registers.palette < 4.5)
                    {
                        foreground_color = vec3(0.114000000059604644775390625, 0.41600000858306884765625, 0.4199999868869781494140625);
                    }
                    else
                    {
                        if (registers.palette < 5.5)
                        {
                            foreground_color = vec3(0.0, 0.324999988079071044921875, 0.20000000298023223876953125);
                        }
                        else
                        {
                            foreground_color = vec3(0.0, 0.324999988079071044921875, 0.31400001049041748046875);
                        }
                    }
                }
            }
        }
    }
    highp vec4 out_color;
    if (registers.color_toggle == 0.0)
    {
        out_color = vec4(foreground_color, rgb_to_alpha);
    }
    else
    {
        out_color = vec4(foreground_source, rgb_to_alpha);
    }
    out_color.w *= is_on_dot;
    FragColor = out_color;
}

