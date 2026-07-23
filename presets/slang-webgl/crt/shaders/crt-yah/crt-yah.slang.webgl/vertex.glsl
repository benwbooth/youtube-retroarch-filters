#version 300 es

const float _272[17] = float[](0.111111111938953399658203125, 0.125, 0.14285714924335479736328125, 0.16666667163372039794921875, 0.20000000298023223876953125, 0.25, 0.3333333432674407958984375, 0.5, 1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0, 9.0);

struct UBO
{
    mat4 MVP;
    vec4 OriginalSize;
    vec4 SourceSize;
    vec4 OutputSize;
    vec4 FinalViewportSize;
    uint FrameCount;
    uint FrameTimeDelta;
    float GLOBAL_MASTER;
    float SCREEN_RESOLUTION_SCALE;
    float SCREEN_ORIENTATION;
    float SCREEN_SCALE;
    float SCREEN_FREQUENCY;
    float SCREEN_INTERLACED;
    float SHARP_AMOUNT;
    float HALATION_INTENSITY;
    float HALATION_DIFFUSION;
    float HALATION_INFLUENCE;
};

uniform UBO global;

struct Push
{
    float COLOR_BRIGHTNESS;
    float COLOR_BRIGHTNESS_FLICKER;
    float COLOR_COMPENSATION;
    float COLOR_SATURATION;
    float COLOR_OVERFLOW;
    float COLOR_CONTRAST;
    float COLOR_PROFILE;
    float COLOR_TEMPERATUE;
    float COLOR_BLACK_LIGHT;
    float SCANLINES_STRENGTH;
    float SCANLINES_OFFSET;
    float BEAM_WIDTH_MIN;
    float BEAM_WIDTH_MAX;
    float BEAM_SHAPE;
    float BEAM_FILTER;
    float ANTI_RINGING;
    float SCANLINES_COLOR_BURN;
    float MASK_INTENSITY;
    float MASK_BLEND;
    float MASK_SCALE;
    float MASK_TYPE;
    float MASK_SUBPIXEL;
    float MASK_SUBPIXEL_ORDER;
    float MASK_SUBPIXEL_SHAPE;
    float MASK_COLOR_BLEED;
    float CRT_CURVATURE_AMOUNT;
    float CRT_VIGNETTE_AMOUNT;
    float CRT_NOISE_AMOUNT;
    float CRT_CORNER_RAIDUS;
    float CRT_CORNER_SMOOTHNESS;
};

uniform Push param;

flat out int ScreenOrientation;
out vec3 ScreenMultipleProfile;
out vec4 MaskProfile;
layout(location = 0) in vec4 Position;
out vec2 TexCoord;
layout(location = 1) in vec2 Coord;
out vec2 ScanTexCoord;
out vec4 BeamProfile;
out mat4 BeamFilter;
out float BrightnessCompensation;
out float AntiRining;
out vec2 FloorProfile;
flat out uvec2 FrameCounts;
out vec2 TexSize;

bool is_portrait(vec2 size)
{
    return size.y > size.x;
}

int get_orientation(vec2 size)
{
    vec2 param_1 = size;
    return int(is_portrait(param_1));
}

int get_orientation(vec2 size, int orientation)
{
    int _166;
    if (orientation > 0)
    {
        _166 = orientation - 1;
    }
    else
    {
        vec2 param_1 = size;
        _166 = get_orientation(param_1);
    }
    return _166;
}

float get_ratio(vec2 size, int orientation)
{
    float _180;
    if (orientation > 0)
    {
        _180 = size.x / size.y;
    }
    else
    {
        _180 = size.y / size.x;
    }
    return _180;
}

float get_multiple(vec2 source_size, int orientation)
{
    vec2 param_1 = source_size;
    int param_2 = orientation;
    float ratio = get_ratio(param_1, param_2);
    vec2 param_3 = source_size;
    float portrait = float(is_portrait(param_3));
    float base_size = (int(global.SCREEN_RESOLUTION_SCALE) > 3) ? 480.0 : 240.0;
    float _221;
    if (orientation > 0)
    {
        _221 = mix(base_size * ratio, base_size, portrait);
    }
    else
    {
        _221 = mix(base_size, base_size * ratio, portrait);
    }
    base_size = _221;
    float _240;
    if (orientation > 0)
    {
        _240 = source_size.x / base_size;
    }
    else
    {
        _240 = source_size.y / base_size;
    }
    return _240;
}

