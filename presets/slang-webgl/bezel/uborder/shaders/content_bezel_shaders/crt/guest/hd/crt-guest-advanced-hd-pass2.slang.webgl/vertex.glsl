#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    float warpX;
    float warpY;
    float csize;
    float bsize1;
    float intres;
    float c_shape;
    float barspeed;
    float barintensity;
    float bardir;
    float internal_res;
    float scangamma;
    float sborder;
    float scan_falloff;
    float overscanX;
    float overscanY;
    float bloom_dist;
    float bmask1;
    float hmask1;
    uint Rotation;
    float all_zoom;
    float fr_zoom;
    float fr_aspect_x;
    float fr_aspect_y;
    float fr_center_x;
    float fr_center_y;
    float fr_i_scaling;
    float fr_i_scaling_fac;
    float h_shape;
    float h_radius;
    float h_cornersize;
    float h_cornersmooth;
    float h_overscan_x;
    float h_overscan_y;
    float h_x_tilt;
    float h_y_tilt;
    float h_angle_x;
    float h_angle_y;
    float h_curvature;
};

uniform UBO global;

struct Push
{
    float IOS;
    float brightboost;
    float brightboost1;
    float gsl;
    float scanline1;
    float scanline2;
    float beam_min;
    float beam_max;
    float beam_size;
    float glow;
    float inters;
    float bloom;
    float halation;
    float scans;
    float gamma_c;
    float gamma_c2;
    float no_scanlines;
    float MAXS;
    float tds;
    float clips;
    float ssharp;
    float hiscan;
    float SIGMA_VER;
    float VSHARPNESS;
    float HARNG;
    float HSHARP;
    float S_SHARP;
    float rolling_scan;
};

uniform Push params;

layout(location = 0) in vec4 Position;
layout(location = 1) in vec2 TexCoord;
out vec2 vTexCoord;
out vec2 uv;
float is_rotated;
vec2 fr_center;
float all_zoom;
vec2 OutputRotSize;
vec2 OriginalRotInvSize;
vec2 int_ar;
vec2 rot_ar;
float int_scale_factor;
vec2 int_scale;
vec2 float_scale;
vec2 overscan;
vec2 content_position;
vec2 fr_scale;
float r2;
vec2 aspect;
float cornersize;
float cornersmooth;
vec2 tilt;

vec2 get_rotated_vector(vec2 x, uint rotation)
{
    if (rotation == 0u)
    {
        return x;
    }
    else
    {
        if (rotation == 1u)
        {
            return vec2(-x.y, x.x);
        }
        else
        {
            if (rotation == 2u)
            {
                return -x;
            }
            else
            {
                return vec2(x.y, -x.x);
            }
        }
    }
}

vec2 get_rotated_size(vec2 x, uint rotation)
{
    if ((rotation == 0u) || (rotation == 2u))
    {
        return x;
    }
    else
    {
        return x.yx;
    }
}

void main()
{
    is_rotated = mod(float(global.Rotation), 2.0);
    vec2 param = vec2(global.fr_center_x, global.fr_center_y) / vec2(100.0);
    uint param_1 = global.Rotation;
    fr_center = get_rotated_vector(param, param_1);
    all_zoom = global.all_zoom / 100.0;
    vec2 param_2 = global.OutputSize.xy;
    uint param_3 = global.Rotation;
    OutputRotSize = get_rotated_size(param_2, param_3);
    vec2 param_4 = global.OriginalSize.zw;
    uint param_5 = global.Rotation;
    OriginalRotInvSize = get_rotated_size(param_4, param_5);
    int_ar = vec2(global.fr_aspect_y / global.fr_aspect_x, 1.0);
    rot_ar = mix(int_ar, vec2(1.0) / int_ar.yx, vec2(is_rotated));
    int_scale_factor = max((floor(OutputRotSize.y * OriginalRotInvSize.y) + global.fr_i_scaling_fac) - is_rotated, 1.0);
    int_scale = ((OutputRotSize * OriginalRotInvSize.y) * rot_ar) / vec2(int_scale_factor);
    float_scale = vec2((OutputRotSize.x * global.fr_zoom) * all_zoom) / ((OutputRotSize * 100.0) * rot_ar);
    vec2 param_6 = vec2(global.h_overscan_x, global.h_overscan_y);
    uint param_7 = global.Rotation;
    overscan = vec2(100.0) / get_rotated_size(param_6, param_7);
    vec2 param_8 = vec2(global.h_angle_x, global.h_angle_y);
    uint param_9 = global.Rotation;
    content_position = get_rotated_vector(param_8, param_9) * 2.0;
    vec2 param_10 = mix(float_scale, vec2(1.0) / int_scale, vec2(global.fr_i_scaling));
    uint param_11 = global.Rotation;
    fr_scale = get_rotated_size(param_10, param_11);
    r2 = global.h_radius * global.h_radius;
    aspect = vec2(min(1.0, (OutputRotSize.x * fr_scale.x) / (fr_scale.y * OutputRotSize.y)));
    cornersize = global.h_cornersize * min(aspect.x, aspect.y);
    cornersmooth = global.h_cornersmooth / 100.0;
    vec2 param_12 = vec2(global.h_x_tilt, global.h_y_tilt);
    uint param_13 = global.Rotation;
    tilt = sin(get_rotated_vector(param_12, param_13)) * global.h_radius;
    gl_Position = global.MVP * Position;
    vec2 diff = (TexCoord * vec2(1.00000095367431640625)) - vec2(0.5);
    vTexCoord = (vec2(0.5) + (diff / fr_scale)) - fr_center;
    uv = (vTexCoord * 2.0) - vec2(1.0);
}

