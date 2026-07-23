#version 300 es
precision highp float;
precision highp int;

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
    highp vec4 PassOutputSize1;
    highp float contrast;
    highp float screen_light;
    highp float pixel_opacity;
    highp float bg_smoothing;
    highp float shadow_opacity;
    highp float shadow_offset_x;
    highp float shadow_offset_y;
    highp float screen_offset_x;
    highp float screen_offset_y;
};

uniform Push registers;

uniform highp sampler2D PassOutput1;
uniform highp sampler2D BACKGROUND;
uniform highp sampler2D Source;
uniform highp sampler2D COLOR_PALETTE;

in highp vec2 vTexCoord;
in highp vec2 texel;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 tex = floor(registers.PassOutputSize1.xy * vTexCoord);
    tex = (tex + vec2(0.5)) * registers.PassOutputSize1.zw;
    highp vec4 foreground = texture(PassOutput1, tex - vec2(registers.screen_offset_x * texel.x, registers.screen_offset_y * texel.y));
    highp vec4 background = texture(BACKGROUND, vTexCoord);
    highp vec4 shadows = texture(Source, vTexCoord - (vec2(registers.shadow_offset_x * texel.x, registers.shadow_offset_y * texel.y) + vec2(registers.screen_offset_x * texel.x, registers.screen_offset_y * texel.y)));
    highp vec4 background_color = texture(COLOR_PALETTE, vec2(0.25, 0.5));
    foreground *= 1.0;
    background -= (((background - vec4(0.5)) * registers.bg_smoothing) * float(foreground.w > 0.0));
    highp float _130 = background.x;
    highp float _137 = background.y;
    highp float _145 = background.z;
    highp vec3 _152 = clamp(vec3(texture(COLOR_PALETTE, vec2(0.25, 0.5)).x + mix(-1.0, 1.0, _130), texture(COLOR_PALETTE, vec2(0.25, 0.5)).y + mix(-1.0, 1.0, _137), texture(COLOR_PALETTE, vec2(0.25, 0.5)).z + mix(-1.0, 1.0, _145)), vec3(0.0), vec3(1.0));
    background.x = _152.x;
    background.y = _152.y;
    background.z = _152.z;
    highp vec4 out_color = ((shadows * shadows.w) * (registers.contrast * registers.shadow_opacity)) + (background * (1.0 - (shadows.w * (registers.contrast * registers.shadow_opacity))));
    out_color = ((foreground * foreground.w) * (1.0 - ((foreground.w * foreground.w) * registers.contrast))) + (out_color * (registers.screen_light - ((foreground.w * registers.contrast) * registers.pixel_opacity)));
    FragColor = out_color;
}