float get_multiple_factor(float index)
{
    return mix(_272[int(clamp(floor(index), 0.0, 16.0))], _272[int(clamp(ceil(index), 0.0, 16.0))], fract(index));
}

float offset_multiple(inout float multiple, float pixel_size, float multiple_offset)
{
    bool _297 = multiple < 1.0;
    bool _313;
    if (_297)
    {
        bool _303 = int(global.SCREEN_RESOLUTION_SCALE) == 3;
        bool _312;
        if (!_303)
        {
            _312 = int(global.SCREEN_RESOLUTION_SCALE) == 5;
        }
        else
        {
            _312 = _303;
        }
        _313 = _312;
    }
    else
    {
        _313 = _297;
    }
    bool upscale = _313;
    float _sign = upscale ? (-1.0) : 1.0;
    float _320;
    if (upscale)
    {
        _320 = round((1.0 / multiple) * 2.0) * 0.5;
    }
    else
    {
        _320 = round(multiple);
    }
    float index = _320;
    float _342 = ((_sign * (max(1.0, index) - 1.0)) + 8.0) + multiple_offset;
    for (float multiple_index = _342; multiple_index < 17.0; multiple_index += 0.0500000007450580596923828125)
    {
        float param_1 = multiple_index;
        multiple = get_multiple_factor(param_1);
        if ((pixel_size * multiple) >= 3.0)
        {
            break;
        }
    }
    return multiple;
}

float get_auto_multiple(vec2 source_size, int source_orientation, float multiple_offset)
{
    vec2 param_1 = source_size;
    int param_2 = source_orientation;
    float multiple = get_multiple(param_1, param_2);
    float _376;
    if (source_orientation > 0)
    {
        _376 = global.FinalViewportSize.x / source_size.x;
    }
    else
    {
        _376 = global.FinalViewportSize.y / source_size.y;
    }
    float pixel_size = _376;
    float param_3 = multiple;
    float param_4 = pixel_size;
    float param_5 = multiple_offset;
    float _398 = offset_multiple(param_3, param_4, param_5);
    return _398;
}

float get_fixed_multiple(vec2 source_size, int source_orientation, float multiple_offset)
{
    float multiple = 1.0;
    float _405;
    if (source_orientation > 0)
    {
        _405 = global.FinalViewportSize.x / source_size.x;
    }
    else
    {
        _405 = global.FinalViewportSize.y / source_size.y;
    }
    float pixel_size = _405;
    float param_1 = multiple;
    float param_2 = pixel_size;
    float param_3 = multiple_offset;
    float _426 = offset_multiple(param_1, param_2, param_3);
    return _426;
}

float get_screen_multiple(vec2 source_size, int source_orientation, float multiple_offset)
{
    float _433;
    if (int(global.SCREEN_RESOLUTION_SCALE) > 1)
    {
        vec2 param_1 = source_size;
        int param_2 = source_orientation;
        float param_3 = multiple_offset;
        _433 = get_auto_multiple(param_1, param_2, param_3);
    }
    else
    {
        vec2 param_4 = source_size;
        int param_5 = source_orientation;
        float param_6 = multiple_offset;
        _433 = get_fixed_multiple(param_4, param_5, param_6);
    }
    return _433;
}

