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
    float ntsc_scale;
    float ntsc_phase;
    float auto_res;
    float ntsc_ring;
    float ntsc_cscale;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord - vec2((0.25 * params.OriginalSize.z) / 4.0, 0.0);
}

