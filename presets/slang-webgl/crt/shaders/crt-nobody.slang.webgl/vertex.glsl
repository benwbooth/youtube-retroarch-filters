#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    float CN_VSCANLINES;
    float CN_BEAM_MIN_WIDTH;
    float CN_BEAM_MAX_WIDTH;
    float CN_SCAN_SIZE;
    float CN_BRIGHTBOOST;
    float CN_VIG_TOGGLE;
    float CN_VIG_BASE;
    float CN_VIG_EXP;
    float CN_PHOSPHOR_LAYOUT;
    float CN_MASK_STRENGTH;
    float CN_MONITOR_SUBPIXELS;
    float CN_InputGamma;
    float CN_OutputGamma;
    float CN_MaskGamma;
    float fr_zoom;
    float fr_scale_x;
    float fr_scale_y;
    float fr_center_x;
    float fr_center_y;
    float h_shape;
    float h_radius;
    float h_cornersize;
    float h_cornersmooth;
    float h_overscan_x;
    float h_overscan_y;
    float h_angle_x;
    float h_angle_y;
    float h_curvature;
};

uniform Push params;

layout(location = 0) in vec4 Position;
layout(location = 1) in vec2 TexCoord;
out vec2 vTexCoord;
out vec4 intl_profile;
float pix_sizex;
float scan_sizey;
vec2 fr_center;
vec2 fr_scale;
vec2 mask_size;
vec2 overscan;
float r2;
vec2 max_size;
vec2 aspect;
float cornersize;
float cornersmooth;

vec4 get_interlace_profile()
{
    vec4 int_p = vec4(global.SourceSize.y, global.SourceSize.w, 0.5, 0.0);
    bool _145 = global.SourceSize.y > 288.5;
    bool _152;
    if (_145)
    {
        _152 = global.SourceSize.y < 576.5;
    }
    else
    {
        _152 = _145;
    }
    if (_152)
    {
        float field_offset = mod(float(global.FrameCount), 2.0);
        vec4 _164 = int_p;
        vec2 _166 = _164.xy * vec2(0.5, 2.0);
        int_p.x = _166.x;
        int_p.y = _166.y;
        vec4 _176 = int_p;
        vec2 _178 = _176.zw + (vec2(field_offset - 0.5, field_offset) * 0.5);
        int_p.z = _178.x;
        int_p.w = _178.y;
    }
    return int_p;
}

void main()
{
    pix_sizex = mix(1.11111104488372802734375, params.CN_SCAN_SIZE, params.CN_VSCANLINES);
    scan_sizey = mix(params.CN_SCAN_SIZE, 1.11111104488372802734375, params.CN_VSCANLINES);
    fr_center = vec2(params.fr_center_x, params.fr_center_y) / vec2(100.0);
    fr_scale = (vec2(params.fr_scale_x, params.fr_scale_y) * params.fr_zoom) / vec2(10000.0);
    mask_size = (global.OutputSize.xy * fr_scale) * (1.0 - (0.5 * params.h_curvature));
    overscan = vec2(params.h_overscan_x, params.h_overscan_y) / vec2(100.0);
    r2 = params.h_radius * params.h_radius;
    max_size = vec2(sqrt((r2 - 2.0) / (r2 - 1.0)), 1.0);
    aspect = vec2(1.0, global.OutputSize.y / global.OutputSize.x);
    cornersize = params.h_cornersize * min(aspect.x, aspect.y);
    cornersmooth = params.h_cornersmooth / 100.0;
    gl_Position = global.MVP * Position;
    vec2 diff = (TexCoord * vec2(1.00000095367431640625)) - vec2(0.5);
    vTexCoord = (vec2(0.5) + (diff / fr_scale)) - fr_center;
    vTexCoord = mix(vTexCoord, (vTexCoord * 2.0) - vec2(1.0), vec2(params.h_curvature));
    intl_profile = get_interlace_profile();
}

