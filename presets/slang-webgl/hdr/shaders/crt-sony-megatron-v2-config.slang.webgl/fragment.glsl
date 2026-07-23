#version 300 es
precision highp float;
precision highp int;

const float _585[12] = float[](4.0, 2.0, 1.0, 1.0, 7.0, 4.0, 3.0, 2.0, 13.0, 7.0, 5.0, 4.0);
const uint _614[39] = uint[](1u, 1u, 9u, 1u, 1u, 9u, 1u, 1u, 9u, 1u, 1u, 9u, 5u, 9u, 5u, 5u, 9u, 5u, 5u, 9u, 5u, 5u, 9u, 5u, 9u, 5u, 1u, 9u, 5u, 1u, 9u, 5u, 1u, 9u, 5u, 1u, 0u, 0u, 0u);
const uint _647[36] = uint[](2385u, 1425u, 345u, 354u, 594u, 2181u, 147u, 147u, 147u, 147u, 147u, 147u, 10048785u, 5609745u, 1136025u, 2385u, 1425u, 345u, 345u, 405u, 2385u, 354u, 594u, 2181u, 0u, 0u, 0u, 10048785u, 5609745u, 1136025u, 2516097u, 1468545u, 338313u, 2385u, 1425u, 345u);
const uint _668[12] = uint[](4u, 6u, 0u, 0u, 4u, 4u, 4u, 6u, 0u, 4u, 6u, 4u);
const uint _680[12] = uint[](15u, 63u, 0u, 0u, 15u, 15u, 15u, 63u, 0u, 15u, 63u, 15u);
const float _715[12] = float[](6.0, 2.0, 1.0, 1.0, 12.0, 6.0, 2.0, 2.0, 12.0, 12.0, 6.0, 6.0);
const float _722[12] = float[](4.0, 2.0, 1.0, 1.0, 8.0, 4.0, 2.0, 2.0, 8.0, 8.0, 4.0, 4.0);
const uint _760[36] = uint[](5869845u, 9785625u, 5314965u, 354u, 594u, 2181u, 147u, 147u, 147u, 147u, 147u, 147u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u);
const uint _775[36] = uint[](1136025u, 1153365u, 10048785u, 2181u, 1161u, 354u, 147u, 147u, 147u, 147u, 147u, 147u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u);
const float _1323[12] = float[](4.0, 2.0, 1.0, 1.0, 7.0, 4.0, 3.0, 2.0, 7.0, 7.0, 5.0, 4.0);
const float _1329[12] = float[](4.0, 4.0, 1.0, 1.0, 8.0, 6.0, 4.0, 4.0, 6.0, 6.0, 4.0, 4.0);
const uint _1441[36] = uint[](2385u, 1425u, 345u, 354u, 594u, 2181u, 147u, 147u, 147u, 147u, 147u, 147u, 10048785u, 5609745u, 1136025u, 2385u, 1425u, 345u, 345u, 405u, 2385u, 354u, 594u, 2181u, 10048785u, 5609745u, 1136025u, 10048785u, 5609745u, 1136025u, 2516097u, 1468545u, 338313u, 2385u, 1425u, 345u);

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    uint HDRMode;
    highp float PaperWhiteNits;
    highp float MaxNits;
    highp float hcrt_r709_gamma_out;
    highp float hcrt_srgb_gamma_out;
    highp float hcrt_p3_gamma_out;
    highp float hcrt_adobe_gamma_out;
    highp float hcrt_r709_gamma_cutoff;
    highp float hcrt_srgb_gamma_cutoff;
    highp float hcrt_h_size;
    highp float hcrt_v_size;
    highp float hcrt_h_cent;
    highp float hcrt_v_cent;
};

uniform UBO global;

struct Push
{
    highp float hcrt_colour_space;
    highp float hcrt_max_nits;
    highp float hcrt_paper_white_nits;
    highp float hcrt_expand_gamut;
    highp float hcrt_lcd_resolution;
    highp float hcrt_lcd_subpixel;
    highp float hcrt_red_vertical_convergence;
    highp float hcrt_green_vertical_convergence;
    highp float hcrt_blue_vertical_convergence;
    highp float hcrt_red_horizontal_convergence;
    highp float hcrt_green_horizontal_convergence;
    highp float hcrt_blue_horizontal_convergence;
    highp float hcrt_bloom_strength;
    highp float hcrt_crt_screen_type;
    highp float hcrt_crt_resolution;
    highp float hcrt_red_scanline_min;
    highp float hcrt_red_scanline_max;
    highp float hcrt_red_scanline_attack;
    highp float hcrt_green_scanline_min;
    highp float hcrt_green_scanline_max;
    highp float hcrt_green_scanline_attack;
    highp float hcrt_blue_scanline_min;
    highp float hcrt_blue_scanline_max;
    highp float hcrt_blue_scanline_attack;
    highp float hcrt_red_beam_sharpness;
    highp float hcrt_red_beam_attack;
    highp float hcrt_green_beam_sharpness;
    highp float hcrt_green_beam_attack;
    highp float hcrt_blue_beam_sharpness;
    highp float hcrt_blue_beam_attack;
};

