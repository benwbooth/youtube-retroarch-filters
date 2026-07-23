#version 300 es

struct UBO
{
    mat4 MVP;
    float ntsc_toggle;
    float curvature;
    float width;
    float height;
    float smoothness;
    float shine;
    float blur_size;
    float dimmer;
    float csize;
    float mask;
    float zoom;
    float mask_strength;
    float SCANLINE_BASE_BRIGHTNESS;
    float SCANLINE_SINE_COMP_A;
    float SCANLINE_SINE_COMP_B;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
int mask_picker;
vec2 omega;

void main()
{
    mask_picker = int(global.mask);
    omega = vec2(3.1415927410125732421875 * params.OutputSize.x, 6.283185482025146484375 * params.SourceSize.y);
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

