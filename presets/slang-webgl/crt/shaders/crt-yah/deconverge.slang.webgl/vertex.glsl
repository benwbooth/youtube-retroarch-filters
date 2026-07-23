#version 300 es

const float _218[17] = float[](0.111111111938953399658203125, 0.125, 0.14285714924335479736328125, 0.16666667163372039794921875, 0.20000000298023223876953125, 0.25, 0.3333333432674407958984375, 0.5, 1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0, 9.0);

struct UBO
{
    mat4 MVP;
    vec4 OriginalSize;
    vec4 SourceSize;
    vec4 OutputSize;
    vec4 FinalViewportSize;
    float GLOBAL_MASTER;
    float SCREEN_RESOLUTION_SCALE;
    float SCREEN_ORIENTATION;
    float SCREEN_SCALE;
};

uniform UBO global;

struct Push
{
    float DECONVERGE_LINEAR;
    float DECONVERGE_RADIAL;
};

uniform Push param;

layout(location = 0) in vec4 Position;
out vec2 TexCoord;
layout(location = 1) in vec2 Coord;
out vec2 TexCoordR;
out vec2 TexCoordG;
out vec2 TexCoordB;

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
    int _110;
    if (orientation > 0)
    {
        _110 = orientation - 1;
    }
    else
    {
        vec2 param_1 = size;
        _110 = get_orientation(param_1);
    }
    return _110;
}

float get_ratio(vec2 size, int orientation)
{
    float _124;
    if (orientation > 0)
    {
        _124 = size.x / size.y;
    }
    else
    {
        _124 = size.y / size.x;
    }
    return _124;
}

float get_multiple(vec2 source_size, int orientation)
{
    vec2 param_1 = source_size;
    int param_2 = orientation;
    float ratio = get_ratio(param_1, param_2);
    vec2 param_3 = source_size;
    float portrait = float(is_portrait(param_3));
    float base_size = (int(global.SCREEN_RESOLUTION_SCALE) > 3) ? 480.0 : 240.0;
    float _166;
    if (orientation > 0)
    {
        _166 = mix(base_size * ratio, base_size, portrait);
    }
    else
    {
        _166 = mix(base_size, base_size * ratio, portrait);
    }
    base_size = _166;
    float _185;
    if (orientation > 0)
    {
        _185 = source_size.x / base_size;
    }
    else
    {
        _185 = source_size.y / base_size;
    }
    return _185;
}

float get_multiple_factor(float index)
{
    return mix(_218[int(clamp(floor(index), 0.0, 16.0))], _218[int(clamp(ceil(index), 0.0, 16.0))], fract(index));
}

float offset_multiple(inout float multiple, float pixel_size, float multiple_offset)
{
    bool _243 = multiple < 1.0;
    bool _258;
    if (_243)
    {
        bool _249 = int(global.SCREEN_RESOLUTION_SCALE) == 3;
        bool _257;
        if (!_249)
        {
            _257 = int(global.SCREEN_RESOLUTION_SCALE) == 5;
        }
        else
        {
            _257 = _249;
        }
        _258 = _257;
    }
    else
    {
        _258 = _243;
    }
    bool upscale = _258;
    float _sign = upscale ? (-1.0) : 1.0;
    float _265;
    if (upscale)
    {
        _265 = round((1.0 / multiple) * 2.0) * 0.5;
    }
    else
    {
        _265 = round(multiple);
    }
    float index = _265;
    float _287 = ((_sign * (max(1.0, index) - 1.0)) + 8.0) + multiple_offset;
    for (float multiple_index = _287; multiple_index < 17.0; multiple_index += 0.0500000007450580596923828125)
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
    float _321;
    if (source_orientation > 0)
    {
        _321 = global.FinalViewportSize.x / source_size.x;
    }
    else
    {
        _321 = global.FinalViewportSize.y / source_size.y;
    }
    float pixel_size = _321;
    float param_3 = multiple;
    float param_4 = pixel_size;
    float param_5 = multiple_offset;
    float _343 = offset_multiple(param_3, param_4, param_5);
    return _343;
}

float get_fixed_multiple(vec2 source_size, int source_orientation, float multiple_offset)
{
    float multiple = 1.0;
    float _350;
    if (source_orientation > 0)
    {
        _350 = global.FinalViewportSize.x / source_size.x;
    }
    else
    {
        _350 = global.FinalViewportSize.y / source_size.y;
    }
    float pixel_size = _350;
    float param_1 = multiple;
    float param_2 = pixel_size;
    float param_3 = multiple_offset;
    float _371 = offset_multiple(param_1, param_2, param_3);
    return _371;
}

