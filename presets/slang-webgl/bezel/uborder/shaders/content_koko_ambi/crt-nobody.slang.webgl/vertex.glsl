#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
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
    float bz_shine_enable;
    float bz_shine;
    float bz_shine_size;
    float bz_ambient_enable;
    float bz_ambient;
    float bz_ambient_size;
    float bz_blur_iter;
    float bz_ref_str;
    float bz_lights;
    float bz_outer_transparent;
    float bz_transparent;
    float bz_inner_bezel_x;
    float bz_inner_bezel_y;
    float bz_middle_bezel_x;
    float bz_middle_bezel_y;
    float bz_outer_bezel_x;
    float bz_outer_bezel_y;
    float bz_outer_curve;
    float bz_curve_radius;
    float bz_inner_curve;
    float bz_in_curve_radius;
    float bz_ref_dist;
    float bz_radius;
    float bz_center_x;
    float bz_center_y;
    float bz_red;
    float bz_green;
    float bz_blue;
    float bz_ang;
    float bz_pos;
    float border_scale;
    float border_center_x;
    float border_center_y;
    float border_mirror_y;
    float border_allow_rot;
    float ub_border_top;
    float border_alpha;
    float black_baoc;
    float border_weight;
    float border_dimming;
    float layer2_dimming;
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
};

uniform Push params;

layout(location = 0) in vec4 Position;
layout(location = 1) in vec2 TexCoord;
out vec2 vTexCoord;
out vec2 uv;
out vec2 bezel_uv;
out vec4 intl_profile;
out vec2 border_uv;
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
float bz_curv_rad;
float rz;
float bz_in_curv_rad;
float rz_in;
vec2 bz_center;
float shine_size;
float amb_size;
vec2 shine_position;
vec2 bz_shadow;
vec3 BZ_COLOR;
vec2 INN_BZ;
vec2 MID_BZ;
vec2 OUT_BZ;
float cyl_shape;
float mb_aspect;
vec2 border_pos;
float pix_sizex;
float scan_sizey;
vec2 mask_size;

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

vec4 get_interlace_profile()
{
    vec4 int_p = vec4(global.SourceSize.y, global.SourceSize.w, 0.5, 0.0);
    bool _534 = global.SourceSize.y > 288.5;
    bool _541;
    if (_534)
    {
        _541 = global.SourceSize.y < 576.5;
    }
    else
    {
        _541 = _534;
    }
    if (_541)
    {
        float field_offset = mod(float(global.FrameCount), 2.0);
        vec4 _551 = int_p;
        vec2 _553 = _551.xy * vec2(0.5, 2.0);
        int_p.x = _553.x;
        int_p.y = _553.y;
        vec4 _563 = int_p;
        vec2 _565 = _563.zw + (vec2(field_offset - 0.5, field_offset) * 0.5);
        int_p.z = _565.x;
        int_p.w = _565.y;
    }
    return int_p;
}

vec2 get_unrotated_coords(vec2 x, uint rotation)
{
    if (rotation == 0u)
    {
        return x;
    }
    else
    {
        if (rotation == 1u)
        {
            return vec2(x.y, 1.0 - x.x);
        }
        else
        {
            if (rotation == 2u)
            {
                return vec2(1.0) - x;
            }
            else
            {
                return vec2(1.0 - x.y, x.x);
            }
        }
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
    bz_curv_rad = clamp(global.h_radius + global.bz_curve_radius, 1.7999999523162841796875, 10.0);
    rz = bz_curv_rad * bz_curv_rad;
    bz_in_curv_rad = clamp(global.h_radius + global.bz_in_curve_radius, 1.7999999523162841796875, 10.0);
    rz_in = bz_in_curv_rad * bz_in_curv_rad;
    vec2 param_14 = vec2(global.bz_center_x, global.bz_center_y) / vec2(100.0);
    uint param_15 = global.Rotation;
    bz_center = get_rotated_vector(param_14, param_15);
    shine_size = 1.0 - global.bz_shine_size;
    amb_size = 1.0 - global.bz_ambient_size;
    vec2 param_16 = vec2(0.0, 1.0);
    uint param_17 = global.Rotation;
    shine_position = get_rotated_vector(param_16, param_17);
    vec2 param_18 = vec2(0.0, -0.0599999986588954925537109375);
    uint param_19 = global.Rotation;
    bz_shadow = get_rotated_vector(param_18, param_19);
    BZ_COLOR = vec3(global.bz_red, global.bz_green, global.bz_blue) / vec3(255.0);
    vec2 param_20 = vec2(global.bz_inner_bezel_x, global.bz_inner_bezel_y);
    uint param_21 = global.Rotation;
    INN_BZ = get_rotated_size(param_20, param_21) + vec2(1.0);
    vec2 param_22 = vec2(global.bz_middle_bezel_x, global.bz_middle_bezel_y);
    uint param_23 = global.Rotation;
    MID_BZ = get_rotated_size(param_22, param_23) + INN_BZ;
    vec2 param_24 = vec2(global.bz_outer_bezel_x, global.bz_outer_bezel_y);
    uint param_25 = global.Rotation;
    OUT_BZ = get_rotated_size(param_24, param_25) + MID_BZ;
    cyl_shape = ((1.0 - global.bz_outer_curve) * global.h_shape) * global.h_curvature;
    mb_aspect = (MID_BZ.y - INN_BZ.y) / (MID_BZ.x - INN_BZ.x);
    border_pos = vec2(global.border_center_x, global.border_center_y);
    pix_sizex = mix(1.11111104488372802734375, params.CN_SCAN_SIZE, params.CN_VSCANLINES);
    scan_sizey = mix(params.CN_SCAN_SIZE, 1.11111104488372802734375, params.CN_VSCANLINES);
    mask_size = (global.OutputSize.xy * fr_scale) * (1.0 - (0.5 * global.h_curvature));
    gl_Position = global.MVP * Position;
    vec2 diff = (TexCoord * vec2(1.00000095367431640625)) - vec2(0.5);
    vTexCoord = (vec2(0.5) + (diff / fr_scale)) - fr_center;
    uv = (vTexCoord * 2.0) - vec2(1.0);
    bezel_uv = uv - (bz_center * 2.0);
    intl_profile = get_interlace_profile();
    vec2 param_26 = TexCoord;
    uint param_27 = global.Rotation;
    vec2 param_28 = get_unrotated_coords(param_26, param_27);
    uint param_29 = uint(int(global.border_allow_rot));
    border_uv = get_unrotated_coords(param_28, param_29);
    border_uv.y = mix(border_uv.y, 1.0 - border_uv.y, global.border_mirror_y);
    border_uv = vec2(0.5) + (((border_uv - vec2(0.5)) - border_pos) / vec2(global.border_scale * all_zoom));
    border_uv *= vec2(1.00000095367431640625);
}

