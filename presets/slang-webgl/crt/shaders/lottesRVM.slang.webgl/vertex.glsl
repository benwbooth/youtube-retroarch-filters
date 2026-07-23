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
    float RVM_MODE_param;
    float RVM_WARP_param;
    float INPUT_BLUR_param;
    float RVM_DARK_param;
    float RVM_SCAN_DIV_param;
    float RVM_SCAN_MAX_param;
    float RETROTUBE_FIELD_10_RVM_linear_in;
    float RETROTUBE_FIELD_11_RVM_linear;
    float RVM_mask_mode_param;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