vec4 get_mask_profile()
{
    float _509;
    if (global.OriginalSize.x < global.OriginalSize.y)
    {
        _509 = global.FinalViewportSize.x / global.OriginalSize.x;
    }
    else
    {
        _509 = global.FinalViewportSize.y / global.OriginalSize.y;
    }
    float pixel_size = _509;
    float subpixel_count = (min(global.OriginalSize.x, global.OriginalSize.y) < 180.0) ? 3.0 : 4.0;
    float subpixel_downscale = floor(abs(param.MASK_SCALE)) + 1.0;
    float subpixel_upscale = param.MASK_SCALE + 1.0;
    float subpixel_size = pixel_size / subpixel_count;
    subpixel_size = floor(subpixel_size * ScreenMultipleProfile.z);
    subpixel_size = max(1.0, subpixel_size);
    float _567;
    if (param.MASK_SCALE < 0.0)
    {
        _567 = ceil(subpixel_size / subpixel_downscale);
    }
    else
    {
        _567 = floor(subpixel_size * subpixel_upscale);
    }
    subpixel_size = _567;
    subpixel_size = max(1.0, subpixel_size);
    float _588;
    if (int(param.MASK_TYPE) == 1)
    {
        _588 = clamp((subpixel_size - 2.0) * 0.75, 0.0, 1.0);
    }
    else
    {
        float _602;
        if (int(param.MASK_TYPE) == 2)
        {
            _602 = clamp((subpixel_size - 2.0) * 0.75, 0.0, 1.0);
        }
        else
        {
            float _614;
            if (int(param.MASK_TYPE) == 3)
            {
                _614 = clamp((subpixel_size - 2.0) * 0.25, 0.0, 1.0);
            }
            else
            {
                _614 = 0.0;
            }
            _602 = _614;
        }
        _588 = _602;
    }
    float subpixel_smoothness = _588;
    subpixel_smoothness *= param.MASK_SUBPIXEL_SHAPE;
    int subpixel_type = int(param.MASK_SUBPIXEL);
    int subpixel_color_order = int(param.MASK_SUBPIXEL_ORDER);
    return vec4(float(subpixel_type), subpixel_size, subpixel_smoothness, float(subpixel_color_order));
}

float mix_master(float value, float off_value, float min_value, float max_value)
{
    float scaled = off_value + ((value - off_value) * global.GLOBAL_MASTER);
    return clamp(scaled, min_value, max_value);
}

float normalized_sigmoid(float value, float slope)
{
    return (value - (value * slope)) / ((slope - ((abs(value) * 2.0) * slope)) + 1.0);
}

vec4 get_beam_profile()
{
    float beam_min_width = 1.0;
    float beam_max_width = 1.0;
    float beam_slope = 2.0;
    float param_beam_shape_inverted = 1.0 - param.BEAM_SHAPE;
    float param_1 = param.SCANLINES_STRENGTH;
    float param_2 = 0.0;
    float param_3 = 0.0;
    float param_4 = 1.0;
    float param_5 = param.SCANLINES_STRENGTH;
    float param_6 = 0.0;
    float param_7 = 0.0;
    float param_8 = 1.0;
    beam_slope += ((2.0 * (param_beam_shape_inverted * mix_master(param_1, param_2, param_3, param_4))) * ((param_beam_shape_inverted * mix_master(param_5, param_6, param_7, param_8)) + 1.0));
    float param_9 = param.SCANLINES_STRENGTH;
    float param_10 = 0.0;
    float param_11 = 0.0;
    float param_12 = 1.0;
    beam_min_width -= ((param_beam_shape_inverted * mix_master(param_9, param_10, param_11, param_12)) / 2.0);
    float param_13 = param.SCANLINES_STRENGTH;
    float param_14 = 0.0;
    float param_15 = 0.0;
    float param_16 = 1.0;
    beam_max_width -= ((param_beam_shape_inverted * mix_master(param_13, param_14, param_15, param_16)) / 2.0);
    float param_17 = param.SCANLINES_STRENGTH;
    float param_18 = 0.0;
    float param_19 = 0.0;
    float param_20 = 1.0;
    beam_min_width /= (1.0 + (((min(1.0, 1.0 - param.BEAM_WIDTH_MIN) - min(0.0, param.BEAM_WIDTH_MIN * 2.0)) * min(1.0, mix_master(param_17, param_18, param_19, param_20) * 2.0)) / 2.0));
    float param_21 = param.SCANLINES_STRENGTH;
    float param_22 = 0.0;
    float param_23 = 0.0;
    float param_24 = 1.0;
    beam_max_width *= (1.0 + ((max(0.0, param.BEAM_WIDTH_MAX - 1.0) * min(1.0, mix_master(param_21, param_22, param_23, param_24) * 2.0)) / 2.0));
    float param_25 = param.SCANLINES_STRENGTH;
    float param_26 = 0.0;
    float param_27 = 0.0;
    float param_28 = 1.0;
    float param_29 = mix_master(param_25, param_26, param_27, param_28);
    float param_30 = 0.5;
    float scanlines_strength = normalized_sigmoid(param_29, param_30);
    scanlines_strength *= 1.25;
    scanlines_strength += 0.25;
    return vec4(beam_min_width, beam_max_width, beam_slope, scanlines_strength);
}

