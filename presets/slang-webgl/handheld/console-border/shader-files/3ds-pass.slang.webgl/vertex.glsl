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
    float video_scale;
    float border_texture_scale;
    float border_brightness;
    float top_x;
    float top_y;
    float bot_x;
    float bot_y;
    float flip_border_y;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 tex_border;
vec2 middle;

void main()
{
    middle = vec2(0.5);
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    vec2 border_scale = (vec2(3840.0, 2800.0) * params.video_scale) / vec2(params.border_texture_scale);
    vec2 diff = vTexCoord - middle;
    tex_border = middle + ((diff * params.OutputSize.xy) / border_scale);
}

