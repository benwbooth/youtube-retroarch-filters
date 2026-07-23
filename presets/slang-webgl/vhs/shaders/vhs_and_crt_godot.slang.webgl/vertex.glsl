#version 300 es

struct UBO
{
    mat4 MVP;
    float godot_scanlines_opacity;
    float godot_scanlines_width;
    float godot_grille_opacity;
    float godot_pixelate;
    float godot_roll;
    float godot_roll_speed;
    float godot_roll_size;
    float godot_roll_variation;
    float godot_distort_intensity;
    float godot_noise_opacity;
    float godot_noise_speed;
    float godot_static_noise_intensity;
    float godot_aberration;
    float godot_brightness;
    float godot_discolor;
    float godot_warp_amount;
    float godot_clip_warp;
    float godot_vignette_intensity;
    float godot_vignette_opacity;
    float godot_moire;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    int FrameDirection;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
bool overlay;
float scanlines_opacity;
float scanlines_width;
float grille_opacity;
vec2 resolution;
bool pixelate;
bool roll;
float roll_speed;
float roll_size;
float roll_variation;
float distort_intensity;
float noise_opacity;
float noise_speed;
float static_noise_intensity;
float aberration;
float brightness;
bool discolor;
float warp_amount;
bool clip_warp;
float vignette_intensity;
float vignette_opacity;
bool moire;

void main()
{
    overlay = false;
    scanlines_opacity = global.godot_scanlines_opacity;
    scanlines_width = global.godot_scanlines_width;
    grille_opacity = global.godot_grille_opacity;
    resolution = params.SourceSize.xy;
    pixelate = false;
    roll = global.godot_roll != 0.0;
    roll_speed = global.godot_roll_speed / 100.0;
    roll_size = global.godot_roll_size / 8.0;
    roll_variation = global.godot_roll_variation;
    distort_intensity = global.godot_distort_intensity;
    noise_opacity = global.godot_noise_opacity;
    noise_speed = global.godot_noise_speed;
    static_noise_intensity = global.godot_static_noise_intensity;
    aberration = global.godot_aberration / 2.0;
    brightness = global.godot_brightness;
    discolor = global.godot_discolor != 0.0;
    warp_amount = global.godot_warp_amount;
    clip_warp = global.godot_clip_warp != 0.0;
    vignette_intensity = global.godot_vignette_intensity;
    vignette_opacity = global.godot_vignette_opacity;
    moire = global.godot_moire != 0.0;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