mat4 get_beam_filter()
{
    float param_1 = param.BEAM_FILTER;
    float param_2 = 0.0;
    float param_3 = -1.0;
    float param_4 = 1.0;
    float f = (mix_master(param_1, param_2, param_3, param_4) * 2.0) + 1.0;
    float b = 0.0;
    float c = 0.0;
    if (f <= 0.0)
    {
        b = f;
        c = 0.0;
    }
    else
    {
        if (f <= 1.0)
        {
            b = 0.0;
            c = f * 0.5;
        }
        else
        {
            if (f <= 2.0)
            {
                b = (f - 1.0) / 3.0;
                c = 0.5 - ((f - 1.0) / 6.0);
            }
            else
            {
                if (f <= 3.0)
                {
                    b = 0.3333333432674407958984375 + ((f - 2.0) / 3.0);
                    c = 0.3333333432674407958984375 - ((f - 2.0) / 6.0);
                }
            }
        }
    }
    return mat4(vec4(((-b) - (6.0 * c)) / 6.0, ((3.0 * b) + (12.0 * c)) / 6.0, (((-3.0) * b) - (6.0 * c)) / 6.0, b / 6.0), vec4(((12.0 - (9.0 * b)) - (6.0 * c)) / 6.0, (((-18.0) + (12.0 * b)) + (6.0 * c)) / 6.0, 0.0, (6.0 - (2.0 * b)) / 6.0), vec4((-((12.0 - (9.0 * b)) - (6.0 * c))) / 6.0, ((18.0 - (15.0 * b)) - (12.0 * c)) / 6.0, ((3.0 * b) + (6.0 * c)) / 6.0, b / 6.0), vec4((b + (6.0 * c)) / 6.0, -c, 0.0, 0.0));
}