uniform Push params;

uniform highp sampler2D SourceSDR;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

uint GetApertureGrilleMask(uint lcd_resolution, uint crt_resolution, uint lcd_subpixel, highp vec2 current_pos)
{
    int index = int((lcd_resolution * 4u) + crt_resolution);
    highp float maskSize = _585[index];
    uint mask = uint(floor(mod(current_pos.x, maskSize)));
    if ((lcd_resolution == 2u) && (crt_resolution == 0u))
    {
        if (mask < 13u)
        {
            return _614[(mask * 3u) + lcd_subpixel];
        }
        return uint(int(mask < 13u));
    }
    uint pattern = _647[(((lcd_resolution * 4u) * 3u) + (crt_resolution * 3u)) + lcd_subpixel];
    if (pattern == 147u)
    {
        return 147u;
    }
    uint shift = _668[(lcd_resolution * 4u) + crt_resolution];
    uint mask_bits = _680[(lcd_resolution * 4u) + crt_resolution];
    if ((shift == 0u) || (mask_bits == 0u))
    {
        return pattern;
    }
    return (pattern >> (mask * shift)) & mask_bits;
}

uint GetShadowMask(uint lcd_resolution, uint crt_resolution, uint lcd_subpixel, highp vec2 current_pos)
{
    int index = int((lcd_resolution * 4u) + crt_resolution);
    highp float maskSizeX = _715[index];
    highp float maskSizeY = _722[index];
    uint mask = uint(floor(mod(current_pos.x, maskSizeX)));
    uint shadow_y = uint(floor(mod(current_pos.y, maskSizeY)));
    if (lcd_resolution == 0u)
    {
        uint split_point = uint((crt_resolution == 1u) ? 1 : 2);
        uint pattern;
        if (shadow_y < split_point)
        {
            pattern = _760[(((lcd_resolution * 4u) * 3u) + (crt_resolution * 3u)) + lcd_subpixel];
        }
        else
        {
            pattern = _775[(((lcd_resolution * 4u) * 3u) + (crt_resolution * 3u)) + lcd_subpixel];
        }
        if ((crt_resolution == 2u) || (crt_resolution == 3u))
        {
            return pattern;
        }
        uint shift_amount = uint((crt_resolution == 0u) ? 4 : 6);
        uint mask_bits = uint((crt_resolution == 0u) ? 15 : 63);
        return (pattern >> (mask * shift_amount)) & mask_bits;
    }
    if (lcd_resolution == 1u)
    {
        if (crt_resolution == 0u)
        {
            if (shadow_y < 4u)
            {
                if (lcd_subpixel == 0u)
                {
                    int _836;
                    if (mask < 12u)
                    {
                        int _841;
                        if (mask < 2u)
                        {
                            _841 = 5;
                        }
                        else
                        {
                            int _848;
                            if (mask < 6u)
                            {
                                _848 = 1;
                            }
                            else
                            {
                                _848 = (mask < 10u) ? 9 : 5;
                            }
                            _841 = _848;
                        }
                        _836 = _841;
                    }
                    else
                    {
                        _836 = 0;
                    }
                    return uint(_836);
                }
                if (lcd_subpixel == 1u)
                {
                    int _868;
                    if (mask < 12u)
                    {
                        int _873;
                        if (mask < 2u)
                        {
                            _873 = 9;
                        }
                        else
                        {
                            int _879;
                            if (mask < 6u)
                            {
                                _879 = 1;
                            }
                            else
                            {
                                _879 = (mask < 10u) ? 5 : 9;
                            }
                            _873 = _879;
                        }
                        _868 = _873;
                    }
                    else
                    {
                        _868 = 0;
                    }
                    return uint(_868);
                }
                if (lcd_subpixel == 2u)
                {
                    int _898;
                    if (mask < 12u)
                    {
                        int _903;
                        if (mask < 2u)
                        {
                            _903 = 5;
                        }
                        else
                        {
                            int _909;
                            if (mask < 6u)
                            {
                                _909 = 9;
                            }
                            else
                            {
                                _909 = (mask < 10u) ? 1 : 5;
                            }
                            _903 = _909;
                        }
                        _898 = _903;
                    }
                    else
                    {
                        _898 = 0;
                    }
                    return uint(_898);
                }
            }
            else
            {
                if (lcd_subpixel == 0u)
                {
                    int _929;
                    if (mask < 12u)
                    {
                        int _934;
                        if (mask < 4u)
                        {
                            _934 = 9;
                        }
                        else
                        {
                            _934 = (mask < 8u) ? 5 : 1;
                        }
                        _929 = _934;
                    }
                    else
                    {
                        _929 = 0;
                    }
                    return uint(_929);
                }
                if (lcd_subpixel == 1u)
                {
                    int _953;
                    if (mask < 12u)
                    {
                        int _958;
                        if (mask < 4u)
                        {
                            _958 = 5;
                        }
                        else
                        {
                            _958 = (mask < 8u) ? 9 : 1;
                        }
                        _953 = _958;
                    }
                    else
                    {
                        _953 = 0;
                    }
                    return uint(_953);
                }
                if (lcd_subpixel == 2u)
                {
                    int _976;
                    if (mask < 12u)
                    {
                        int _981;
                        if (mask < 4u)
                        {
                            _981 = 1;
                        }
                        else
                        {
                            _981 = (mask < 8u) ? 5 : 9;
                        }
                        _976 = _981;
                    }
                    else
                    {
                        _976 = 0;
                    }
                    return uint(_976);
                }
            }
            return 0u;
        }
        else
        {
            if (shadow_y < uint((crt_resolution == 1u) ? 2 : 1))
            {
                if (crt_resolution == 1u)
                {
                    int _1010;
                    if (lcd_subpixel == 0u)
                    {
                        _1010 = 5869845;
                    }
                    else
                    {
                        _1010 = (lcd_subpixel == 1u) ? 9785625 : 5314965;
                    }
                    uint pattern_1 = uint(_1010);
                    return (pattern_1 >> (mask * 4u)) & 15u;
                }
                else
                {
                    int _1032;
                    if (lcd_subpixel == 0u)
                    {
                        _1032 = 354;
                    }
                    else
                    {
                        _1032 = (lcd_subpixel == 1u) ? 594 : 2181;
                    }
                    uint pattern_2 = uint(_1032);
                    return (pattern_2 >> (mask * 6u)) & 63u;
                }
            }
            else
            {
                if (crt_resolution == 1u)
                {
                    int _1058;
                    if (lcd_subpixel == 0u)
                    {
                        _1058 = 1136025;
                    }
                    else
                    {
                        _1058 = (lcd_subpixel == 1u) ? 1153365 : 10048785;
                    }
                    uint pattern_3 = uint(_1058);
                    return (pattern_3 >> (mask * 4u)) & 15u;
                }
                else
                {
                    int _1080;
                    if (lcd_subpixel == 0u)
                    {
                        _1080 = 2181;
                    }
                    else
                    {
                        _1080 = (lcd_subpixel == 1u) ? 1161 : 354;
                    }
                    uint pattern_4 = uint(_1080);
                    return (pattern_4 >> (mask * 6u)) & 63u;
                }
            }
        }
    }
    if (lcd_resolution == 2u)
    {
        if ((crt_resolution == 0u) || (crt_resolution == 1u))
        {
            if (shadow_y < 4u)
            {
                if (lcd_subpixel == 0u)
                {
                    int _1117;
                    if (mask < 12u)
                    {
                        int _1122;
                        if (mask < 2u)
                        {
                            _1122 = 5;
                        }
                        else
                        {
                            int _1128;
                            if (mask < 6u)
                            {
                                _1128 = 1;
                            }
                            else
                            {
                                _1128 = (mask < 10u) ? 9 : 5;
                            }
                            _1122 = _1128;
                        }
                        _1117 = _1122;
                    }
                    else
                    {
                        _1117 = 0;
                    }
                    return uint(_1117);
                }
                if (lcd_subpixel == 1u)
                {
                    int _1147;
                    if (mask < 12u)
                    {
                        int _1152;
                        if (mask < 2u)
                        {
                            _1152 = 9;
                        }
                        else
                        {
                            int _1158;
                            if (mask < 6u)
                            {
                                _1158 = 1;
                            }
                            else
                            {
                                _1158 = (mask < 10u) ? 5 : 9;
                            }
                            _1152 = _1158;
                        }
                        _1147 = _1152;
                    }
                    else
                    {
                        _1147 = 0;
                    }
                    return uint(_1147);
                }
                if (lcd_subpixel == 2u)
                {
                    int _1177;
                    if (mask < 12u)
                    {
                        int _1182;
                        if (mask < 2u)
                        {
                            _1182 = 5;
                        }
                        else
                        {
                            int _1188;
                            if (mask < 6u)
                            {
                                _1188 = 9;
                            }
                            else
                            {
                                _1188 = (mask < 10u) ? 1 : 5;
                            }
                            _1182 = _1188;
                        }
                        _1177 = _1182;
                    }
                    else
                    {
                        _1177 = 0;
                    }
                    return uint(_1177);
                }
            }
            else
            {
                if (lcd_subpixel == 0u)
                {
                    int _1208;
                    if (mask < 12u)
                    {
                        int _1213;
                        if (mask < 4u)
                        {
                            _1213 = 9;
                        }
                        else
                        {
                            _1213 = (mask < 8u) ? 5 : 1;
                        }
                        _1208 = _1213;
                    }
                    else
                    {
                        _1208 = 0;
                    }
                    return uint(_1208);
                }
                if (lcd_subpixel == 1u)
                {
                    int _1231;
                    if (mask < 12u)
                    {
                        int _1236;
                        if (mask < 4u)
                        {
                            _1236 = 5;
                        }
                        else
                        {
                            _1236 = (mask < 8u) ? 9 : 1;
                        }
                        _1231 = _1236;
                    }
                    else
                    {
                        _1231 = 0;
                    }
                    return uint(_1231);
                }
                if (lcd_subpixel == 2u)
                {
                    int _1254;
                    if (mask < 12u)
                    {
                        int _1259;
                        if (mask < 4u)
                        {
                            _1259 = 1;
                        }
                        else
                        {
                            _1259 = (mask < 8u) ? 5 : 9;
                        }
                        _1254 = _1259;
                    }
                    else
                    {
                        _1254 = 0;
                    }
                    return uint(_1254);
                }
            }
            return 0u;
        }
        else
        {
            if (shadow_y < 2u)
            {
                int _1280;
                if (lcd_subpixel == 0u)
                {
                    _1280 = 5869845;
                }
                else
                {
                    _1280 = (lcd_subpixel == 1u) ? 9785625 : 5314965;
                }
                uint pattern_5 = uint(_1280);
                return (pattern_5 >> (mask * 4u)) & 15u;
            }
            else
            {
                int _1299;
                if (lcd_subpixel == 0u)
                {
                    _1299 = 1136025;
                }
                else
                {
                    _1299 = (lcd_subpixel == 1u) ? 1153365 : 10048785;
                }
                uint pattern_6 = uint(_1299);
                return (pattern_6 >> (mask * 4u)) & 15u;
            }
        }
    }
    return 0u;
}

