#version 300 es

const float _202[17] = float[](0.111111111938953399658203125, 0.125, 0.14285714924335479736328125, 0.16666667163372039794921875, 0.20000000298023223876953125, 0.25, 0.3333333432674407958984375, 0.5, 1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0, 9.0);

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
};

uniform UBO global;

struct Push
{
    float COLOR_TEMPERATUE;
    float COLOR_CONTRAST;
    float COLOR_SATURATION;
    float COLOR_OVERFLOW;
    float COLOR_BRIGHTNESS;
    float COLOR_BRIGHTNESS_FLICKER;
    float SCANLINES_STRENGTH;
    float SCANLINES_OFFSET;
};

uniform Push param;

layout(location = 0) in vec4 Position;
flat out int ScreenOrientation;
out float ScreenMultiple;
flat out uint FrequencyMod;
out vec2 TexCoord;
layout(location = 1) in vec2 Coord;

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
    int _88;
    if (orientation > 0)
    {
        _88 = orientation - 1;
    }
    else
    {
        vec2 param_1 = size;
        _88 = get_orientation(param_1);
    }
    return _88;
}

float get_ratio(vec2 size, int orientation)
{
    float _102;
    if (orientation > 0)
    {
        _102 = size.x / size.y;
    }
    else
    {
        _102 = size.y / size.x;
    }
    return _102;
}

float get_multiple(vec2 source_size, int orientation)
{
    vec2 param_1 = source_size;
    int param_2 = orientation;
    float ratio = get_ratio(param_1, param_2);
    vec2 param_3 = source_size;
    float portrait = float(is_portrait(param_3));
    float base_size = (int(global.SCREEN_RESOLUTION_SCALE) > 3) ? 480.0 : 240.0;
    float _150;
    if (orientation > 0)
    {
        _150 = mix(base_size * ratio, base_size, portrait);
    }
    else
    {
        _150 = mix(base_size, base_size * ratio, portrait);
    }
    base_size = _150;
    float _169;
    if (orientation > 0)
    {
        _169 = source_size.x / base_size;
    }
    else
    {
        _169 = source_size.y / base_size;
    }
    return _169;
}

float get_multiple_factor(float index)
{
    return mix(_202[int(clamp(floor(index), 0.0, 16.0))], _202[int(clamp(ceil(index), 0.0, 16.0))], fract(index));
}

float offset_multiple(inout float multiple, float pixel_size, float multiple_offset)
{
    bool _227 = multiple < 1.0;
    bool _243;
    if (_227)
    {
        bool _233 = int(global.SCREEN_RESOLUTION_SCALE) == 3;
        bool _242;
        if (!_233)
        {
            _242 = int(global.SCREEN_RESOLUTION_SCALE) == 5;
        }
        else
        {
            _242 = _233;
        }
        _243 = _242;
    }
    else
    {
        _243 = _227;
    }
    bool upscale = _243;
    float _sign = upscale ? (-1.0) : 1.0;
    float _250;
    if (upscale)
    {
        _250 = round((1.0 / multiple) * 2.0) * 0.5;
    }
    else
    {
        _250 = round(multiple);
    }
    float index = _250;
    float _272 = ((_sign * (max(1.0, index) - 1.0)) + 8.0) + multiple_offset;
    for (float multiple_index = _272; multiple_index < 17.0; multiple_index += 0.0500000007450580596923828125)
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
    float _306;
    if (source_orientation > 0)
    {
        _306 = global.FinalViewportSize.x / source_size.x;
    }
    else
    {
        _306 = global.FinalViewportSize.y / source_size.y;
    }
    float pixel_size = _306;
    float param_3 = multiple;
    float param_4 = pixel_size;
    float param_5 = multiple_offset;
    float _328 = offset_multiple(param_3, param_4, param_5);
    return _328;
}

float get_fixed_multiple(vec2 source_size, int source_orientation, float multiple_offset)
{
    float multiple = 1.0;
    float _335;
    if (source_orientation > 0)
    {
        _335 = global.FinalViewportSize.x / source_size.x;
    }
    else
    {
        _335 = global.FinalViewportSize.y / source_size.y;
    }
    float pixel_size = _335;
    float param_1 = multiple;
    float param_2 = pixel_size;
    float param_3 = multiple_offset;
    float _356 = offset_multiple(param_1, param_2, param_3);
    return _356;
}

float get_screen_multiple(vec2 source_size, int source_orientation, float multiple_offset)
{
    float _363;
    if (int(global.SCREEN_RESOLUTION_SCALE) > 1)
    {
        vec2 param_1 = source_size;
        int param_2 = source_orientation;
        float param_3 = multiple_offset;
        _363 = get_auto_multiple(param_1, param_2, param_3);
    }
    else
    {
        vec2 param_4 = source_size;
        int param_5 = source_orientation;
        float param_6 = multiple_offset;
        _363 = get_fixed_multiple(param_4, param_5, param_6);
    }
    return _363;
}

float GetUniformFrameFactor()
{
    float factor = 1.0;
    float _387;
    if (factor > 1.0)
    {
        _387 = round(factor);
    }
    else
    {
        _387 = round(factor * 4.0) / 4.0;
    }
    return _387;
}

uint GetUniformFrameCount(float frame_rate)
{
    float frame_rate_factor = frame_rate / 60.0;
    return uint(round((GetUniformFrameFactor() * float(global.FrameCount)) * frame_rate_factor));
}

void main()
{
    gl_Position = global.MVP * Position;
    vec2 param_1 = global.OutputSize.xy;
    int param_2 = int(global.SCREEN_ORIENTATION);
    ScreenOrientation = get_orientation(param_1, param_2);
    vec2 param_3 = global.OriginalSize.xy;
    int param_4 = ScreenOrientation;
    float param_5 = -global.SCREEN_SCALE;
    ScreenMultiple = get_screen_multiple(param_3, param_4, param_5);
    float param_6 = global.SCREEN_FREQUENCY;
    FrequencyMod = uint(mod(float(GetUniformFrameCount(param_6)), 3.0));
    TexCoord = Coord;
}

