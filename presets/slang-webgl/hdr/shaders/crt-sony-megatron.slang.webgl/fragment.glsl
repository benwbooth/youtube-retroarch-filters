#version 300 es
precision highp float;
precision highp int;

const float _504[12] = float[](4.0, 2.0, 1.0, 1.0, 7.0, 4.0, 3.0, 2.0, 13.0, 7.0, 5.0, 4.0);
const uint _535[3] = uint[](2385u, 1425u, 345u);
const uint _550[3] = uint[](354u, 594u, 2181u);
const uint _578[3] = uint[](10048785u, 5609745u, 1136025u);
const uint _598[3] = uint[](345u, 405u, 2385u);
const uint _631[39] = uint[](1u, 1u, 1u, 1u, 5u, 5u, 5u, 5u, 9u, 9u, 9u, 9u, 0u, 1u, 1u, 1u, 1u, 9u, 9u, 9u, 9u, 5u, 5u, 5u, 5u, 0u, 9u, 9u, 9u, 9u, 5u, 5u, 5u, 5u, 1u, 1u, 1u, 1u, 0u);
const uint _654[3] = uint[](2516097u, 1468545u, 338313u);
const float _683[12] = float[](4.0, 2.0, 1.0, 1.0, 8.0, 4.0, 2.0, 2.0, 8.0, 8.0, 4.0, 4.0);
const float _699[12] = float[](6.0, 2.0, 1.0, 1.0, 12.0, 6.0, 2.0, 2.0, 12.0, 12.0, 6.0, 6.0);
const uint _732[6] = uint[](5869845u, 1136025u, 9785625u, 1153365u, 5314965u, 10048785u);
const uint _761[6] = uint[](354u, 2181u, 594u, 1161u, 2181u, 354u);
const uint _802[36] = uint[](5u, 5u, 1u, 1u, 1u, 1u, 9u, 9u, 9u, 9u, 5u, 5u, 9u, 9u, 1u, 1u, 1u, 1u, 5u, 5u, 5u, 5u, 9u, 9u, 5u, 5u, 9u, 9u, 9u, 9u, 1u, 1u, 1u, 1u, 5u, 5u);
const uint _812[36] = uint[](9u, 9u, 9u, 9u, 5u, 5u, 5u, 5u, 1u, 1u, 1u, 1u, 5u, 5u, 5u, 5u, 9u, 9u, 9u, 9u, 1u, 1u, 1u, 1u, 1u, 1u, 1u, 1u, 5u, 5u, 5u, 5u, 9u, 9u, 9u, 9u);
const float _1010[12] = float[](4.0, 2.0, 1.0, 1.0, 7.0, 4.0, 3.0, 2.0, 7.0, 7.0, 5.0, 4.0);
const float _1025[12] = float[](4.0, 4.0, 1.0, 1.0, 8.0, 6.0, 4.0, 4.0, 6.0, 6.0, 4.0, 4.0);
const vec3 _1409[3] = vec3[](vec3(1.0, 0.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 0.0, 1.0));
const mat3 _1539[2] = mat3[](mat3(vec3(0.6274039745330810546875, 0.329281985759735107421875, 0.043313600122928619384765625), vec3(0.06909699738025665283203125, 0.919539988040924072265625, 0.0113612003624439239501953125), vec3(0.01639159955084323883056640625, 0.0880132019519805908203125, 0.895595014095306396484375)), mat3(vec3(0.6274039745330810546875, 0.329281985759735107421875, 0.043313600122928619384765625), vec3(0.0457456000149250030517578125, 0.9417769908905029296875, 0.012477199546992778778076171875), vec3(-0.001210549962706863880157470703125, 0.01760409958660602569580078125, 0.983606994152069091796875)));

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float hcrt_r709_gamma_out;
    highp float hcrt_srgb_gamma_out;
    highp float hcrt_p3_gamma_out;
    highp float hcrt_r709_gamma_cutoff;
    highp float hcrt_srgb_gamma_cutoff;
    highp float hcrt_h_size;
    highp float hcrt_v_size;
    highp float hcrt_h_cent;
    highp float hcrt_v_cent;
    highp float hcrt_pin_phase;
    highp float hcrt_pin_amp;
};