uint GetSlotMask(uint lcd_resolution, uint crt_resolution, uint lcd_subpixel, highp vec2 current_pos)
{
    int index = int((lcd_resolution * 4u) + crt_resolution);
    highp float maskSizeX = _1323[index];
    highp float maskSizeY = _1329[index];
    uint slot_x = uint(floor(mod(current_pos.x / maskSizeX, 2.0)));
    uint slot_y = uint(floor(mod(current_pos.y, maskSizeY)));
    uint element = (slot_y * 2u) + slot_x;
    uint mask = uint(floor(mod(current_pos.x, maskSizeX)));
    if (lcd_resolution == 0u)
    {
        if ((element == 3u) || (element == 6u))
        {
            return 0u;
        }
    }
    else
    {
        if (lcd_resolution == 1u)
        {
            if (crt_resolution == 0u)
            {
                if ((element == 7u) || (element == 14u))
                {
                    return 0u;
                }
            }
            else
            {
                if (crt_resolution == 1u)
                {
                    if ((element == 5u) || (element == 10u))
                    {
                        return 0u;
                    }
                }
                else
                {
                    if ((element == 3u) || (element == 6u))
                    {
                        return 0u;
                    }
                }
            }
        }
        else
        {
            if (lcd_resolution == 2u)
            {
                if (crt_resolution == 2u)
                {
                    if ((element == 3u) || (element == 6u))
                    {
                        return 0u;
                    }
                }
                else
                {
                    if ((element == 5u) || (element == 10u))
                    {
                        return 0u;
                    }
                }
            }
        }
    }
    uint pattern = _1441[(((lcd_resolution * 4u) * 3u) + (crt_resolution * 3u)) + lcd_subpixel];
    bool _1454 = lcd_resolution == 0u;
    bool _1462;
    if (_1454)
    {
        _1462 = (crt_resolution == 2u) || (crt_resolution == 3u);
    }
    else
    {
        _1462 = _1454;
    }
    if (_1462)
    {
        return 147u;
    }
    if (lcd_resolution == 1u)
    {
        if (crt_resolution == 2u)
        {
            return (pattern >> (mask * 4u)) & 15u;
        }
        else
        {
            if (crt_resolution == 3u)
            {
                return (pattern >> (mask * 6u)) & 63u;
            }
            else
            {
                return (pattern >> (mask * 4u)) & 15u;
            }
        }
    }
    else
    {
        if (lcd_resolution == 2u)
        {
            if (crt_resolution == 2u)
            {
                return (pattern >> (mask * 6u)) & 63u;
            }
            else
            {
                return (pattern >> (mask * 4u)) & 15u;
            }
        }
        else
        {
            if (lcd_resolution == 0u)
            {
                if (crt_resolution == 0u)
                {
                    return (pattern >> (mask * 4u)) & 15u;
                }
                else
                {
                    if (crt_resolution == 1u)
                    {
                        return (pattern >> (mask * 6u)) & 63u;
                    }
                }
            }
        }
    }
    return (pattern >> (mask * 4u)) & 15u;
}

