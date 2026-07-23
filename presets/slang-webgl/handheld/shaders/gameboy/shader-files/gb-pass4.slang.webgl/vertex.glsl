#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
    vec4 PassOutputSize1;
    float contrast;
    float screen_light;
    float pixel_opacity;
    float bg_smoothing;
    float shadow_opacity;
    float shadow_offset_x;
    float shadow_offset_y;
    float screen_offset_x;
    float screen_offset_y;
    float shadow_enable;
    float palette;
    float integer_mode;
    float shadow_motion;
    float shadow_max_offset;
};

uniform Push registers;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float resolution_scale;
out vec2 shadow_offset;
out vec2 texel;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
    float scale_x = registers.OutputSize.x / 640.0;
    float scale_y = registers.OutputSize.y / 480.0;
    resolution_scale = sqrt(scale_x * scale_y);
    vec2 gravity = vec2(0.0);
    if (registers.shadow_motion > 0.5)
    {
        vec2 base = vec2(registers.shadow_offset_x, registers.shadow_offset_y);
        shadow_offset = ((base + (gravity * registers.shadow_max_offset)) * resolution_scale) * registers.SourceSize.zw;
    }
    else
    {
        shadow_offset = (vec2(registers.shadow_offset_x, registers.shadow_offset_y) * resolution_scale) * registers.SourceSize.zw;
    }
    texel = registers.SourceSize.zw;
}

