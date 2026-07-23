#version 300 es

struct UBO
{
    mat4 MVP;
    float PT_HIDE_CONTENT;
    float PT_PALETTE;
    float PT_PALETTE_INTENSITY;
    float PT_BACKING_BRIGHTNESS;
    float PT_POLARIZER;
    float PT_POLARIZER_TINT;
    float PT_SATURATION;
    float PT_HIGHLIGHTS;
    float PT_WHITE_BOOST;
    float PT_WHITE_TRANSPARENCY;
    float PT_BRIGHTNESS_GRID;
    float PT_SUNLIGHT_ENABLE;
    float PT_GLARE_INTENSITY;
    float PT_GLARE_SIZE;
    float PT_REFLECT_ENABLE;
    float PT_REFLECT_INTENSITY;
    float PT_REFLECT_SPREAD;
    float PT_REFLECT_BIAS;
    float PT_REFLECT_WARM;
    float PT_RAINBOW_INTENSITY;
    float PT_FILM_TUNING;
    float PT_FILM_NOISE;
    float PT_FILM_SCALE;
    float PT_LIGHT_HEIGHT;
    float PT_LIGHT_SPREAD;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OutputSize;
    float PT_ACCEL_ENABLE;
    float PT_ACCEL_SENSITIVITY;
    float PT_SHADOW_MOTION;
    float PT_SHADOW_MAX_OFFSET;
    float PT_SHADOW_MOTION_X;
    float PT_SHADOW_MOTION_Y;
    float PT_SHADOW_OFFSET_X;
    float PT_SHADOW_OFFSET_Y;
    float PT_RAINBOW_ENABLE;
    float PT_GLARE_ENABLE;
    float PT_LIGHT_RANGE;
    float PT_LIGHT_X;
    float PT_LIGHT_Y;
    float PT_ENABLE;
    float PT_BRIGHTNESS_MODE;
    float PT_SHADOW_ENABLE;
    float PT_SHADOW_BLUR;
    float PT_SHADOW_OPACITY;
    float PT_THRESHOLD;
    float PT_SHADOW_FAST_BLUR;
    float PT_PIXEL_MODE;
    float PT_BASE_ALPHA;
};

uniform Push param;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 texel;
out float shadow_scale_factor;
out vec2 light_pos;
out vec2 shadow_offset_raw;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    texel = param.OutputSize.zw;
    float scale_x = param.OutputSize.x / 640.0;
    float scale_y = param.OutputSize.y / 480.0;
    shadow_scale_factor = sqrt(scale_x * scale_y);
    vec2 gravity = vec2(0.0);
    bool has_sensors = false;
    vec2 computed_light = vec2(param.PT_LIGHT_X, param.PT_LIGHT_Y);
    if ((param.PT_ACCEL_ENABLE > 0.5) && has_sensors)
    {
        computed_light += (vec2(gravity.x, -gravity.y) * param.PT_LIGHT_RANGE);
    }
    bool _103 = global.PT_SUNLIGHT_ENABLE > 0.5;
    bool _126;
    if (_103)
    {
        bool _109 = param.PT_RAINBOW_ENABLE > 0.5;
        bool _117;
        if (!_109)
        {
            _117 = param.PT_GLARE_ENABLE > 0.5;
        }
        else
        {
            _117 = _109;
        }
        bool _125;
        if (!_117)
        {
            _125 = global.PT_REFLECT_ENABLE > 0.5;
        }
        else
        {
            _125 = _117;
        }
        _126 = _125;
    }
    else
    {
        _126 = _103;
    }
    if (_126)
    {
        light_pos = computed_light;
    }
    else
    {
        light_pos = vec2(0.5);
    }
    bool _136 = param.PT_SHADOW_MOTION > 0.5;
    bool _142;
    if (_136)
    {
        _142 = param.PT_ACCEL_ENABLE > 0.5;
    }
    else
    {
        _142 = _136;
    }
    if (_142 && has_sensors)
    {
        vec2 base = vec2(param.PT_SHADOW_MOTION_X, param.PT_SHADOW_MOTION_Y);
        shadow_offset_raw = base + (gravity * param.PT_SHADOW_MAX_OFFSET);
    }
    else
    {
        shadow_offset_raw = vec2(param.PT_SHADOW_OFFSET_X, param.PT_SHADOW_OFFSET_Y);
    }
}