highp vec4 BeamControlPoints(highp float beam_attack, bool falloff)
{
    highp float inner_attack = clamp(beam_attack, 0.0, 1.0);
    highp float outer_attack = clamp(beam_attack - 1.0, 0.0, 1.0);
    highp vec4 _186;
    if (falloff)
    {
        _186 = vec4(0.0, 0.0, 0.0, 1.0) + vec4(0.0, outer_attack, inner_attack, 0.0);
    }
    else
    {
        _186 = vec4(0.0, 1.0, 1.0, 1.0) - vec4(0.0, inner_attack, outer_attack, 0.0);
    }
    return _186;
}

highp float Bezier(highp float t0, highp vec4 control_points)
{
    highp vec4 t = vec4(1.0, t0, t0 * t0, (t0 * t0) * t0);
    return dot(t, control_points * mat4(vec4(1.0, 0.0, 0.0, 0.0), vec4(-3.0, 3.0, 0.0, 0.0), vec4(3.0, -6.0, 3.0, 0.0), vec4(-1.0, 3.0, -3.0, 1.0)));
}

highp float ScanlineChannel(uint ch, highp vec2 tex_coord, highp vec2 source_size, highp float scanline_size, highp float source_tex_coord_x, highp float narrowed_source_pixel_offset, highp float vertical_convergence, highp float beam_attack, highp float scanline_min, highp float scanline_max, highp float scanline_attack, highp float vertical_bias)
{
    highp float current_source_position_y = (tex_coord.y * source_size.y) - vertical_convergence;
    highp float center_line = (floor(current_source_position_y) + 0.5) + vertical_bias;
    highp float distance_to_line = current_source_position_y - center_line;
    if (abs(distance_to_line) > 1.5)
    {
        return 0.0;
    }
    highp float source_tex_coord_y = center_line / source_size.y;
    highp vec2 tc0 = vec2(source_tex_coord_x, source_tex_coord_y);
    highp vec2 tc1 = vec2(source_tex_coord_x + (1.0 / source_size.x), source_tex_coord_y);
    highp float sdr_channel_0 = texture(SourceSDR, tc0)[ch];
    highp float sdr_channel_1 = texture(SourceSDR, tc1)[ch];
    highp float horiz_interp = Bezier(narrowed_source_pixel_offset, BeamControlPoints(beam_attack, sdr_channel_0 > sdr_channel_1));
    highp float sdr_channel = mix(sdr_channel_0, sdr_channel_1, horiz_interp);
    highp float signal_strength = clamp(sdr_channel, 0.0, 1.0);
    highp float beam_width_adjustment = 0.5 / scanline_size;
    highp float raw_distance = abs(distance_to_line) - beam_width_adjustment;
    highp float distance_adjusted = max(0.0, raw_distance);
    highp float effective_distance = distance_adjusted * 2.0;
    highp float beam_width = mix(scanline_min, scanline_max, signal_strength);
    highp float channel_scanline_distance = clamp(effective_distance / beam_width, 0.0, 1.0);
    highp vec4 channel_control_points = vec4(1.0, 1.0, signal_strength * scanline_attack, 0.0);
    highp float luminance = Bezier(channel_scanline_distance, channel_control_points);
    return luminance * sdr_channel;
}

