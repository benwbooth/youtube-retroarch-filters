#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 OutputSize;
    vec4 SourceSize;
    vec4 OriginalSize;
    float border_texture_scale;
    float border_brightness;
};

uniform Push params;

layout(location = 0) in vec4 Position;
layout(location = 1) in vec2 TexCoord;
out vec2 vTexCoord;
out vec2 tex_border;
vec2 middle;
vec2 screen_ratio;
vec2 border_scale;

void main()
{
    middle = vec2(0.5);
    screen_ratio = params.OutputSize.xy * params.SourceSize.zw;
    border_scale = (vec2(3200.0, 1600.0) * (params.SourceSize.y / params.OriginalSize.y)) / vec2(params.border_texture_scale);
    gl_Position = global.MVP * Position;
    vec2 diff = TexCoord - middle;
    vTexCoord = middle + (diff * screen_ratio);
    tex_border = middle + ((diff * params.OutputSize.xy) / border_scale);
}