float get_brightness_compensation()
{
    float brightness_compensation = 0.0;
    float param_1 = global.SCREEN_INTERLACED;
    float param_2 = 0.5;
    float screen_interlace = normalized_sigmoid(param_1, param_2);
    brightness_compensation += (screen_interlace * 2.0);
    float param_3 = param.SCANLINES_STRENGTH;
    float param_4 = 0.0;
    float param_5 = 0.0;
    float param_6 = 1.0;
    float param_7 = mix_master(param_3, param_4, param_5, param_6);
    float param_8 = 0.5;
    float scanlines_strength = normalized_sigmoid(param_7, param_8);
    brightness_compensation += (scanlines_strength * mix(0.5, 1.0, param.BEAM_SHAPE));
    brightness_compensation -= ((scanlines_strength * 0.25) * (1.0 - abs((param.BEAM_SHAPE * 2.0) - 1.0)));
    float param_9 = param.MASK_INTENSITY;
    float param_10 = 0.0;
    float param_11 = 0.0;
    float param_12 = 1.0;
    float param_13 = param.MASK_INTENSITY;
    float param_14 = 0.0;
    float param_15 = 0.0;
    float param_16 = 1.0;
    float param_17 = mix_master(param_9, param_10, param_11, param_12) * mix_master(param_13, param_14, param_15, param_16);
    float param_18 = 0.5;
    float mask_intensity = normalized_sigmoid(param_17, param_18);
    float mask_blend = 1.0 - ((1.0 - param.MASK_BLEND) * (1.0 - param.MASK_BLEND));
    int mask_size = int(MaskProfile.y);
    float mask_smoothness = MaskProfile.z;
    float _736;
    if (int(param.MASK_SUBPIXEL) == 1)
    {
        _736 = mix(-1.0, -0.25, mask_blend);
    }
    else
    {
        float _747;
        if (int(param.MASK_SUBPIXEL) == 2)
        {
            _747 = mix(-1.0, -0.25, mask_blend);
        }
        else
        {
            float _757;
            if (int(param.MASK_SUBPIXEL) == 3)
            {
                _757 = mix(-0.4000000059604644775390625, -0.100000001490116119384765625, mask_blend);
            }
            else
            {
                float _769;
                if (int(param.MASK_SUBPIXEL) == 4)
                {
                    _769 = 0.0;
                }
                else
                {
                    float _777;
                    if (int(param.MASK_SUBPIXEL) == 5)
                    {
                        _777 = mix(0.60000002384185791015625, 0.1500000059604644775390625, mask_blend);
                    }
                    else
                    {
                        _777 = 0.0;
                    }
                    _769 = _777;
                }
                _757 = _769;
            }
            _747 = _757;
        }
        _736 = _747;
    }
    float subpixel_offset = _736;
    float _795;
    if (int(param.MASK_TYPE) == 1)
    {
        _795 = mix(0.20000000298023223876953125, 0.0500000007450580596923828125, mask_blend);
    }
    else
    {
        float _805;
        if (int(param.MASK_TYPE) == 2)
        {
            _805 = mix(0.800000011920928955078125, 0.20000000298023223876953125, mask_blend);
        }
        else
        {
            float _816;
            if (int(param.MASK_TYPE) == 3)
            {
                _816 = mix(0.20000000298023223876953125, 0.0500000007450580596923828125, mask_blend);
            }
            else
            {
                _816 = 0.0;
            }
            _805 = _816;
        }
        _795 = _805;
    }
    float type_offset = _795;
    float _833;
    if ((int(param.MASK_TYPE) == 1) && (mask_size > 2))
    {
        _833 = mix(-0.4000000059604644775390625, -0.100000001490116119384765625, mask_blend);
    }
    else
    {
        float _846;
        if ((int(param.MASK_TYPE) == 2) && (mask_size > 2))
        {
            _846 = mix(-0.4000000059604644775390625, -0.100000001490116119384765625, mask_blend);
        }
        else
        {
            float _859;
            if ((int(param.MASK_TYPE) == 3) && (mask_size > 2))
            {
                _859 = mix(0.4000000059604644775390625, 0.100000001490116119384765625, mask_blend);
            }
            else
            {
                _859 = 0.0;
            }
            _846 = _859;
        }
        _833 = _846;
    }
    float size_offset = _833;
    float smoothness_offset = mask_smoothness;
    float _876;
    if (int(param.MASK_TYPE) == 1)
    {
        _876 = mix(1.60000002384185791015625, 0.4000000059604644775390625, mask_blend);
    }
    else
    {
        float _887;
        if (int(param.MASK_TYPE) == 2)
        {
            _887 = mix(1.60000002384185791015625, 0.4000000059604644775390625, mask_blend);
        }
        else
        {
            float _897;
            if (int(param.MASK_TYPE) == 3)
            {
                _897 = mix(2.400000095367431640625, 0.60000002384185791015625, mask_blend);
            }
            else
            {
                _897 = 1.0;
            }
            _887 = _897;
        }
        _876 = _887;
    }
    smoothness_offset *= _876;
    float param_19 = param.MASK_COLOR_BLEED;
    float param_20 = 0.0;
    float param_21 = 0.0;
    float param_22 = 1.0;
    float bleed_offset = mix_master(param_19, param_20, param_21, param_22) * mix(-0.5, -0.25, mask_blend);
    brightness_compensation += ((1.5 * (1.0 - mask_blend)) * mask_intensity);
    brightness_compensation += (subpixel_offset * mask_intensity);
    brightness_compensation += (type_offset * mask_intensity);
    brightness_compensation += (size_offset * mask_intensity);
    brightness_compensation += (smoothness_offset * mask_intensity);
    brightness_compensation += (bleed_offset * mask_intensity);
    return brightness_compensation;
}