highp vec3 ScanlineColour(highp vec2 tex_coord, highp vec2 source_size, highp float scanline_size, highp vec3 source_tex_coord_x, highp vec3 narrowed_source_pixel_offset, highp vec3 vertical_convergence, highp vec3 beam_attack, highp vec3 scanline_min, highp vec3 scanline_max, highp vec3 scanline_attack, highp float vertical_bias)
{
    return vec3(ScanlineChannel(0u, tex_coord, source_size, scanline_size, source_tex_coord_x.x, narrowed_source_pixel_offset.x, vertical_convergence.x, beam_attack.x, scanline_min.x, scanline_max.x, scanline_attack.x, vertical_bias), ScanlineChannel(1u, tex_coord, source_size, scanline_size, source_tex_coord_x.y, narrowed_source_pixel_offset.y, vertical_convergence.y, beam_attack.y, scanline_min.y, scanline_max.y, scanline_attack.y, vertical_bias), ScanlineChannel(2u, tex_coord, source_size, scanline_size, source_tex_coord_x.z, narrowed_source_pixel_offset.z, vertical_convergence.z, beam_attack.z, scanline_min.z, scanline_max.z, scanline_attack.z, vertical_bias));
}

highp vec3 GenerateScanline(highp vec2 tex_coord, highp vec2 source_size, highp float scanline_size, highp vec3 horizontal_convergence, highp vec3 vertical_convergence, highp vec3 beam_sharpness, highp vec3 beam_attack, highp vec3 scanline_min, highp vec3 scanline_max, highp vec3 scanline_attack)
{
    highp vec3 current_source_position_x = vec3(tex_coord.x * source_size.x) - horizontal_convergence;
    highp vec3 current_source_center_x = floor(current_source_position_x) + vec3(0.5);
    highp vec3 source_tex_coord_x = current_source_center_x / vec3(source_size.x);
    highp vec3 source_pixel_offset = fract(current_source_position_x);
    highp vec3 narrowed_source_pixel_offset = clamp(((source_pixel_offset - vec3(0.5)) * beam_sharpness) + vec3(0.5), vec3(0.0), vec3(1.0));
    highp vec3 total_light = ScanlineColour(tex_coord, source_size, scanline_size, source_tex_coord_x, narrowed_source_pixel_offset, vertical_convergence, beam_attack, scanline_min, scanline_max, scanline_attack, 0.0);
    total_light += ScanlineColour(tex_coord, source_size, scanline_size, source_tex_coord_x, narrowed_source_pixel_offset, vertical_convergence, beam_attack, scanline_min, scanline_max, scanline_attack, 1.0);
    total_light += ScanlineColour(tex_coord, source_size, scanline_size, source_tex_coord_x, narrowed_source_pixel_offset, vertical_convergence, beam_attack, scanline_min, scanline_max, scanline_attack, -1.0);
    return total_light;
}

