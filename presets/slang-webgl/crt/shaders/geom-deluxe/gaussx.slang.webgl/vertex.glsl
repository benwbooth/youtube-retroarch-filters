#version 300 es

struct UBO
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    vec4 FinalViewportSize;
    vec4 internal1Size;
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    float phosphor_power;
    float phosphor_amplitude;
    float CRTgamma;
    float width;
    float aspect_x;
    float aspect_y;
    float d;
    float R;
    float angle_x;
    float angle_y;
    float aperture_strength;
    float aperture_brightboost;
    float halation;
    float curvature;
    float cornersize;
    float cornersmooth;
    float overscan_x;
    float overscan_y;
    float monitorgamma;
    float mask_type;
    float SHARPER;
    float scanline_weight;
    float geom_lum;
    float interlace_detect;
    float rasterbloom_smooth;
    float rasterbloom;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 v_texCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 v_coeffs;
vec2 aspect;
vec2 angle;
vec2 overscan;
int mask_picker;
vec4 blurwidth;

void main()
{
    aspect = vec2(params.aspect_x, params.aspect_y);
    angle = vec2(params.angle_x, params.angle_y);
    overscan = vec2(params.overscan_x, params.overscan_y);
    mask_picker = int(params.mask_type);
    blurwidth = vec4(params.width);
    gl_Position = global.MVP * Position;
    v_texCoord = TexCoord;
    float wid = (params.width * global.SourceSize.x) / (320.0 * aspect.x);
    v_coeffs = exp(vec4(1.0, 4.0, 9.0, 16.0) * vec4(((-1.0) / wid) / wid));
}

