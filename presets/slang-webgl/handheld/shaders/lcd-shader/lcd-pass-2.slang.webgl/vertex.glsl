#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    float LCD_to_input_ratio;
    float bg_tint_r;
    float bg_tint_g;
    float bg_tint_b;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
vec3 bg_tint;

void main()
{
    bg_tint = vec3(params.bg_tint_r, params.bg_tint_g, params.bg_tint_b);
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

