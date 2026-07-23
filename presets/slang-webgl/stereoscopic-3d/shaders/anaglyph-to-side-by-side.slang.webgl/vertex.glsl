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
    float eye_sep;
    float y_loc;
    float BOTH;
    float ana_zoom;
    float WIDTH;
    float HEIGHT;
    float palette;
    float warp_enable;
    float warpX;
    float warpY;
    float anaglyph_selector;
    float eye_swap;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = (((((TexCoord * 1.000010013580322265625) - vec2(0.5)) * params.ana_zoom) + vec2(0.5)) * vec2(params.WIDTH, params.HEIGHT)) - vec2(params.BOTH, 0.0);
}

