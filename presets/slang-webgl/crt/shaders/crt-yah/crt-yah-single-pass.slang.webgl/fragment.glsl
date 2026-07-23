#version 300 es
precision highp float;
precision highp int;

const vec3 _828[20] = vec3[](vec3(1.0), vec3(1.0), vec3(1.0), vec3(1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 1.0), vec3(0.0, 0.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 1.0), vec3(0.0, 0.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 1.0, 0.0));
const vec3 _836[20] = vec3[](vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(1.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 1.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(1.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 1.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 0.0, 1.0));
const vec3 _842[20] = vec3[](vec3(0.0, 0.0, 1.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0));
const int _1086[5] = int[](2, 2, 3, 3, 4);

struct UBO
{
    highp mat4 MVP;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp vec4 OutputSize;
    highp vec4 FinalViewportSize;
    uint FrameCount;
    uint FrameTimeDelta;
    highp float GLOBAL_MASTER;
    highp float SCREEN_RESOLUTION_SCALE;
    highp float SCREEN_ORIENTATION;
    highp float SCREEN_SCALE;
    highp float SCREEN_FREQUENCY;
    highp float SCREEN_INTERLACED;
    highp float SHARP_AMOUNT;
    highp float HALATION_INTENSITY;
    highp float HALATION_DIFFUSION;
    highp float HALATION_INFLUENCE;
};

uniform UBO global;

struct Push
{
    highp float COLOR_BRIGHTNESS;
    highp float COLOR_BRIGHTNESS_FLICKER;
    highp float COLOR_COMPENSATION;
    highp float COLOR_SATURATION;
    highp float COLOR_OVERFLOW;
    highp float COLOR_CONTRAST;
    highp float COLOR_PROFILE;
    highp float COLOR_TEMPERATUE;
    highp float COLOR_BLACK_LIGHT;
    highp float SCANLINES_STRENGTH;
    highp float SCANLINES_OFFSET;
    highp float BEAM_WIDTH_MIN;
    highp float BEAM_WIDTH_MAX;
    highp float BEAM_SHAPE;
    highp float BEAM_FILTER;
    highp float ANTI_RINGING;
    highp float SCANLINES_COLOR_BURN;
    highp float MASK_INTENSITY;
    highp float MASK_BLEND;
    highp float MASK_SCALE;
    highp float MASK_TYPE;
    highp float MASK_SUBPIXEL;
    highp float MASK_SUBPIXEL_ORDER;
    highp float MASK_SUBPIXEL_SHAPE;
    highp float MASK_COLOR_BLEED;
    highp float CRT_CURVATURE_AMOUNT;
    highp float CRT_VIGNETTE_AMOUNT;
    highp float CRT_NOISE_AMOUNT;
    highp float CRT_CORNER_RAIDUS;
    highp float CRT_CORNER_SMOOTHNESS;
};

uniform Push param;

uniform highp sampler2D Source;

in highp float BrightnessCompensation;
in highp vec2 FloorProfile;
flat in int ScreenOrientation;
in highp vec4 BeamProfile;
in highp float AntiRining;
in highp vec3 ScreenMultipleProfile;
flat in uvec2 FrameCounts;
in highp mat4 BeamFilter;
in highp vec4 MaskProfile;
in highp vec2 TexSize;
in highp vec2 TexCoord;
in highp vec2 ScanTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float mix_master(highp float value, highp float off_value, highp float min_value, highp float max_value)
{
    highp float scaled = off_value + ((value - off_value) * global.GLOBAL_MASTER);
    return clamp(scaled, min_value, max_value);
}

highp vec2 apply_cubic_lens_distortion(inout highp vec2 tex_coord)
{
    highp float param_1 = param.CRT_CURVATURE_AMOUNT;
    highp float param_2 = 0.0;
    highp float param_3 = 0.0;
    highp float param_4 = 1.0;
    if (mix_master(param_1, param_2, param_3, param_4) == 0.0)
    {
        return tex_coord;
    }
    highp float param_5 = param.CRT_CURVATURE_AMOUNT;
    highp float param_6 = 0.0;
    highp float param_7 = 0.0;
    highp float param_8 = 1.0;
    highp float amount = mix_master(param_5, param_6, param_7, param_8);
    tex_coord -= vec2(0.5);
    highp float c = (tex_coord.x * tex_coord.x) + (tex_coord.y * tex_coord.y);
    highp float f = 1.0 + (c * (amount * sqrt(c)));
    f /= (1.0 + (amount * 0.125));
    tex_coord *= f;
    tex_coord += vec2(0.5);
    return tex_coord;
}

highp vec2 sharp_bilinear(highp vec2 tex_coord, highp vec2 source_size, highp vec2 output_size)
{
    highp vec2 texel = tex_coord * source_size;
    highp vec2 scale = floor(output_size / source_size);
    highp vec2 region_range = vec2(0.5) - (vec2(0.5) / scale);
    highp vec2 center_distance = fract(texel) - vec2(0.5);
    highp vec2 fraction = ((center_distance - clamp(center_distance, -region_range, region_range)) * scale) + vec2(0.5);
    highp vec2 sharp_texel = floor(texel) + fraction;
    return sharp_texel / source_size;
}

highp vec2 apply_sharp_bilinear_filtering(highp vec2 tex_coord, highp vec2 tex_size)
{
    highp vec2 param_1 = tex_coord;
    highp vec2 param_2 = tex_size;
    highp vec2 param_3 = global.OutputSize.xy;
    return sharp_bilinear(param_1, param_2, param_3);
}

highp float srgb_to_linear(highp float value, highp float gamma)
{
    highp float _287;
    if (value <= 0.0404481999576091766357421875)
    {
        _287 = value / 12.9200000762939453125;
    }
    else
    {
        _287 = pow((value + 0.054999999701976776123046875) / 1.05499994754791259765625, gamma);
    }
    return _287;
}

highp vec3 srgb_to_linear(highp vec3 color, highp float gamma)
{
    highp float param_1 = color.x;
    highp float param_2 = gamma;
    highp float param_3 = color.y;
    highp float param_4 = gamma;
    highp float param_5 = color.z;
    highp float param_6 = gamma;
    return vec3(srgb_to_linear(param_1, param_2), srgb_to_linear(param_3, param_4), srgb_to_linear(param_5, param_6));
}

highp vec3 decode_gamma(highp vec3 color)
{
    highp vec3 param_1 = color;
    highp float param_2 = 2.400000095367431640625;
    return srgb_to_linear(param_1, param_2);
}

highp float get_luminance(highp vec3 color)
{
    return dot(color, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
}

highp vec3 apply_floor(highp vec3 color, inout highp float _floor)
{
    if (_floor == 0.0)
    {
        return color;
    }
    highp vec3 param_1 = color;
    highp float luminance = get_luminance(param_1);
    _floor *= (1.0 - luminance);
    return (color + vec3(_floor)) / vec3(1.0 + _floor);
}

highp vec3 INPUT(inout highp vec3 color)
{
    highp float color_floor = FloorProfile.x;
    highp vec3 param_1 = color;
    color = decode_gamma(param_1);
    highp vec3 param_2 = color;
    highp float param_3 = color_floor;
    highp vec3 _1186 = apply_floor(param_2, param_3);
    color = _1186;
    return color;
}

highp vec2 vec2o(highp vec2 v)
{
    return mix(v, v.yx, vec2(float(ScreenOrientation)));
}

highp vec3 apply_interlace(highp vec2 pix_coord, highp vec3 even_color, highp vec3 uneven_color)
{
    if (global.SCREEN_INTERLACED == 0.0)
    {
        return even_color + uneven_color;
    }
    highp float interlace_frame = float(FrameCounts.x);
    highp vec2 param_1 = pix_coord;
    bool even = (int(floor(vec2o(param_1).y)) % 2) != 0;
    highp vec3 progressive = even_color + uneven_color;
    highp vec3 interlace = mix(mix(even_color, uneven_color, vec3(float(even))), mix(even_color, uneven_color, vec3(float(!even))), vec3(interlace_frame));
    return mix(progressive, interlace, vec3(global.SCREEN_INTERLACED));
}

highp vec3 get_raw_color(highp sampler2D source, highp vec2 tex_coord, highp vec2 tex_size)
{
    highp vec2 pix_coord = tex_coord * tex_size;
    highp vec3 color0 = vec3(0.0);
    highp vec3 param_1 = texture(source, tex_coord).xyz;
    highp vec3 _1730 = INPUT(param_1);
    highp vec3 color1 = _1730;
    highp vec2 param_2 = pix_coord;
    highp vec3 param_3 = color0;
    highp vec3 param_4 = color1;
    return apply_interlace(param_2, param_3, param_4);
}

highp vec2 get_scanlines_pixel_coordinate(highp vec2 tex_coord, highp vec2 tex_size)
{
    highp vec2 pix_coord = tex_coord * tex_size;
    pix_coord += vec2(0.5);
    return pix_coord;
}

highp vec2 get_scanlines_texel_coordinate(inout highp vec2 pix_coord, highp vec2 tex_size)
{
    highp vec2 multiple = vec2(1.0, ScreenMultipleProfile.x);
    highp vec2 tex_offset = vec2(0.0);
    if (ScreenMultipleProfile.x > 1.0)
    {
        tex_offset += (vec2(-0.5, 0.5) / multiple);
    }
    else
    {
        tex_offset += vec2(-0.5, 0.5);
    }
    if (ScreenMultipleProfile.y > 1.0)
    {
        tex_offset += vec2(-0.5, 0.0);
    }
    if (ScreenMultipleProfile.x > 1.0)
    {
        tex_offset += ((vec2(0.0, 0.5) / multiple) * (ScreenMultipleProfile.x - 1.0));
    }
    highp vec2 param_1 = tex_offset;
    pix_coord = floor(pix_coord) + vec2o(param_1);
    return pix_coord / tex_size;
}

highp vec2 vec2ox(highp vec2 v, highp float f)
{
    return mix(vec2(v.x, f), vec2(f, v.y), vec2(float(ScreenOrientation)));
}

highp vec2 vec2oy(highp vec2 v, highp float f)
{
    return mix(vec2(f, v.y), vec2(v.x, f), vec2(float(ScreenOrientation)));
}

highp vec3 get_half_beam_color(highp sampler2D source, highp vec2 tex_coord, highp vec2 delta_x, highp vec2 delta_y, highp vec4 beam_filter)
{
    highp vec3 param_1 = texture(source, (tex_coord - delta_x) - delta_y).xyz;
    highp vec3 _1509 = INPUT(param_1);
    highp vec3 x = _1509;
    highp vec3 param_2 = texture(source, tex_coord - delta_y).xyz;
    highp vec3 _1518 = INPUT(param_2);
    highp vec3 y = _1518;
    highp vec3 param_3 = texture(source, (tex_coord + delta_x) - delta_y).xyz;
    highp vec3 _1529 = INPUT(param_3);
    highp vec3 z = _1529;
    highp vec3 param_4 = texture(source, (tex_coord + (delta_x * 2.0)) - delta_y).xyz;
    highp vec3 _1541 = INPUT(param_4);
    highp vec3 w = _1541;
    highp vec3 color = mat4x3(vec3(x), vec3(y), vec3(z), vec3(w)) * beam_filter;
    highp vec3 color_step = step(vec3(0.0), abs(x - y) * abs(z - w));
    highp vec3 color_clamp = clamp(color, min(y, z), max(y, z));
    color = mix(color, color_clamp, color_step * AntiRining);
    return color;
}

highp float max_color(highp vec3 color)
{
    return max(max(color.x, color.y), color.z);
}

highp vec3 get_half_scanlines_factor(highp vec3 color, highp float position)
{
    highp float min_width = BeamProfile.x;
    highp float max_width = BeamProfile.y;
    highp float slope = BeamProfile.z;
    highp float strength = BeamProfile.w;
    highp vec3 param_1 = color;
    highp float param_2 = param.SCANLINES_COLOR_BURN;
    highp float param_3 = 0.0;
    highp float param_4 = 0.0;
    highp float param_5 = 1.0;
    highp vec3 width_limit = mix(vec3(max_color(param_1)), color, vec3(mix_master(param_2, param_3, param_4, param_5)));
    highp vec3 width = mix(vec3(min_width), vec3(max_width), width_limit);
    highp vec3 factor = vec3(position) / (width + vec3(9.9999997473787516355514526367188e-06));
    factor = exp(pow(factor, vec3(slope)) * ((-10.0) * strength));
    return factor;
}

highp vec3 get_scanlines_color(highp sampler2D source, inout highp vec2 tex_coord, highp vec2 tex_size, out highp vec3 scanlines_factor)
{
    tex_coord += vec2(9.9999997473787516355514526367188e-06);
    highp vec2 pix_coord = vec2(0.0);
    highp vec2 param_1 = tex_coord;
    highp vec2 param_2 = tex_size;
    pix_coord = get_scanlines_pixel_coordinate(param_1, param_2);
    highp vec2 param_3 = pix_coord;
    highp vec2 param_4 = tex_size;
    highp vec2 _1753 = get_scanlines_texel_coordinate(param_3, param_4);
    tex_coord = _1753;
    highp vec2 tex_offset = vec2(1.0) / tex_size;
    highp vec2 param_5 = tex_offset;
    highp float param_6 = 0.0;
    highp vec2 tex_offset_x = vec2ox(param_5, param_6);
    highp vec2 param_7 = tex_offset;
    highp float param_8 = 0.0;
    highp vec2 tex_offset_y = vec2oy(param_7, param_8);
    highp vec2 param_9 = pix_coord;
    highp vec2 pix_fract = fract(vec2o(param_9));
    highp vec4 beam_filter = vec4((pix_fract.x * pix_fract.x) * pix_fract.x, pix_fract.x * pix_fract.x, pix_fract.x, 1.0) * BeamFilter;
    highp vec2 param_10 = tex_coord;
    highp vec2 param_11 = tex_offset_x;
    highp vec2 param_12 = tex_offset_y;
    highp vec4 param_13 = beam_filter;
    highp vec3 color0 = get_half_beam_color(source, param_10, param_11, param_12, param_13);
    highp vec2 param_14 = tex_coord;
    highp vec2 param_15 = tex_offset_x;
    highp vec2 param_16 = vec2(0.0);
    highp vec4 param_17 = beam_filter;
    highp vec3 color1 = get_half_beam_color(source, param_14, param_15, param_16, param_17);
    highp vec3 param_18 = color0;
    highp float param_19 = pix_fract.y;
    highp vec3 factor0 = get_half_scanlines_factor(param_18, param_19);
    highp vec3 param_20 = color1;
    highp float param_21 = 1.0 - pix_fract.y;
    highp vec3 factor1 = get_half_scanlines_factor(param_20, param_21);
    highp vec2 param_22 = pix_coord;
    highp vec3 param_23 = factor0;
    highp vec3 param_24 = factor1;
    scanlines_factor = apply_interlace(param_22, param_23, param_24);
    highp vec2 param_25 = pix_coord;
    highp vec3 param_26 = color0 * factor0;
    highp vec3 param_27 = color1 * factor1;
    return apply_interlace(param_25, param_26, param_27);
}

highp vec3 blend_colors(highp vec3 raw_color, highp vec3 scanlines_color)
{
    highp float param_1 = param.SCANLINES_STRENGTH;
    highp float param_2 = 0.0;
    highp float param_3 = 0.0;
    highp float param_4 = 1.0;
    if (mix_master(param_1, param_2, param_3, param_4) == 0.0)
    {
        return raw_color;
    }
    highp float param_5 = param.SCANLINES_STRENGTH;
    highp float param_6 = 0.0;
    highp float param_7 = 0.0;
    highp float param_8 = 1.0;
    highp float merge_limit = min(1.0, mix_master(param_5, param_6, param_7, param_8) * 8.0);
    return mix(raw_color, scanlines_color, vec3(merge_limit));
}

highp vec2 shift_x_each_x(highp vec2 pixCoord, highp float amount, highp float size)
{
    return vec2(mix(0.0, amount, floor(pixCoord.x / size)), 0.0);
}

highp vec2 shift_y_every_x(highp vec2 pixCoord, highp float amount, highp float size)
{
    return vec2(0.0, mix(0.0, amount, floor(mod(pixCoord.x / size, 2.0))));
}

highp vec2 shift_x_every_y(highp vec2 pixCoord, highp float amount, highp float size)
{
    return vec2(mix(0.0, amount, floor(mod(pixCoord.y / size, 2.0))), 0.0);
}

int get_index(highp float pixCoord, int count)
{
    return int(floor(mod(pixCoord, float(count))));
}

highp vec3 get_subpixel_color(highp vec2 pixCoord, highp vec3 c1, highp vec3 c2, highp vec3 c3, highp vec3 c4, int count)
{
    highp vec3 colors[4] = vec3[](c1, c2, c3, c4);
    highp float param_1 = pixCoord.x;
    int param_2 = count;
    return colors[get_index(param_1, param_2)];
}

highp float round_box(highp vec2 point, highp vec2 size, highp float radius)
{
    highp vec2 _distance = (abs(point) - size) + vec2(radius);
    return (length(max(_distance, vec2(0.0))) + min(max(_distance.x, _distance.y), 0.0)) - radius;
}

highp float smooth_round_box(inout highp vec2 coord, highp vec2 bounds, highp vec2 scale, highp float radius, highp float smoothness)
{
    coord = (coord - vec2(0.5)) * (vec2(2.0) / scale);
    highp float boxMinimum = min(bounds.x, bounds.y);
    highp float boxRadius = max(radius * boxMinimum, 1.0);
    highp vec2 param_1 = coord * bounds;
    highp vec2 param_2 = bounds;
    highp float param_3 = boxRadius;
    highp float box = round_box(param_1, param_2, param_3);
    highp float boxSmoothness = 1.0 / (boxRadius * smoothness);
    highp float boxEdgeOffset = 1.0 - sqrt(boxSmoothness * 0.5);
    return smoothstep(1.0, 0.0, (box * boxSmoothness) + boxEdgeOffset);
}

highp float sharp_box(inout highp vec2 coord, highp vec2 scale)
{
    coord = abs((coord - vec2(0.5)) * 2.0) - scale;
    return step(max(coord.x, coord.y), 0.0);
}

highp vec3 get_subpixel_color(inout highp vec2 pixCoord, int size, int mask_type, inout int subpixel_type, inout int color_order, highp float radius, highp float smoothness)
{
    highp vec3 color = vec3(1.0);
    if (mask_type == 0)
    {
        return color;
    }
    pixCoord /= vec2(float(size));
    highp vec2 bounds = vec2(1.0);
    highp vec2 scale = vec2(1.0);
    subpixel_type--;
    color_order--;
    int lutIndex = (subpixel_type * 4) + color_order;
    highp vec3 c1 = _828[lutIndex];
    highp vec3 c2 = _836[lutIndex];
    highp vec3 c3 = _842[lutIndex];
    highp vec3 c4 = vec3(0.0);
    if ((mask_type == 1) || (mask_type == 2))
    {
        highp float gap = floor(0.5 * float(size)) / float(size);
        if (subpixel_type == 2)
        {
            highp vec2 _870;
            if (size > 1)
            {
                highp vec2 param_1 = pixCoord;
                highp float param_2 = gap;
                highp float param_3 = 3.0 - gap;
                _870 = shift_x_each_x(param_1, param_2, param_3);
            }
            else
            {
                _870 = vec2(0.0);
            }
            pixCoord += _870;
        }
        else
        {
            if (subpixel_type == 4)
            {
                highp vec2 _894;
                if (size > 1)
                {
                    highp vec2 param_4 = pixCoord;
                    highp float param_5 = gap;
                    highp float param_6 = 4.0 - gap;
                    _894 = shift_x_each_x(param_4, param_5, param_6);
                }
                else
                {
                    _894 = vec2(0.0);
                }
                pixCoord += _894;
            }
        }
    }
    if (mask_type == 1)
    {
        bounds = vec2(1.0, 8640.0);
    }
    else
    {
        if (mask_type == 2)
        {
            highp float height = (size == 1) ? 4.0 : 3.0;
            highp float _928;
            if (size == 1)
            {
                _928 = 0.5;
            }
            else
            {
                _928 = (size == 2) ? 0.25 : 0.16666667163372039794921875;
            }
            highp float offset = _928;
            highp float shift = (size == 3) ? 0.16666667163372039794921875 : 0.0;
            if ((subpixel_type == 0) || (subpixel_type == 1))
            {
                highp vec2 param_7 = pixCoord;
                highp float param_8 = 1.5 + shift;
                highp float param_9 = 2.0;
                pixCoord += shift_y_every_x(param_7, param_8, param_9);
                pixCoord.y *= 1.000010013580322265625;
                pixCoord.y += offset;
            }
            else
            {
                if ((subpixel_type == 2) || (subpixel_type == 3))
                {
                    highp vec2 param_10 = pixCoord;
                    highp float param_11 = 1.5 + shift;
                    highp float param_12 = 3.0;
                    pixCoord += shift_y_every_x(param_10, param_11, param_12);
                    pixCoord.y *= 1.000010013580322265625;
                    pixCoord.y += offset;
                }
                else
                {
                    if (subpixel_type == 4)
                    {
                        highp vec2 param_13 = pixCoord;
                        highp float param_14 = 1.5 + shift;
                        highp float param_15 = 4.0;
                        pixCoord += shift_y_every_x(param_13, param_14, param_15);
                        pixCoord.y *= 1.000010013580322265625;
                        pixCoord.y += offset;
                    }
                }
            }
            bounds = vec2(1.0, height);
            scale = vec2(1.0, (height - (offset * 2.0)) / height);
        }
        else
        {
            if (mask_type == 3)
            {
                if ((subpixel_type == 0) || (subpixel_type == 1))
                {
                    highp vec2 param_16 = pixCoord;
                    highp float param_17 = 1.0;
                    highp float param_18 = 1.0;
                    pixCoord += shift_x_every_y(param_16, param_17, param_18);
                }
                else
                {
                    if ((subpixel_type == 2) || (subpixel_type == 3))
                    {
                        highp float shift_1 = (size == 3) ? 0.16666667163372039794921875 : 0.0;
                        highp vec2 param_19 = pixCoord;
                        highp float param_20 = 1.5 + shift_1;
                        highp float param_21 = 1.0;
                        pixCoord += shift_x_every_y(param_19, param_20, param_21);
                        pixCoord.x *= 1.000010013580322265625;
                    }
                    else
                    {
                        if (subpixel_type == 4)
                        {
                            highp vec2 param_22 = pixCoord;
                            highp float param_23 = 2.0;
                            highp float param_24 = 1.0;
                            pixCoord += shift_x_every_y(param_22, param_23, param_24);
                        }
                    }
                }
            }
        }
    }
    highp vec2 param_25 = pixCoord;
    highp vec3 param_26 = c1;
    highp vec3 param_27 = c2;
    highp vec3 param_28 = c3;
    highp vec3 param_29 = c4;
    int param_30 = _1086[subpixel_type];
    color = get_subpixel_color(param_25, param_26, param_27, param_28, param_29, param_30);
    if (size > 2)
    {
        highp vec2 param_31 = fract(pixCoord / bounds);
        highp vec2 param_32 = bounds * 1024.0;
        highp vec2 param_33 = scale;
        highp float param_34 = radius;
        highp float param_35 = smoothness;
        highp float _1123 = smooth_round_box(param_31, param_32, param_33, param_34, param_35);
        color *= _1123;
    }
    else
    {
        highp vec2 param_36 = fract(pixCoord / bounds);
        highp vec2 param_37 = scale;
        highp float _1134 = sharp_box(param_36, param_37);
        color *= _1134;
    }
    return color;
}

highp vec3 get_mask(highp vec2 tex_coord)
{
    highp vec2 param_1 = tex_coord * global.OutputSize.xy;
    highp vec2 pix_coord = vec2o(param_1);
    int subpixel_mask = int(param.MASK_TYPE);
    int subpixel_type = int(MaskProfile.x);
    int subpixel_size = int(MaskProfile.y);
    highp float subpixel_smoothness = MaskProfile.z;
    int subpixel_color_order = int(MaskProfile.w);
    highp vec2 param_2 = pix_coord;
    int param_3 = subpixel_size;
    int param_4 = subpixel_mask;
    int param_5 = subpixel_type;
    int param_6 = subpixel_color_order;
    highp float param_7 = 1.0;
    highp float param_8 = subpixel_smoothness;
    highp vec3 _1921 = get_subpixel_color(param_2, param_3, param_4, param_5, param_6, param_7, param_8);
    highp vec3 mask = _1921;
    return mask;
}

highp vec3 apply_mask(inout highp vec3 color, highp float color_luma, highp vec2 tex_coord, inout highp vec3 mask_factor)
{
    if (int(param.MASK_TYPE) == 0)
    {
        return color;
    }
    highp vec2 param_1 = tex_coord;
    highp vec3 mask = get_mask(param_1);
    highp vec3 param_2 = mask;
    highp float mask_luma = get_luminance(param_2);
    highp float param_3 = param.MASK_COLOR_BLEED;
    highp float param_4 = 0.0;
    highp float param_5 = 0.0;
    highp float param_6 = 1.0;
    mask += vec3(mask_luma * mix_master(param_3, param_4, param_5, param_6));
    mask = mix(mask, mask + vec3(color_luma * 0.5), vec3(param.MASK_BLEND));
    highp vec3 mask_add = mask;
    highp float param_7 = param.MASK_INTENSITY;
    highp float param_8 = 0.0;
    highp float param_9 = 0.0;
    highp float param_10 = 1.0;
    mask_add += vec3((1.0 - mix_master(param_7, param_8, param_9, param_10)) * 0.5);
    mask_add = clamp(mask_add, vec3(0.0), vec3(1.0));
    highp float param_11 = param.MASK_INTENSITY;
    highp float param_12 = 0.0;
    highp float param_13 = 0.0;
    highp float param_14 = 1.0;
    mask_add += vec3(mix_master(param_11, param_12, param_13, param_14) * 0.5);
    mask = mix(mask, mask_add, vec3(param.MASK_BLEND));
    highp float param_15 = param.MASK_INTENSITY;
    highp float param_16 = 0.0;
    highp float param_17 = 0.0;
    highp float param_18 = 1.0;
    color = mix(color, color * mask, vec3(mix_master(param_15, param_16, param_17, param_18)));
    mask_factor = mask;
    return color;
}

highp float random(highp vec2 seed)
{
    highp vec2 i = vec2(23.1406917572021484375, 2.6651442050933837890625);
    return fract(cos(dot(seed, i)) * 123456.0);
}

highp vec3 apply_noise(highp vec3 color, highp float color_luma, highp vec2 tex_coord)
{
    highp float param_1 = param.CRT_NOISE_AMOUNT;
    highp float param_2 = 0.0;
    highp float param_3 = 0.0;
    highp float param_4 = 1.0;
    if (mix_master(param_1, param_2, param_3, param_4) == 0.0)
    {
        return color;
    }
    int subpixel_size = int(MaskProfile.y);
    highp float noise_floor = FloorProfile.y;
    highp float noise_frame = float(FrameCounts.y);
    highp vec2 param_5 = tex_coord * global.OutputSize.xy;
    highp vec2 screen_coord = vec2o(param_5);
    screen_coord = floor(screen_coord / vec2(float(subpixel_size))) * float(subpixel_size);
    highp vec2 param_6 = screen_coord * (noise_frame + 1.0);
    highp float _noise = random(param_6);
    highp float mul_noise = _noise * 2.0;
    highp float add_noise = (_noise * (1.0 - color_luma)) * noise_floor;
    highp float param_7 = param.CRT_NOISE_AMOUNT;
    highp float param_8 = 0.0;
    highp float param_9 = 0.0;
    highp float param_10 = 1.0;
    return mix(color, (color * mul_noise) + vec3(add_noise), vec3(((1.0 - color_luma) * mix_master(param_7, param_8, param_9, param_10)) * 0.25));
}

highp vec3 apply_color_overflow(inout highp vec3 color, highp float overflow)
{
    if (overflow == 0.0)
    {
        return color;
    }
    highp vec3 color_overflow = (color * color) * overflow;
    color.x += (0.15205152332782745361328125 * color_overflow.y);
    color.x += (0.0153497196733951568603515625 * color_overflow.z);
    color.y += (0.15205152332782745361328125 * color_overflow.x);
    color.y += (0.0516374409198760986328125 * color_overflow.z);
    color.z += (0.0153497196733951568603515625 * color_overflow.x);
    color.z += (0.0516374409198760986328125 * color_overflow.y);
    return color;
}

highp vec3 apply_color_overflow(highp vec3 color)
{
    highp float param_1 = param.COLOR_OVERFLOW;
    highp float param_2 = 0.0;
    highp float param_3 = 0.0;
    highp float param_4 = 2.0;
    highp vec3 param_5 = color;
    highp float param_6 = mix_master(param_1, param_2, param_3, param_4);
    highp vec3 _2027 = apply_color_overflow(param_5, param_6);
    return _2027;
}

highp float get_vignette_factor(inout highp vec2 tex_coord)
{
    highp float param_1 = param.CRT_VIGNETTE_AMOUNT;
    highp float param_2 = 0.0;
    highp float param_3 = 0.0;
    highp float param_4 = 1.0;
    if (mix_master(param_1, param_2, param_3, param_4) == 0.0)
    {
        return 1.0;
    }
    highp float param_5 = param.CRT_VIGNETTE_AMOUNT;
    highp float param_6 = 0.0;
    highp float param_7 = 0.0;
    highp float param_8 = 1.0;
    highp float amount = mix_master(param_5, param_6, param_7, param_8);
    tex_coord -= vec2(0.5);
    highp float vignette_radius = 1.0 - (amount * 0.25);
    highp float vignette_length = length(tex_coord);
    highp float vignette_blur = (amount * 0.125) + 0.375;
    highp float vignette = smoothstep(vignette_radius, vignette_radius - vignette_blur, vignette_length);
    return clamp(vignette, 0.0, 1.0);
}

highp float get_round_corner_factor(highp vec2 tex_coord)
{
    highp float param_1 = param.CRT_CORNER_RAIDUS;
    highp float param_2 = 0.0;
    highp float param_3 = 0.0;
    highp float param_4 = 0.25;
    if (mix_master(param_1, param_2, param_3, param_4) == 0.0)
    {
        return 1.0;
    }
    highp float param_5 = param.CRT_CORNER_RAIDUS;
    highp float param_6 = 0.0;
    highp float param_7 = 0.0;
    highp float param_8 = 0.25;
    highp vec2 param_9 = tex_coord;
    highp vec2 param_10 = global.OutputSize.xy;
    highp vec2 param_11 = vec2(1.0);
    highp float param_12 = mix_master(param_5, param_6, param_7, param_8);
    highp float param_13 = param.CRT_CORNER_SMOOTHNESS;
    highp float _1439 = smooth_round_box(param_9, param_10, param_11, param_12, param_13);
    return _1439;
}

highp float get_brightness_compensation(highp float color_luma)
{
    highp float mask_blend = 1.0 - ((1.0 - param.MASK_BLEND) * (1.0 - param.MASK_BLEND));
    highp float _1158;
    if (int(param.COLOR_COMPENSATION) > 0)
    {
        _1158 = mix(BrightnessCompensation, BrightnessCompensation * (1.0 - color_luma), mask_blend);
    }
    else
    {
        _1158 = 0.0;
    }
    return _1158;
}

highp vec3 apply_brightness(highp vec3 color, highp float brightness)
{
    return color * (1.0 + brightness);
}

highp vec3 apply_contrast(highp vec3 color, highp float contrast)
{
    if (contrast == 0.0)
    {
        return color;
    }
    highp vec3 param_1 = color;
    highp float linear = clamp(max_color(param_1), 0.0, 1.0);
    highp float nonlinear = linear;
    nonlinear = (nonlinear * 2.0) - 1.0;
    nonlinear = sin((nonlinear * 3.141592502593994140625) * 0.5);
    nonlinear = (nonlinear + 1.0) * 0.5;
    highp float scale = mix(linear, nonlinear, contrast);
    highp float factor = scale / (linear + 9.9999997473787516355514526367188e-06);
    return color * factor;
}

highp vec3 apply_temperature(highp vec3 color, highp float white_point_relative)
{
    if (white_point_relative == 0.0)
    {
        return color;
    }
    highp mat3 _553;
    if (white_point_relative < 0.0)
    {
        _553 = mat3(vec3(1.04668915271759033203125, 0.056597299873828887939453125, -0.02677500061690807342529296875), vec3(-0.006178599782288074493408203125, 0.9779288768768310546875, 0.0521964989602565765380859375), vec3(-0.055953301489353179931640625, -0.0360764004290103912353515625, 0.841718494892120361328125));
    }
    else
    {
        _553 = mat3(vec3(0.969639599323272705078125, -0.0362020991742610931396484375, 0.0240234993398189544677734375), vec3(0.001201599952764809131622314453125, 1.01146495342254638671875, -0.044550500810146331787109375), vec3(0.044388599693775177001953125, 0.02780899964272975921630859375, 1.129950046539306640625));
    }
    highp mat3 white_point = _553;
    return mix(color, color * white_point, vec3(abs(white_point_relative)));
}

highp vec3 apply_saturation(highp vec3 color, highp float saturation)
{
    if (saturation == 1.0)
    {
        return color;
    }
    highp vec3 param_1 = color;
    highp float luminance = get_luminance(param_1);
    return mix(vec3(luminance), color, vec3(saturation));
}

highp float linear_to_srgb(highp float value, highp float gamma)
{
    highp float _331;
    if (value <= 0.0031306999735534191131591796875)
    {
        _331 = value * 12.9200000762939453125;
    }
    else
    {
        _331 = (1.05499994754791259765625 * pow(value, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    return _331;
}

highp vec3 linear_to_srgb(highp vec3 color, highp float gamma)
{
    highp float param_1 = color.x;
    highp float param_2 = gamma;
    highp float param_3 = color.y;
    highp float param_4 = gamma;
    highp float param_5 = color.z;
    highp float param_6 = gamma;
    return vec3(linear_to_srgb(param_1, param_2), linear_to_srgb(param_3, param_4), linear_to_srgb(param_5, param_6));
}

highp vec3 encode_gamma(highp vec3 color)
{
    highp vec3 param_1 = color;
    highp float param_2 = 2.400000095367431640625;
    return linear_to_srgb(param_1, param_2);
}

highp vec3 OUTPUT(inout highp vec3 color, highp float color_luma)
{
    highp float param_1 = color_luma;
    highp float brightness_compensation = get_brightness_compensation(param_1);
    highp vec3 param_2 = color;
    highp float param_3 = brightness_compensation;
    color = apply_brightness(param_2, param_3);
    highp float param_4 = param.COLOR_BRIGHTNESS;
    highp float param_5 = 0.0;
    highp float param_6 = -1.0;
    highp float param_7 = 4.0;
    highp vec3 param_8 = color;
    highp float param_9 = mix_master(param_4, param_5, param_6, param_7);
    color = apply_brightness(param_8, param_9);
    highp float param_10 = param.COLOR_CONTRAST;
    highp float param_11 = 0.0;
    highp float param_12 = -1.0;
    highp float param_13 = 2.0;
    highp vec3 param_14 = color;
    highp float param_15 = mix_master(param_10, param_11, param_12, param_13);
    color = apply_contrast(param_14, param_15);
    highp float param_16 = param.COLOR_TEMPERATUE * (-1.0);
    highp float param_17 = 0.0;
    highp float param_18 = -1.0;
    highp float param_19 = 1.0;
    highp vec3 param_20 = color;
    highp float param_21 = mix_master(param_16, param_17, param_18, param_19);
    color = apply_temperature(param_20, param_21);
    highp float param_22 = param.COLOR_SATURATION;
    highp float param_23 = 1.0;
    highp float param_24 = 0.0;
    highp float param_25 = 2.0;
    highp vec3 param_26 = color;
    highp float param_27 = mix_master(param_22, param_23, param_24, param_25);
    color = apply_saturation(param_26, param_27);
    highp vec3 param_28 = color;
    color = encode_gamma(param_28);
    return color;
}

void main()
{
    highp vec2 tex_size = TexSize;
    highp vec2 tex_coord = TexCoord;
    highp vec2 param_1 = tex_coord;
    highp vec2 _2119 = apply_cubic_lens_distortion(param_1);
    highp vec2 tex_coord_curved = _2119;
    highp vec2 param_2 = tex_coord_curved;
    highp vec2 param_3 = tex_size;
    highp vec2 tex_coord_curved_sharpened = apply_sharp_bilinear_filtering(param_2, param_3);
    highp vec2 scan_coord = ScanTexCoord;
    highp vec2 param_4 = scan_coord;
    highp vec2 _2132 = apply_cubic_lens_distortion(param_4);
    highp vec2 scan_coord_curved = _2132;
    highp vec2 param_5 = scan_coord_curved;
    highp vec2 param_6 = tex_size;
    highp vec2 scan_coord_curved_sharpened = apply_sharp_bilinear_filtering(param_5, param_6);
    highp vec2 param_7 = tex_coord_curved_sharpened;
    highp vec2 param_8 = tex_size;
    highp vec3 raw_color = get_raw_color(Source, param_7, param_8);
    highp vec3 scanlines_factor = vec3(0.0);
    highp vec2 param_9 = scan_coord_curved;
    highp vec2 param_10 = tex_size;
    highp vec3 param_11;
    highp vec3 _2153 = get_scanlines_color(Source, param_9, param_10, param_11);
    scanlines_factor = param_11;
    highp vec3 scanlines_color = _2153;
    highp vec3 param_12 = raw_color;
    highp vec3 param_13 = scanlines_color;
    highp vec3 color = blend_colors(param_12, param_13);
    highp vec3 param_14 = color;
    highp float color_luma = get_luminance(param_14);
    highp vec3 mask_factor = vec3(0.0);
    highp vec3 param_15 = color;
    highp float param_16 = color_luma;
    highp vec2 param_17 = tex_coord;
    highp vec3 param_18;
    highp vec3 _2173 = apply_mask(param_15, param_16, param_17, param_18);
    mask_factor = param_18;
    color = _2173;
    highp vec3 param_19 = color;
    highp float param_20 = color_luma;
    highp vec2 param_21 = tex_coord;
    color = apply_noise(param_19, param_20, param_21);
    highp vec3 param_22 = color;
    color = apply_color_overflow(param_22);
    highp vec2 param_23 = tex_coord_curved;
    highp float _2187 = get_vignette_factor(param_23);
    color *= _2187;
    highp vec2 param_24 = tex_coord_curved;
    color *= get_round_corner_factor(param_24);
    highp vec3 param_25 = color;
    highp float param_26 = color_luma;
    highp vec3 _2201 = OUTPUT(param_25, param_26);
    FragColor = vec4(_2201, 1.0);
}

