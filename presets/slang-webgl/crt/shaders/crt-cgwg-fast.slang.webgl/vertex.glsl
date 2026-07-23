#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    float CRTCGWG_GAMMA;
};

uniform Push param;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 c01;
out vec2 c11;
out vec2 c21;
out vec2 c31;
out vec2 c02;
out vec2 c12;
out vec2 c22;
out vec2 c32;
out float mod_factor;
out vec2 ratio_scale;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    vec2 delta = global.SourceSize.zw;
    float dx = delta.x;
    float dy = delta.y;
    c01 = vTexCoord + vec2(-dx, 0.0);
    c11 = vTexCoord + vec2(0.0);
    c21 = vTexCoord + vec2(dx, 0.0);
    c31 = vTexCoord + vec2(2.0 * dx, 0.0);
    c02 = vTexCoord + vec2(-dx, dy);
    c12 = vTexCoord + vec2(0.0, dy);
    c22 = vTexCoord + vec2(dx, dy);
    c32 = vTexCoord + vec2(2.0 * dx, dy);
    mod_factor = vTexCoord.x * global.OutputSize.x;
    ratio_scale = vTexCoord * global.SourceSize.xy;
}