highp vec3 To2020(highp vec3 linear_709)
{
    uint space = uint(params.hcrt_colour_space);
    if (space == 4u)
    {
        return max(linear_709, vec3(0.0));
    }
    else
    {
        if (space == 3u)
        {
            return max(linear_709 * mat3(vec3(0.753832995891571044921875, 0.19859699904918670654296875, 0.0475700013339519500732421875), vec3(0.0457439981400966644287109375, 0.9417769908905029296875, 0.012478999793529510498046875), vec3(-0.001210000016726553440093994140625, 0.0176020003855228424072265625, 0.983609020709991455078125)), vec3(0.0));
        }
        else
        {
            if (space == 2u)
            {
                return max(linear_709 * mat3(vec3(0.87733399868011474609375, 0.077494002878665924072265625, 0.045171998441219329833984375), vec3(0.096623003482818603515625, 0.891526997089385986328125, 0.011850000359117984771728515625), vec3(0.0229209996759891510009765625, 0.0430370010435581207275390625, 0.9340419769287109375)), vec3(0.0));
            }
            else
            {
                return max(linear_709 * mat3(vec3(0.6274039745330810546875, 0.329281985759735107421875, 0.043313600122928619384765625), vec3(0.06909699738025665283203125, 0.919539988040924072265625, 0.0113612003624439239501953125), vec3(0.01639159955084323883056640625, 0.0880132019519805908203125, 0.895595014095306396484375)), vec3(0.0));
            }
        }
    }
}