float get_screen_multiple(vec2 source_size, int source_orientation, float multiple_offset)
{
    float _378;
    if (int(global.SCREEN_RESOLUTION_SCALE) > 1)
    {
        vec2 param_1 = source_size;
        int param_2 = source_orientation;
        float param_3 = multiple_offset;
        _378 = get_auto_multiple(param_1, param_2, param_3);
    }
    else
    {
        vec2 param_4 = source_size;
        int param_5 = source_orientation;
        float param_6 = multiple_offset;
        _378 = get_fixed_multiple(param_4, param_5, param_6);
    }
    return _378;
}

float mix_master(float value, float off_value, float min_value, float max_value)
{
    float scaled = off_value + ((value - off_value) * global.GLOBAL_MASTER);
    return clamp(scaled, min_value, max_value);
}

void main()
{
    gl_Position = global.MVP * Position;
    vec2 param_1 = global.OutputSize.xy;
    int param_2 = int(global.SCREEN_ORIENTATION);
    int screen_orientation = get_orientation(param_1, param_2);
    vec2 param_3 = global.OriginalSize.xy;
    int param_4 = screen_orientation;
    float param_5 = -global.SCREEN_SCALE;
    float screen_scale = get_screen_multiple(param_3, param_4, param_5);
    float param_6 = param.DECONVERGE_LINEAR;
    float param_7 = 0.0;
    float param_8 = -2.0;
    float param_9 = 2.0;
    float _451;
    if (mix_master(param_6, param_7, param_8, param_9) > 0.0)
    {
        float param_10 = param.DECONVERGE_LINEAR;
        float param_11 = 0.0;
        float param_12 = -2.0;
        float param_13 = 2.0;
        _451 = min(1.0, mix_master(param_10, param_11, param_12, param_13));
    }
    else
    {
        float param_14 = param.DECONVERGE_LINEAR;
        float param_15 = 0.0;
        float param_16 = -2.0;
        float param_17 = 2.0;
        _451 = max(-1.0, mix_master(param_14, param_15, param_16, param_17));
    }
    float linear_limit = _451;
    float param_18 = param.DECONVERGE_RADIAL;
    float param_19 = 0.0;
    float param_20 = -2.0;
    float param_21 = 2.0;
    float _481;
    if (mix_master(param_18, param_19, param_20, param_21) > 0.0)
    {
        float param_22 = param.DECONVERGE_RADIAL;
        float param_23 = 0.0;
        float param_24 = -2.0;
        float param_25 = 2.0;
        _481 = min(1.0, mix_master(param_22, param_23, param_24, param_25));
    }
    else
    {
        float param_26 = param.DECONVERGE_RADIAL;
        float param_27 = 0.0;
        float param_28 = -2.0;
        float param_29 = 2.0;
        _481 = max(-1.0, mix_master(param_26, param_27, param_28, param_29));
    }
    float radial_limit = _481;
    vec2 linear_offset = mix(vec2(linear_limit, 0.0), vec2(0.0, linear_limit), vec2(float(screen_orientation)));
    vec2 radial_offset = vec2(radial_limit);
    float r = -1.0;
    float g = 0.0;
    float b = 1.0;
    vec2 TexelSize = global.SourceSize.zw * screen_scale;
    TexCoord = Coord;
    TexCoordR = Coord;
    TexCoordG = Coord;
    TexCoordB = Coord;
    TexCoordR -= vec2(0.5);
    TexCoordG -= vec2(0.5);
    TexCoordB -= vec2(0.5);
    TexCoordR *= (vec2(1.0) + (((radial_offset * r) * TexelSize) * 2.0));
    TexCoordG *= (vec2(1.0) + (((radial_offset * g) * TexelSize) * 2.0));
    TexCoordB *= (vec2(1.0) + (((radial_offset * b) * TexelSize) * 2.0));
    TexCoordR += vec2(0.5);
    TexCoordG += vec2(0.5);
    TexCoordB += vec2(0.5);
    TexCoordR += ((linear_offset * r) * TexelSize);
    TexCoordG += ((linear_offset * g) * TexelSize);
    TexCoordB += ((linear_offset * b) * TexelSize);
}