float get_anti_ringing_amount()
{
    float param_1 = param.BEAM_FILTER;
    float param_2 = 0.0;
    float param_3 = -1.0;
    float param_4 = 1.0;
    float anti_ringing_auto = 1.0 - smoothstep(1.5, 2.0, mix_master(param_1, param_2, param_3, param_4) + 1.0);
    float anti_ringing_manual = param.ANTI_RINGING;
    return anti_ringing_auto * anti_ringing_manual;
}

vec2 get_floor_profile()
{
    float param_1 = param.SCANLINES_STRENGTH;
    float param_2 = 0.0;
    float param_3 = 0.0;
    float param_4 = 1.0;
    float param_5 = param.MASK_INTENSITY;
    float param_6 = 0.0;
    float param_7 = 0.0;
    float param_8 = 1.0;
    float color_floor = 0.00390625 * max(mix_master(param_1, param_2, param_3, param_4), mix_master(param_5, param_6, param_7, param_8));
    float noise_floor = 0.015625 - color_floor;
    return vec2(color_floor * param.COLOR_BLACK_LIGHT, noise_floor * param.COLOR_BLACK_LIGHT);
}

float GetUniformFrameFactor()
{
    float factor = 1.0;
    float _457;
    if (factor > 1.0)
    {
        _457 = round(factor);
    }
    else
    {
        _457 = round(factor * 4.0) / 4.0;
    }
    return _457;
}

uint GetUniformFrameCount(float frame_rate)
{
    float frame_rate_factor = frame_rate / 60.0;
    return uint(round((GetUniformFrameFactor() * float(global.FrameCount)) * frame_rate_factor));
}

uvec2 get_frame_counts()
{
    float param_1 = global.SCREEN_FREQUENCY;
    float interlace_frame = mod(float(GetUniformFrameCount(param_1)), 2.0);
    float param_2 = 12.0;
    float noise_frame = mod(float(GetUniformFrameCount(param_2)), 20.0);
    return uvec2(uint(interlace_frame), uint(noise_frame));
}

vec2 vec2o(float x, float y)
{
    vec2 _490;
    if (ScreenOrientation == 0)
    {
        _490 = vec2(x, y);
    }
    else
    {
        _490 = vec2(y, x);
    }
    return _490;
}

vec2 get_tex_size()
{
    vec2 tex_size = global.OriginalSize.xy;
    float param_1 = 1.0;
    float param_2 = ScreenMultipleProfile.x;
    vec2 multiple = vec2o(param_1, param_2);
    tex_size /= multiple;
    return tex_size;
}

void main()
{
    gl_Position = global.MVP * Position;
    TexCoord = Coord;
    ScanTexCoord = Coord;
    vec2 param_1 = global.OutputSize.xy;
    int param_2 = int(global.SCREEN_ORIENTATION);
    ScreenOrientation = get_orientation(param_1, param_2);
    vec2 param_3 = global.OriginalSize.xy;
    int param_4 = ScreenOrientation;
    float param_5 = -global.SCREEN_SCALE;
    ScreenMultipleProfile.x = get_screen_multiple(param_3, param_4, param_5);
    vec2 param_6 = global.OriginalSize.xy;
    int param_7 = ScreenOrientation;
    float param_8 = 0.0;
    ScreenMultipleProfile.y = get_screen_multiple(param_6, param_7, param_8);
    vec2 param_9 = global.OriginalSize.xy;
    int param_10 = ScreenOrientation;
    float param_11 = 0.0;
    ScreenMultipleProfile.z = get_auto_multiple(param_9, param_10, param_11);
    MaskProfile = get_mask_profile();
    BeamProfile = get_beam_profile();
    BeamFilter = get_beam_filter();
    BrightnessCompensation = get_brightness_compensation();
    AntiRining = get_anti_ringing_amount();
    FloorProfile = get_floor_profile();
    FrameCounts = get_frame_counts();
    TexSize = get_tex_size();
    if (ScreenMultipleProfile.y > 1.0)
    {
        float param_12 = 0.5;
        float param_13 = 0.0;
        ScanTexCoord += (vec2o(param_12, param_13) / global.OriginalSize.xy);
    }
}

