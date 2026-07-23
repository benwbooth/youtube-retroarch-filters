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
};

uniform Push registers;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 texel;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    texel = registers.SourceSize.zw;
}

