#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OriginalSize;
    vec4 SourceSize;
    vec4 OutputSize;
    vec4 FinalViewportSize;
    float GLOBAL_MASTER;
    float HALATION_INTENSITY;
    float HALATION_DIFFUSION;
};

uniform UBO global;

layout(location = 0) in vec4 Position;
out vec2 TexCoord;
layout(location = 1) in vec2 Coord;
flat out int HalfTabCount;
flat out float TabSize;
flat out float TabWeight;

bool is_portrait(vec2 size)
{
    return size.y > size.x;
}

int get_orientation(vec2 size)
{
    vec2 param = size;
    return int(is_portrait(param));
}

float get_ratio(vec2 size, int orientation)
{
    float _54;
    if (orientation > 0)
    {
        _54 = size.x / size.y;
    }
    else
    {
        _54 = size.y / size.x;
    }
    return _54;
}

float get_multiple(vec2 source_size, int orientation)
{
    vec2 param = source_size;
    int param_1 = orientation;
    float ratio = get_ratio(param, param_1);
    vec2 param_2 = source_size;
    float portrait = float(is_portrait(param_2));
    float base_size = 240.0;
    float _88;
    if (orientation > 0)
    {
        _88 = mix(base_size * ratio, base_size, portrait);
    }
    else
    {
        _88 = mix(base_size, base_size * ratio, portrait);
    }
    base_size = _88;
    float _107;
    if (orientation > 0)
    {
        _107 = source_size.x / base_size;
    }
    else
    {
        _107 = source_size.y / base_size;
    }
    return _107;
}

float get_multiple(vec2 size)
{
    vec2 param = size;
    vec2 param_1 = size;
    int param_2 = get_orientation(param);
    return get_multiple(param_1, param_2);
}

void main()
{
    gl_Position = global.MVP * Position;
    TexCoord = Coord;
    vec2 param = global.OriginalSize.xy;
    float multiple = get_multiple(param);
    multiple = max(1.0, round(multiple));
    float diffusion = sqrt(global.HALATION_DIFFUSION) * 0.9375;
    diffusion = max(0.0625, 1.0 - diffusion);
    diffusion /= (multiple * multiple);
    float tabs = (global.HALATION_DIFFUSION * global.HALATION_DIFFUSION) * 16.0;
    tabs = max(4.0, round(tabs));
    tabs = (tabs * multiple) * 2.0;
    HalfTabCount = int(ceil(min(tabs, 48.0) / 2.0));
    float _210;
    if (tabs > 48.0)
    {
        _210 = tabs / 48.0;
    }
    else
    {
        _210 = 1.0;
    }
    TabSize = _210;
    TabWeight = exp(((-diffusion) * TabSize) * TabSize);
}