highp vec3 InverseTonemap(highp vec3 sdr_linear, highp float max_nits, highp float paper_white_nits)
{
    highp float input_val = max(sdr_linear.x, max(sdr_linear.y, sdr_linear.z));
    if (input_val < 9.9999997473787516355514526367188e-05)
    {
        return sdr_linear;
    }
    highp float peak_ratio = max_nits / paper_white_nits;
    highp float numerator = input_val;
    highp float denominator = 1.0 - (input_val * (1.0 - (1.0 / peak_ratio)));
    highp float tonemapped_val = numerator / max(denominator, 9.9999997473787516355514526367188e-05);
    return sdr_linear * (tonemapped_val / input_val);
}

highp float LinearToST2084_1(highp float channel)
{
    highp float ST2084 = pow((0.8359375 + (18.8515625 * pow(channel, 0.1593017578125))) / (1.0 + (18.6875 * pow(channel, 0.1593017578125))), 78.84375);
    return ST2084;
}

highp vec3 LinearToST2084(highp vec3 colour)
{
    highp vec3 positive = max(colour, vec3(0.0));
    return vec3(LinearToST2084_1(positive.x), LinearToST2084_1(positive.y), LinearToST2084_1(positive.z));
}

highp float LinearTo709_1(highp float channel)
{
    highp float _450;
    if (channel >= (global.hcrt_r709_gamma_cutoff * 0.001000000047497451305389404296875))
    {
        _450 = (1.09899997711181640625 * pow(channel, 1.0 / global.hcrt_r709_gamma_out)) - 0.098999999463558197021484375;
    }
    else
    {
        _450 = channel * 4.5;
    }
    return _450;
}

highp vec3 LinearTo709(highp vec3 colour)
{
    return vec3(LinearTo709_1(colour.x), LinearTo709_1(colour.y), LinearTo709_1(colour.z));
}

highp float LinearTosRGB_1(highp float channel)
{
    highp float _418;
    if (channel > (global.hcrt_srgb_gamma_cutoff * 0.001000000047497451305389404296875))
    {
        _418 = (1.05499994754791259765625 * pow(channel, 1.0 / global.hcrt_srgb_gamma_out)) - 0.054999999701976776123046875;
    }
    else
    {
        _418 = channel * 12.9200000762939453125;
    }
    return _418;
}

highp vec3 LinearTosRGB(highp vec3 colour)
{
    return vec3(LinearTosRGB_1(colour.x), LinearTosRGB_1(colour.y), LinearTosRGB_1(colour.z));
}

highp vec3 LinearToAdobe(highp vec3 colour)
{
    return pow(colour, vec3(1.0 / global.hcrt_adobe_gamma_out));
}

highp vec3 LinearToDCIP3(highp vec3 colour)
{
    return pow(colour, vec3(1.0 / global.hcrt_p3_gamma_out));
}

