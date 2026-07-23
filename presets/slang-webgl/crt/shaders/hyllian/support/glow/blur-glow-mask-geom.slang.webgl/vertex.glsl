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
    float GLOW_ENABLE;
    float GLOW_RADIUS;
    float GLOW_STRENGTH;
    float PRESET_OPTION;
    float DISPLAY_RES;
    float PHOSPHOR_LAYOUT;
    float MASK_STRENGTH;
    float BRIGHTBOOST;
    float MONITOR_SUBPIXELS;
    float VSCANLINES;
    float H_OUTPUT_GAMMA;
    float H_MaskGamma;
    float h_curvature;
    float h_shape;
    float h_radius;
    float h_cornersize;
    float h_cornersmooth;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 mask_profile;
float r2;
vec2 max_size;
vec2 aspect;
float cornersize;
float cornersmooth;
vec2 overscan;

vec2 get_beam_profile()
{
    vec2 bp = vec2(params.PHOSPHOR_LAYOUT, params.MASK_STRENGTH);
    if (params.DISPLAY_RES < 0.5)
    {
        if (params.PRESET_OPTION == 1.0)
        {
            bp = vec2(1.0);
        }
        if (params.PRESET_OPTION == 2.0)
        {
            bp = vec2(2.0, 1.0);
        }
        if (params.PRESET_OPTION == 3.0)
        {
            bp = vec2(11.0, 1.0);
        }
        if (params.PRESET_OPTION == 4.0)
        {
            bp = vec2(11.0, 1.0);
        }
        if (params.PRESET_OPTION == 5.0)
        {
            bp = vec2(7.0, 1.0);
        }
    }
    else
    {
        if (params.PRESET_OPTION == 1.0)
        {
            bp = vec2(2.0, 1.0);
        }
        if (params.PRESET_OPTION == 2.0)
        {
            bp = vec2(4.0, 1.0);
        }
        if (params.PRESET_OPTION == 3.0)
        {
            bp = vec2(14.0, 1.0);
        }
        if (params.PRESET_OPTION == 4.0)
        {
            bp = vec2(14.0, 1.0);
        }
        if (params.PRESET_OPTION == 5.0)
        {
            bp = vec2(9.0, 1.0);
        }
    }
    return bp;
}

void main()
{
    r2 = params.h_radius * params.h_radius;
    max_size = vec2(sqrt((r2 - 2.0) / (r2 - 1.0)), 1.0);
    aspect = vec2(1.0, global.OutputSize.y / global.OutputSize.x);
    cornersize = params.h_cornersize * min(aspect.x, aspect.y);
    cornersmooth = params.h_cornersmooth / 100.0;
    overscan = vec2(1.0099999904632568359375);
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * vec2(1.00010001659393310546875);
    mask_profile = get_beam_profile();
}