uniform UBO global;

struct Push
{
    highp float hcrt_hdr;
    highp float hcrt_colour_space;
    highp float hcrt_max_nits;
    highp float hcrt_paper_white_nits;
    highp float hcrt_expand_gamut;
    highp float hcrt_colour_accurate;
    highp float hcrt_lcd_resolution;
    highp float hcrt_lcd_subpixel;
    highp float hcrt_red_vertical_convergence;
    highp float hcrt_green_vertical_convergence;
    highp float hcrt_blue_vertical_convergence;
    highp float hcrt_red_horizontal_convergence;
    highp float hcrt_green_horizontal_convergence;
    highp float hcrt_blue_horizontal_convergence;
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
uniform highp sampler2D SourceHDR;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 BeamControlPoints(highp float beam_attack, bool falloff)
{
    highp float inner_attack = clamp(beam_attack, 0.0, 1.0);
    highp float outer_attack = clamp(beam_attack - 1.0, 0.0, 1.0);
    highp vec4 _109;
    if (falloff)
    {
        _109 = vec4(0.0, 0.0, 0.0, 1.0) + vec4(0.0, outer_attack, inner_attack, 0.0);
    }
    else
    {
        _109 = vec4(0.0, 1.0, 1.0, 1.0) - vec4(0.0, inner_attack, outer_attack, 0.0);
    }
    return _109;
}

highp float Bezier(highp float t0, highp vec4 control_points)
{
    highp vec4 t = vec4(1.0, t0, t0 * t0, (t0 * t0) * t0);
    return dot(t, control_points * mat4(vec4(1.0, 0.0, 0.0, 0.0), vec4(-3.0, 3.0, 0.0, 0.0), vec4(3.0, -6.0, 3.0, 0.0), vec4(-1.0, 3.0, -3.0, 1.0)));
}

highp float ScanlineColour(uint channel, highp vec2 tex_coord, highp vec2 source_size, highp float scanline_size, highp float source_tex_coord_x, highp float narrowed_source_pixel_offset, highp float vertical_convergence, highp float beam_attack, highp float scanline_min, highp float scanline_max, highp float scanline_attack, inout highp float next_prev)
{
    highp float current_source_position_y = ((tex_coord.y * source_size.y) - vertical_convergence) + next_prev;
    highp float current_source_center_y = floor(current_source_position_y) + 0.5;
    highp float source_tex_coord_y = current_source_center_y / source_size.y;
    highp float scanline_delta = fract(current_source_position_y) - 0.5;
    highp float beam_distance = abs(scanline_delta - next_prev) - (0.5 / scanline_size);
    beam_distance = (beam_distance < 0.0) ? 0.0 : beam_distance;
    highp float scanline_distance = beam_distance * 2.0;
    next_prev = (scanline_delta > 0.0) ? 1.0 : (-1.0);
    highp vec2 tex_coord_0 = vec2(source_tex_coord_x, source_tex_coord_y);
    highp vec2 tex_coord_1 = vec2(source_tex_coord_x + (1.0 / source_size.x), source_tex_coord_y);
    highp float sdr_channel_0 = texture(SourceSDR, tex_coord_0)[channel];
    highp float sdr_channel_1 = texture(SourceSDR, tex_coord_1)[channel];
    highp float hdr_channel_0 = texture(SourceHDR, tex_coord_0)[channel];
    highp float hdr_channel_1 = texture(SourceHDR, tex_coord_1)[channel];
    highp float horiz_interp = Bezier(narrowed_source_pixel_offset, BeamControlPoints(beam_attack, sdr_channel_0 > sdr_channel_1));
    highp float hdr_channel = mix(hdr_channel_0, hdr_channel_1, horiz_interp);
    highp float sdr_channel = mix(sdr_channel_0, sdr_channel_1, horiz_interp);
    highp float channel_scanline_distance = clamp(scanline_distance / ((sdr_channel * (scanline_max - scanline_min)) + scanline_min), 0.0, 1.0);
    highp vec4 channel_control_points = vec4(1.0, 1.0, sdr_channel * scanline_attack, 0.0);
    highp float luminance = Bezier(channel_scanline_distance, channel_control_points);
    return luminance * hdr_channel;
}

highp float GenerateScanline(uint channel, highp vec2 tex_coord, highp vec2 source_size, highp float scanline_size, highp float horizontal_convergence, highp float vertical_convergence, highp float beam_sharpness, highp float beam_attack, highp float scanline_min, highp float scanline_max, highp float scanline_attack)
{
    highp float current_source_position_x = (tex_coord.x * source_size.x) - horizontal_convergence;
    highp float current_source_center_x = floor(current_source_position_x) + 0.5;
    highp float source_tex_coord_x = current_source_center_x / source_size.x;
    highp float source_pixel_offset = fract(current_source_position_x);
    highp float narrowed_source_pixel_offset = clamp(((source_pixel_offset - 0.5) * beam_sharpness) + 0.5, 0.0, 1.0);
    highp float next_prev = 0.0;
    highp float param = next_prev;
    highp float _266 = ScanlineColour(channel, tex_coord, source_size, scanline_size, source_tex_coord_x, narrowed_source_pixel_offset, vertical_convergence, beam_attack, scanline_min, scanline_max, scanline_attack, param);
    next_prev = param;
    highp float scanline_colour0 = _266;
    highp float scanline_colour1 = 0.0;
    if (scanline_max > 1.0)
    {
        highp float param_1 = next_prev;
        highp float _276 = ScanlineColour(channel, tex_coord, source_size, scanline_size, source_tex_coord_x, narrowed_source_pixel_offset, vertical_convergence, beam_attack, scanline_min, scanline_max, scanline_attack, param_1);
        next_prev = param_1;
        scanline_colour1 = _276;
    }
    return scanline_colour0 + scanline_colour1;
}

highp float LinearTo709_1(highp float channel)
{
    highp float _355;
    if (channel >= (global.hcrt_r709_gamma_cutoff * 0.001000000047497451305389404296875))
    {
        _355 = (1.09899997711181640625 * pow(channel, 1.0 / global.hcrt_r709_gamma_out)) - 0.098999999463558197021484375;
    }
    else
    {
        _355 = channel * 4.5;
    }
    return _355;
}

highp vec3 LinearTo709(highp vec3 colour)
{
    return vec3(LinearTo709_1(colour.x), LinearTo709_1(colour.y), LinearTo709_1(colour.z));
}

highp float LinearTosRGB_1(highp float channel)
{
    highp float _323;
    if (channel > (global.hcrt_srgb_gamma_cutoff * 0.001000000047497451305389404296875))
    {
        _323 = (1.05499994754791259765625 * pow(channel, 1.0 / global.hcrt_srgb_gamma_out)) - 0.054999999701976776123046875;
    }
    else
    {
        _323 = channel * 12.9200000762939453125;
    }
    return _323;
}

highp vec3 LinearTosRGB(highp vec3 colour)
{
    return vec3(LinearTosRGB_1(colour.x), LinearTosRGB_1(colour.y), LinearTosRGB_1(colour.z));
}

highp vec3 LinearToDCIP3(highp vec3 colour)
{
    return pow(colour, vec3(1.0 / global.hcrt_p3_gamma_out));
}

highp float LinearToST2084_1(highp float channel)
{
    highp float ST2084 = pow((0.8359375 + (18.8515625 * pow(abs(channel), 0.1593017578125))) / (1.0 + (18.6875 * pow(abs(channel), 0.1593017578125))), 78.84375);
    return ST2084;
}

highp vec3 LinearToST2084(highp vec3 colour)
{
    return vec3(LinearToST2084_1(colour.x), LinearToST2084_1(colour.y), LinearToST2084_1(colour.z));
}

void GammaCorrect(highp vec3 scanline_colour, out highp vec3 gamma_corrected)
{
    if (params.hcrt_hdr < 1.0)
    {
        if (params.hcrt_colour_space == 0.0)
        {
            gamma_corrected = LinearTo709(scanline_colour);
        }
        else
        {
            if (params.hcrt_colour_space == 1.0)
            {
                gamma_corrected = LinearTosRGB(scanline_colour);
            }
            else
            {
                gamma_corrected = LinearToDCIP3(scanline_colour);
            }
        }
    }
    else
    {
        gamma_corrected = LinearToST2084(scanline_colour);
    }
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
    tex_coord *= vec2(1.0 + (global.hcrt_pin_phase * tex_coord.y), 1.0);
    tex_coord *= vec2(global.hcrt_h_size, global.hcrt_v_size);
    tex_coord += vec2(0.5);
    tex_coord += (vec2(global.hcrt_h_cent, global.hcrt_v_cent) / output_size);
    highp vec2 current_position = vTexCoord * output_size;
    uint colour_mask = 0u;
    switch (screen_type)
    {
        case 0u:
        {
            uint mask = uint(floor(mod(current_position.x, _504[(lcd_resolution * 4u) + crt_resolution])));
            switch (lcd_resolution)
            {
                case 0u:
                {
                    switch (crt_resolution)
                    {
                        case 0u:
                        {
                            colour_mask = (_535[lcd_subpixel_layout] >> (mask * 4u)) & 15u;
                            break;
                        }
                        case 1u:
                        {
                            colour_mask = (_550[lcd_subpixel_layout] >> (mask * 6u)) & 63u;
                            break;
                        }
                        case 2u:
                        {
                            colour_mask = 147u;
                            break;
                        }
                        case 3u:
                        {
                            colour_mask = 147u;
                            break;
                        }
                        default:
                        {
                            break;
                        }
                    }
                    break;
                }
                case 1u:
                {
                    switch (crt_resolution)
                    {
                        case 0u:
                        {
                            colour_mask = (_578[lcd_subpixel_layout] >> (mask * 4u)) & 15u;
                            break;
                        }
                        case 1u:
                        {
                            colour_mask = (_535[lcd_subpixel_layout] >> (mask * 4u)) & 15u;
                            break;
                        }
                        case 2u:
                        {
                            colour_mask = (_598[lcd_subpixel_layout] >> (mask * 4u)) & 15u;
                            break;
                        }
                        case 3u:
                        {
                            colour_mask = (_550[lcd_subpixel_layout] >> (mask * 6u)) & 63u;
                            break;
                        }
                        default:
                        {
                            break;
                        }
                    }
                    break;
                }
                case 2u:
                {
                    switch (crt_resolution)
                    {
                        case 0u:
                        {
                            colour_mask = _631[(lcd_subpixel_layout * 13u) + mask];
                            break;
                        }
                        case 1u:
                        {
                            colour_mask = (_578[lcd_subpixel_layout] >> (mask * 4u)) & 15u;
                            break;
                        }
                        case 2u:
                        {
                            colour_mask = (_654[lcd_subpixel_layout] >> (mask * 6u)) & 63u;
                            break;
                        }
                        case 3u:
                        {
                            colour_mask = (_535[lcd_subpixel_layout] >> (mask * 4u)) & 15u;
                            break;
                        }
                        default:
                        {
                            break;
                        }
                    }
                    break;
                }
                default:
                {
                    break;
                }
            }
            break;
        }
        case 1u:
        {
            uint shadow_y = uint(floor(mod(current_position.y, _683[(lcd_resolution * 4u) + crt_resolution])));
            uint mask_1 = uint(floor(mod(current_position.x, _699[(lcd_resolution * 4u) + crt_resolution])));
            switch (lcd_resolution)
            {
                case 0u:
                {
                    switch (crt_resolution)
                    {
                        case 0u:
                        {
                            if (shadow_y < 2u)
                            {
                                colour_mask = (_732[(lcd_subpixel_layout * 2u) + 0u] >> (mask_1 * 4u)) & 15u;
                            }
                            else
                            {
                                colour_mask = (_732[(lcd_subpixel_layout * 2u) + 1u] >> (mask_1 * 4u)) & 15u;
                            }
                            break;
                        }
                        case 1u:
                        {
                            if (shadow_y < 1u)
                            {
                                colour_mask = (_761[(lcd_subpixel_layout * 2u) + 0u] >> (mask_1 * 6u)) & 63u;
                            }
                            else
                            {
                                colour_mask = (_761[(lcd_subpixel_layout * 2u) + 1u] >> (mask_1 * 6u)) & 63u;
                            }
                            break;
                        }
                        case 2u:
                        {
                            colour_mask = 147u;
                            break;
                        }
                        case 3u:
                        {
                            colour_mask = 147u;
                            break;
                        }
                        default:
                        {
                            break;
                        }
                    }
                    break;
                }
                case 1u:
                {
                    switch (crt_resolution)
                    {
                        case 0u:
                        {
                            if (shadow_y < 4u)
                            {
                                colour_mask = _802[(lcd_subpixel_layout * 12u) + mask_1];
                            }
                            else
                            {
                                colour_mask = _812[(lcd_subpixel_layout * 12u) + mask_1];
                            }
                            break;
                        }
                        case 1u:
                        {
                            if (shadow_y < 2u)
                            {
                                colour_mask = (_732[(lcd_subpixel_layout * 2u) + 0u] >> (mask_1 * 4u)) & 15u;
                            }
                            else
                            {
                                colour_mask = (_732[(lcd_subpixel_layout * 2u) + 1u] >> (mask_1 * 4u)) & 15u;
                            }
                            break;
                        }
                        case 2u:
                        {
                            if (shadow_y < 1u)
                            {
                                colour_mask = (_761[(lcd_subpixel_layout * 2u) + 0u] >> (mask_1 * 6u)) & 63u;
                            }
                            else
                            {
                                colour_mask = (_761[(lcd_subpixel_layout * 2u) + 1u] >> (mask_1 * 6u)) & 63u;
                            }
                            break;
                        }
                        case 3u:
                        {
                            if (shadow_y < 1u)
                            {
                                colour_mask = (_761[(lcd_subpixel_layout * 2u) + 0u] >> (mask_1 * 6u)) & 63u;
                            }
                            else
                            {
                                colour_mask = (_761[(lcd_subpixel_layout * 2u) + 1u] >> (mask_1 * 6u)) & 63u;
                            }
                            break;
                        }
                        default:
                        {
                            break;
                        }
                    }
                    break;
                }
                case 2u:
                {
                    switch (crt_resolution)
                    {
                        case 0u:
                        {
                            if (shadow_y < 4u)
                            {
                                colour_mask = _802[(lcd_subpixel_layout * 12u) + mask_1];
                            }
                            else
                            {
                                colour_mask = _812[(lcd_subpixel_layout * 12u) + mask_1];
                            }
                            break;
                        }
                        case 1u:
                        {
                            if (shadow_y < 4u)
                            {
                                colour_mask = _802[(lcd_subpixel_layout * 12u) + mask_1];
                            }
                            else
                            {
                                colour_mask = _812[(lcd_subpixel_layout * 12u) + mask_1];
                            }
                            break;
                        }
                        case 2u:
                        {
                            if (shadow_y < 2u)
                            {
                                colour_mask = (_732[(lcd_subpixel_layout * 2u) + 0u] >> (mask_1 * 4u)) & 15u;
                            }
                            else
                            {
                                colour_mask = (_732[(lcd_subpixel_layout * 2u) + 1u] >> (mask_1 * 4u)) & 15u;
                            }
                            break;
                        }
                        case 3u:
                        {
                            if (shadow_y < 2u)
                            {
                                colour_mask = (_732[(lcd_subpixel_layout * 2u) + 0u] >> (mask_1 * 4u)) & 15u;
                            }
                            else
                            {
                                colour_mask = (_732[(lcd_subpixel_layout * 2u) + 1u] >> (mask_1 * 4u)) & 15u;
                            }
                            break;
                        }
                        default:
                        {
                            break;
                        }
                    }
                    break;
                }
                default:
                {
                    break;
                }
            }
            break;
        }
        case 2u:
        {
            uint slot_x = uint(floor(mod(current_position.x / _1010[(lcd_resolution * 4u) + crt_resolution], 2.0)));
            uint slot_y = uint(floor(mod(current_position.y, _1025[(lcd_resolution * 4u) + crt_resolution])));
            uint element = (slot_y * 2u) + slot_x;
            uint mask_2 = uint(floor(mod(current_position.x, _1010[(lcd_resolution * 4u) + crt_resolution])));
            switch (lcd_resolution)
            {
                case 0u:
                {
                    switch (crt_resolution)
                    {
                        case 0u:
                        {
                            if ((element == 3u) || (element == 6u))
                            {
                                colour_mask = 0u;
                            }
                            else
                            {
                                colour_mask = (_535[lcd_subpixel_layout] >> (mask_2 * 4u)) & 15u;
                            }
                            break;
                        }
                        case 1u:
                        {
                            if ((element == 3u) || (element == 6u))
                            {
                                colour_mask = 0u;
                            }
                            else
                            {
                                colour_mask = (_550[lcd_subpixel_layout] >> (mask_2 * 6u)) & 63u;
                            }
                            break;
                        }
                        case 2u:
                        {
                            if ((element == 3u) || (element == 6u))
                            {
                                colour_mask = 0u;
                            }
                            else
                            {
                                colour_mask = 147u;
                            }
                            break;
                        }
                        case 3u:
                        {
                            if ((element == 3u) || (element == 6u))
                            {
                                colour_mask = 0u;
                            }
                            else
                            {
                                colour_mask = 147u;
                            }
                            break;
                        }
                        default:
                        {
                            break;
                        }
                    }
                    break;
                }
                case 1u:
                {
                    switch (crt_resolution)
                    {
                        case 0u:
                        {
                            if ((element == 7u) || (element == 14u))
                            {
                                colour_mask = 0u;
                            }
                            else
                            {
                                colour_mask = (_578[lcd_subpixel_layout] >> (mask_2 * 4u)) & 15u;
                            }
                            break;
                        }
                        case 1u:
                        {
                            if ((element == 5u) || (element == 10u))
                            {
                                colour_mask = 0u;
                            }
                            else
                            {
                                colour_mask = (_535[lcd_subpixel_layout] >> (mask_2 * 4u)) & 15u;
                            }
                            break;
                        }
                        case 2u:
                        {
                            if ((element == 3u) || (element == 6u))
                            {
                                colour_mask = 0u;
                            }
                            else
                            {
                                colour_mask = (_598[lcd_subpixel_layout] >> (mask_2 * 4u)) & 15u;
                            }
                            break;
                        }
                        case 3u:
                        {
                            if ((element == 3u) || (element == 6u))
                            {
                                colour_mask = 0u;
                            }
                            else
                            {
                                colour_mask = (_550[lcd_subpixel_layout] >> (mask_2 * 6u)) & 63u;
                            }
                            break;
                        }
                        default:
                        {
                            break;
                        }
                    }
                    break;
                }
                case 2u:
                {
                    switch (crt_resolution)
                    {
                        case 0u:
                        {
                            if ((element == 5u) || (element == 10u))
                            {
                                colour_mask = 0u;
                            }
                            else
                            {
                                colour_mask = (_578[lcd_subpixel_layout] >> (mask_2 * 4u)) & 15u;
                            }
                            break;
                        }
                        case 1u:
                        {
                            if ((element == 5u) || (element == 10u))
                            {
                                colour_mask = 0u;
                            }
                            else
                            {
                                colour_mask = (_578[lcd_subpixel_layout] >> (mask_2 * 4u)) & 15u;
                            }
                            break;
                        }
                        case 2u:
                        {
                            if ((element == 3u) || (element == 6u))
                            {
                                colour_mask = 0u;
                            }
                            else
                            {
                                colour_mask = (_654[lcd_subpixel_layout] >> (mask_2 * 6u)) & 63u;
                            }
                            break;
                        }
                        case 3u:
                        {
                            if ((element == 5u) || (element == 10u))
                            {
                                colour_mask = 0u;
                            }
                            else
                            {
                                colour_mask = (_535[lcd_subpixel_layout] >> (mask_2 * 4u)) & 15u;
                            }
                            break;
                        }
                        default:
                        {
                            break;
                        }
                    }
                    break;
                }
                default:
                {
                    break;
                }
            }
            break;
        }
        default:
        {
            break;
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
    uint channel_count = colour_mask & 3u;
    highp vec3 scanline_colour = vec3(0.0);
    if (channel_count > 0u)
    {
        uint channel_0 = (colour_mask >> uint(2)) & 3u;
        highp float scanline_channel_0 = GenerateScanline(channel_0, tex_coord, source_size, scanline_size, horizontal_convergence[channel_0], vertical_convergence[channel_0], beam_sharpness[channel_0], beam_attack[channel_0], scanline_min[channel_0], scanline_max[channel_0], scanline_attack[channel_0]);
        scanline_colour = _1409[channel_0] * scanline_channel_0;
    }
    if (channel_count > 1u)
    {
        uint channel_1 = (colour_mask >> uint(4)) & 3u;
        highp float scanline_channel_1 = GenerateScanline(channel_1, tex_coord, source_size, scanline_size, horizontal_convergence[channel_1], vertical_convergence[channel_1], beam_sharpness[channel_1], beam_attack[channel_1], scanline_min[channel_1], scanline_max[channel_1], scanline_attack[channel_1]);
        scanline_colour += (_1409[channel_1] * scanline_channel_1);
    }
    if (channel_count > 2u)
    {
        uint channel_2 = (colour_mask >> uint(6)) & 3u;
        highp float scanline_channel_2 = GenerateScanline(channel_2, tex_coord, source_size, scanline_size, horizontal_convergence[channel_2], vertical_convergence[channel_2], beam_sharpness[channel_2], beam_attack[channel_2], scanline_min[channel_2], scanline_max[channel_2], scanline_attack[channel_2]);
        scanline_colour += (_1409[channel_2] * scanline_channel_2);
    }
    highp vec3 transformed_colour;
    if (params.hcrt_colour_accurate >= 1.0)
    {
        if (params.hcrt_hdr >= 1.0)
        {
            highp vec3 rec2020 = scanline_colour * _1539[uint(params.hcrt_expand_gamut)];
            transformed_colour = rec2020 * (params.hcrt_paper_white_nits / 10000.0);
        }
        else
        {
            if (params.hcrt_colour_space == 2.0)
            {
                transformed_colour = (scanline_colour * mat3(vec3(0.412391006946563720703125, 0.3575839996337890625, 0.18048100173473358154296875), vec3(0.2126390039920806884765625, 0.715169012546539306640625, 0.07219199836254119873046875), vec3(0.019331000745296478271484375, 0.11919499933719635009765625, 0.950532019138336181640625))) * mat3(vec3(2.49349689483642578125, -0.931383609771728515625, -0.40271079540252685546875), vec3(-0.8294889926910400390625, 1.7626640796661376953125, 0.02362468652427196502685546875), vec3(0.03584583103656768798828125, -0.076172389090061187744140625, 0.95688450336456298828125));
            }
            else
            {
                transformed_colour = scanline_colour;
            }
        }
    }
    else
    {
        transformed_colour = scanline_colour;
    }
    highp vec3 gamma_corrected;
    highp vec3 param = gamma_corrected;
    GammaCorrect(transformed_colour, param);
    gamma_corrected = param;
    FragColor = vec4(gamma_corrected, 1.0);
}

