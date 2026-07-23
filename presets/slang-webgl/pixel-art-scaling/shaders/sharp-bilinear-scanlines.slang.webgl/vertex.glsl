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
    float SCANLINE_BASE_BRIGHTNESS;
    float SCANLINE_HORIZONTAL_MODULATION;
    float SCANLINE_VERTICAL_MODULATION;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 omega;
out vec2 precalc_scale;
out vec2 precalc_texel;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    omega = vec2(6.283185482025146484375 * params.SourceSize.x, 6.283185482025146484375 * params.SourceSize.y);
    precalc_scale = max(floor(params.OutputSize.xy / params.SourceSize.xy), vec2(1.0));
    precalc_texel = vTexCoord * params.SourceSize.xy;
}