void main()
{
    uint screen_type = uint(params.hcrt_crt_screen_type);
    uint crt_resolution = uint(params.hcrt_crt_resolution);
    uint lcd_resolution = uint(params.hcrt_lcd_resolution);
    uint lcd_subpixel_layout = uint(params.hcrt_lcd_subpixel);
    highp vec2 source_size = global.SourceSize.xy;
    highp vec2 output_size = global.OutputSize.xy;
    highp vec2 tex_coord = vTexCoord - vec2(0.5);
    tex_coord *= vec2(global.hcrt_h_size, global.hcrt_v_size);
    tex_coord += vec2(0.5);
    tex_coord += (vec2(global.hcrt_h_cent, global.hcrt_v_cent) / output_size);
    highp vec2 current_position = vTexCoord * output_size;
    uint colour_mask = 0u;
    if (screen_type == 0u)
    {
        uint param = lcd_resolution;
        uint param_1 = crt_resolution;
        uint param_2 = lcd_subpixel_layout;
        highp vec2 param_3 = current_position;
        colour_mask = GetApertureGrilleMask(param, param_1, param_2, param_3);
    }
    else
    {
        if (screen_type == 1u)
        {
            uint param_4 = lcd_resolution;
            uint param_5 = crt_resolution;
            uint param_6 = lcd_subpixel_layout;
            highp vec2 param_7 = current_position;
            colour_mask = GetShadowMask(param_4, param_5, param_6, param_7);
        }
        else
        {
            if (screen_type == 2u)
            {
                uint param_8 = lcd_resolution;
                uint param_9 = crt_resolution;
                uint param_10 = lcd_subpixel_layout;
                highp vec2 param_11 = current_position;
                colour_mask = GetSlotMask(param_8, param_9, param_10, param_11);
            }
        }
    }
    highp float scanline_size = output_size.y / source_size.y;
    highp vec3 horizontal_convergence = vec3(params.hcrt_red_horizontal_convergence, params.hcrt_green_horizontal_convergence, params.hcrt_blue_horizontal_convergence);
    highp vec3 vertical_convergence = vec3(params.hcrt_red_vertical_convergence, params.hcrt_green_vertical_convergence, params.hcrt_blue_vertical_convergence);
    highp vec3 beam_sharpness = vec3(params.hcrt_red_beam_sharpness, params.hcrt_green_beam_sharpness, params.hcrt_blue_beam_sharpness);
    highp vec3 beam_attack = vec3(params.hcrt_red_beam_attack, params.hcrt_green_beam_attack, params.hcrt_blue_beam_attack);
    highp vec3 scanline_min = vec3(params.hcrt_red_scanline_min, params.hcrt_green_scanline_min, params.hcrt_blue_scanline_min);
    highp vec3 scanline_max = vec3(params.hcrt_red_scanline_max, params.hcrt_green_scanline_max, params.hcrt_blue_scanline_max);
    highp vec3 scanline_attack = vec3(params.hcrt_red_scanline_attack, params.hcrt_green_scanline_attack, params.hcrt_blue_scanline_attack);
    highp vec3 scanline_colour = GenerateScanline(tex_coord, source_size, scanline_size, horizontal_convergence, vertical_convergence, beam_sharpness, beam_attack, scanline_min, scanline_max, scanline_attack);
    highp vec3 linear_colour = max(scanline_colour, vec3(0.0));
    highp vec3 mask = vec3(0.0);
    uint channel_count = colour_mask & 3u;
    if (channel_count > 0u)
    {
        uint idx = (colour_mask >> uint(2)) & 3u;
        mask += vec3(float(idx == 0u), float(idx == 1u), float(idx == 2u));
    }
    if (channel_count > 1u)
    {
        uint idx_1 = (colour_mask >> uint(4)) & 3u;
        mask += vec3(float(idx_1 == 0u), float(idx_1 == 1u), float(idx_1 == 2u));
    }
    if (channel_count > 2u)
    {
        uint idx_2 = (colour_mask >> uint(6)) & 3u;
        mask += vec3(float(idx_2 == 0u), float(idx_2 == 1u), float(idx_2 == 2u));
    }
    if (global.HDRMode > 0u)
    {
        linear_colour = To2020(linear_colour);
        if (global.HDRMode == 1u)
        {
            linear_colour = InverseTonemap(linear_colour, params.hcrt_max_nits, params.hcrt_paper_white_nits);
            linear_colour *= mask;
            highp vec3 pq_input = linear_colour * (params.hcrt_paper_white_nits / 10000.0);
            FragColor = vec4(LinearToST2084(pq_input), 1.0);
        }
        else
        {
            linear_colour *= mat3(vec3(1.66049098968505859375, -0.5876410007476806640625, -0.072849996387958526611328125), vec3(-0.12454999983310699462890625, 1.1328999996185302734375, -0.00834899954497814178466796875), vec3(-0.01815100014209747314453125, -0.100579001009464263916015625, 1.11872994899749755859375));
            linear_colour *= mask;
            FragColor = vec4(linear_colour * (params.hcrt_max_nits / 80.0), 1.0);
        }
    }
    else
    {
        linear_colour *= mask;
        uint output_space = uint(params.hcrt_colour_space);
        if (output_space == 0u)
        {
            FragColor = vec4(LinearTo709(linear_colour), 1.0);
        }
        else
        {
            if (output_space == 1u)
            {
                FragColor = vec4(LinearTosRGB(linear_colour), 1.0);
            }
            else
            {
                if (output_space == 2u)
                {
                    FragColor = vec4(LinearToAdobe(linear_colour), 1.0);
                }
                else
                {
                    if (output_space == 3u)
                    {
                        FragColor = vec4(LinearToDCIP3(linear_colour), 1.0);
                    }
                    else
                    {
                        FragColor = vec4(LinearTo709(linear_colour), 1.0);
                    }
                }
            }
        }
    }
}

