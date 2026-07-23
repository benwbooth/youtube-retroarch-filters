#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    uint Rotation;
    highp float all_zoom;
    highp float fr_zoom;
    highp float fr_aspect_x;
    highp float fr_aspect_y;
    highp float fr_center_x;
    highp float fr_center_y;
    highp float fr_i_scaling;
    highp float fr_i_scaling_fac;
    highp float h_shape;
    highp float h_radius;
    highp float h_cornersize;
    highp float h_cornersmooth;
    highp float h_overscan_x;
    highp float h_overscan_y;
    highp float h_x_tilt;
    highp float h_y_tilt;
    highp float h_angle_x;
    highp float h_angle_y;
    highp float h_curvature;
    highp float bz_shine_enable;
    highp float bz_shine;
    highp float bz_shine_size;
    highp float bz_ambient_enable;
    highp float bz_ambient;
    highp float bz_ambient_size;
    highp float bz_blur_iter;
    highp float bz_ref_str;
    highp float bz_lights;
    highp float bz_outer_transparent;
    highp float bz_transparent;
    highp float bz_inner_bezel_x;
    highp float bz_inner_bezel_y;
    highp float bz_middle_bezel_x;
    highp float bz_middle_bezel_y;
    highp float bz_outer_bezel_x;
    highp float bz_outer_bezel_y;
    highp float bz_outer_curve;
    highp float bz_curve_radius;
    highp float bz_inner_curve;
    highp float bz_in_curve_radius;
    highp float bz_ref_dist;
    highp float bz_radius;
    highp float bz_center_x;
    highp float bz_center_y;
    highp float bz_red;
    highp float bz_green;
    highp float bz_blue;
    highp float bz_ang;
    highp float bz_pos;
    highp float border_scale;
    highp float border_center_x;
    highp float border_center_y;
    highp float border_mirror_y;
    highp float border_allow_rot;
    highp float ub_border_top;
    highp float border_alpha;
    highp float black_baoc;
    highp float border_weight;
    highp float border_dimming;
    highp float layer2_dimming;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float SHARPNESS_IMAGE;
    highp float SHARPNESS_EDGES;
    highp float GLOW_WIDTH;
    highp float GLOW_HEIGHT;
    highp float GLOW_HALATION;
    highp float GLOW_DIFFUSION;
    highp float MASK_COLORS;
    highp float MASK_STRENGTH;
    highp float MASK_SIZE;
    highp float SCANLINE_SIZE_MIN;
    highp float SCANLINE_SIZE_MAX;
    highp float SCANLINE_SHAPE;
    highp float SCANLINE_OFFSET;
    highp float GAMMA_INPUT;
    highp float GAMMA_OUTPUT;
    highp float BRIGHTNESS;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D BORDER;
uniform highp sampler2D LAYER2;
uniform highp sampler2D ambi_temporal_pass;

in highp vec2 vTexCoord;
in highp vec2 uv;
in highp vec2 bezel_uv;
in highp vec2 border_uv;
layout(location = 0) out highp vec4 FragColor;
highp float is_rotated;
highp vec2 fr_center;
highp float all_zoom;
highp vec2 OutputRotSize;
highp vec2 OriginalRotInvSize;
highp vec2 int_ar;
highp vec2 rot_ar;
highp float int_scale_factor;
highp vec2 int_scale;
highp vec2 float_scale;
highp vec2 overscan;
highp vec2 content_position;
highp vec2 fr_scale;
highp float r2;
highp vec2 aspect;
highp float cornersize;
highp float cornersmooth;
highp vec2 tilt;
highp float bz_curv_rad;
highp float rz;
highp float bz_in_curv_rad;
highp float rz_in;
highp vec2 bz_center;
highp float shine_size;
highp float amb_size;
highp vec2 shine_position;
highp vec2 bz_shadow;
highp vec3 BZ_COLOR;
highp vec2 INN_BZ;
highp vec2 MID_BZ;
highp vec2 OUT_BZ;
highp float cyl_shape;
highp float mb_aspect;
highp vec2 border_pos;

highp vec2 get_rotated_vector(highp vec2 x, uint rotation)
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

highp vec2 get_rotated_size(highp vec2 x, uint rotation)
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

highp vec2 h_warp(inout highp vec2 uv_1, highp float r, highp vec2 tilt_1)
{
    highp vec2 uvt = uv_1 + tilt_1;
    highp vec2 max_size = vec2(sqrt((r - 2.0) / (r - 1.0)), 1.0);
    highp vec2 cylinder = max_size * sqrt((r - (uvt.x * uvt.x)) / (r - ((2.0 * uvt.x) * uvt.x)));
    highp float sphere = sqrt((r - 1.0) / (r - dot(uvt, uvt)));
    uv_1 *= mix(vec2(sphere), cylinder, vec2(global.h_shape));
    return uv_1;
}

highp vec2 fsmoothstep(highp vec2 a, highp vec2 b, highp vec2 x)
{
    return clamp((x * (vec2(1.0) / (b - a))) - (a / (b - a)), vec2(0.0), vec2(1.0));
}

highp vec2 RoundedRectVec(highp vec4 uv_1, highp vec4 size, inout highp vec2 radius, highp vec2 blur)
{
    radius *= min(size.xz, size.yw);
    highp vec4 d = abs(uv_1) - (size - radius.xxyy);
    highp vec4 d4 = max(d, vec4(0.0));
    highp vec2 shape = (vec2(length(d4.xy), length(d4.zw)) + min(max(d.xz, d.yw), vec2(0.0))) - radius;
    highp vec2 param = -blur;
    highp vec2 param_1 = blur;
    highp vec2 param_2 = shape;
    return fsmoothstep(param, param_1, param_2);
}

highp float fsmoothstep(highp float a, highp float b, highp float x)
{
    return clamp((x * (1.0 / (b - a))) - (a / (b - a)), 0.0, 1.0);
}

highp float h_corner(highp vec2 uv_1)
{
    highp vec2 d = abs(((uv_1 * 2.0) - vec2(1.0)) * aspect) - (aspect - vec2(cornersize));
    highp float borderline = (length(max(d, vec2(0.0))) + min(max(d.x, d.y), 0.0)) - cornersize;
    highp float param = cornersmooth;
    highp float param_1 = -cornersmooth;
    highp float param_2 = borderline;
    return fsmoothstep(param, param_1, param_2);
}

highp mat3 get_color_matrix(highp sampler2D tex, highp vec2 co, highp vec2 dx)
{
    return mat3(vec3(pow(texture(tex, co - dx).xyz, vec3(params.GAMMA_INPUT))), vec3(pow(texture(tex, co).xyz, vec3(params.GAMMA_INPUT))), vec3(pow(texture(tex, co + dx).xyz, vec3(params.GAMMA_INPUT))));
}

highp vec3 blur(highp mat3 m, highp float dist, highp float rad)
{
    highp vec3 x = vec3(dist - 1.0, dist, dist + 1.0) / vec3(rad);
    highp vec3 w = exp2((x * x) * (-1.0));
    return (((m[0] * w.x) + (m[1] * w.y)) + (m[2] * w.z)) / vec3((w.x + w.y) + w.z);
}

highp vec3 filter_gaussian(highp sampler2D tex, highp vec2 co, highp vec2 tex_size)
{
    highp vec2 dx = vec2(1.0 / tex_size.x, 0.0);
    highp vec2 dy = vec2(0.0, 1.0 / tex_size.y);
    highp vec2 pix_co = co * tex_size;
    highp vec2 tex_co = (floor(pix_co) + vec2(0.5)) / tex_size;
    highp vec2 dist = (fract(pix_co) - vec2(0.5)) * (-1.0);
    highp vec2 param = tex_co - dy;
    highp vec2 param_1 = dx;
    highp mat3 line0 = get_color_matrix(tex, param, param_1);
    highp vec2 param_2 = tex_co;
    highp vec2 param_3 = dx;
    highp mat3 line1 = get_color_matrix(tex, param_2, param_3);
    highp vec2 param_4 = tex_co + dy;
    highp vec2 param_5 = dx;
    highp mat3 line2 = get_color_matrix(tex, param_4, param_5);
    highp mat3 param_6 = line0;
    highp float param_7 = dist.x;
    highp float param_8 = params.GLOW_WIDTH;
    highp mat3 param_9 = line1;
    highp float param_10 = dist.x;
    highp float param_11 = params.GLOW_WIDTH;
    highp mat3 param_12 = line2;
    highp float param_13 = dist.x;
    highp float param_14 = params.GLOW_WIDTH;
    highp mat3 column = mat3(vec3(blur(param_6, param_7, param_8)), vec3(blur(param_9, param_10, param_11)), vec3(blur(param_12, param_13, param_14)));
    highp mat3 param_15 = column;
    highp float param_16 = dist.y;
    highp float param_17 = params.GLOW_HEIGHT;
    return blur(param_15, param_16, param_17);
}

highp vec3 filter_lanczos(highp sampler2D tex, highp vec2 co, inout highp vec2 tex_size, highp float sharp)
{
    tex_size.x *= sharp;
    highp vec2 dx = vec2(1.0 / tex_size.x, 0.0);
    highp vec2 pix_co = (co * tex_size) - vec2(0.5, 0.0);
    highp vec2 tex_co = (floor(pix_co) + vec2(0.5, 0.001000000047497451305389404296875)) / tex_size;
    highp vec2 dist = fract(pix_co);
    highp vec4 coef = vec4(dist.x + 1.0, dist.x, dist.x - 1.0, dist.x - 2.0) * 3.1415927410125732421875;
    coef = max(abs(coef), vec4(9.9999997473787516355514526367188e-06));
    coef = ((sin(coef) * 2.0) * sin(coef / vec4(2.0))) / (coef * coef);
    coef /= vec4(dot(coef, vec4(1.0)));
    highp vec4 col1 = vec4(pow(texture(tex, tex_co).xyz, vec3(params.GAMMA_INPUT)), 1.0);
    highp vec4 col2 = vec4(pow(texture(tex, tex_co + dx).xyz, vec3(params.GAMMA_INPUT)), 1.0);
    return (mat4(vec4(col1), vec4(col1), vec4(col2), vec4(col2)) * coef).xyz;
}

highp vec3 get_scanline_weight(highp float x, highp vec3 col)
{
    highp vec3 beam = mix(vec3(params.SCANLINE_SIZE_MIN), vec3(params.SCANLINE_SIZE_MAX), pow(col, vec3(1.0 / params.SCANLINE_SHAPE)));
    highp vec3 x_mul = vec3(2.0) / beam;
    highp vec3 x_offset = x_mul * 0.5;
    return smoothstep(vec3(0.0), vec3(1.0), vec3(1.0) - abs((x_mul * x) - x_offset)) * x_offset;
}

highp vec3 get_mask_weight(highp float x)
{
    highp float i = mod(floor(((x * params.OutputSize.x) * params.SourceSize.x) / (params.SourceSize.x * params.MASK_SIZE)), params.MASK_COLORS);
    if (i == 0.0)
    {
        return mix(vec3(1.0, 0.0, 1.0), vec3(1.0, 0.0, 0.0), vec3(params.MASK_COLORS - 2.0));
    }
    else
    {
        if (i == 1.0)
        {
            return vec3(0.0, 1.0, 0.0);
        }
        else
        {
            return vec3(0.0, 0.0, 1.0);
        }
    }
}

highp vec3 get_content(highp vec2 vTex, highp vec2 uv_1)
{
    highp float scale = floor(params.OutputSize.y * params.SourceSize.w);
    highp float offset = (1.0 / scale) * 0.5;
    if (mod(scale, 2.0) != 0.0)
    {
        offset = 0.0;
    }
    highp vec2 co = ((vTex * params.SourceSize.xy) - vec2(0.0, offset * params.SCANLINE_OFFSET)) * params.SourceSize.zw;
    highp vec2 param = co;
    highp vec2 param_1 = params.SourceSize.xy;
    highp vec3 col_glow = filter_gaussian(Source, param, param_1);
    highp vec2 param_2 = co;
    highp vec2 param_3 = params.SourceSize.xy;
    highp float param_4 = params.SHARPNESS_IMAGE;
    highp vec3 _1257 = filter_lanczos(Source, param_2, param_3, param_4);
    highp vec3 col_soft = _1257;
    highp vec2 param_5 = co;
    highp vec2 param_6 = params.SourceSize.xy;
    highp float param_7 = params.SHARPNESS_EDGES;
    highp vec3 _1268 = filter_lanczos(Source, param_5, param_6, param_7);
    highp vec3 col_sharp = _1268;
    highp vec3 col = sqrt(col_sharp * col_soft);
    highp float param_8 = fract(co.y * params.SourceSize.y);
    highp vec3 param_9 = col_soft;
    col *= get_scanline_weight(param_8, param_9);
    col_glow = clamp(col_glow - col, vec3(0.0), vec3(1.0));
    col += ((col_glow * col_glow) * params.GLOW_HALATION);
    highp float param_10 = vTexCoord.x;
    col = mix(col, (col * get_mask_weight(param_10)) * params.MASK_COLORS, vec3(params.MASK_STRENGTH));
    col += (col_glow * params.GLOW_DIFFUSION);
    col = pow(col * params.BRIGHTNESS, vec3(1.0 / params.GAMMA_OUTPUT));
    return col;
}

highp float RoundedRect(highp vec2 uv_1, highp vec2 size, inout highp float radius, highp vec2 blur_1)
{
    radius *= min(size.x, size.y);
    highp vec2 d = abs(uv_1) - (size - vec2(radius));
    highp float shape = (length(max(d, vec2(0.0))) + min(max(d.x, d.y), 0.0)) - radius;
    highp float param = -blur_1.x;
    highp float param_1 = blur_1.y;
    highp float param_2 = shape;
    return fsmoothstep(param, param_1, param_2);
}

highp vec2 ReflectionCoords(highp vec2 uv_1, highp float r)
{
    highp vec2 size = vec2(1.0 - r);
    highp vec2 maxs = uv_1 - max(vec2(0.0), (uv_1 - size) * 2.0);
    highp vec2 mins = uv_1 - min(vec2(0.0), (uv_1 + size) * 2.0);
    highp float _695;
    if (uv_1.x >= 0.0)
    {
        _695 = maxs.x;
    }
    else
    {
        _695 = mins.x;
    }
    highp vec2 ref_coord;
    ref_coord.x = _695;
    highp float _708;
    if (uv_1.y >= 0.0)
    {
        _708 = maxs.y;
    }
    else
    {
        _708 = mins.y;
    }
    ref_coord.y = _708;
    return (ref_coord * 0.5) + vec2(0.5);
}

highp float rand(highp vec2 co)
{
    return fract(sin(dot(co, vec2(12.98980045318603515625, 78.233001708984375))) * 43758.546875);
}

void main()
{
    is_rotated = mod(float(global.Rotation), 2.0);
    highp vec2 param = vec2(global.fr_center_x, global.fr_center_y) / vec2(100.0);
    uint param_1 = global.Rotation;
    fr_center = get_rotated_vector(param, param_1);
    all_zoom = global.all_zoom / 100.0;
    highp vec2 param_2 = params.OutputSize.xy;
    uint param_3 = global.Rotation;
    OutputRotSize = get_rotated_size(param_2, param_3);
    highp vec2 param_4 = params.OriginalSize.zw;
    uint param_5 = global.Rotation;
    OriginalRotInvSize = get_rotated_size(param_4, param_5);
    int_ar = vec2(global.fr_aspect_y / global.fr_aspect_x, 1.0);
    rot_ar = mix(int_ar, vec2(1.0) / int_ar.yx, vec2(is_rotated));
    int_scale_factor = max((floor(OutputRotSize.y * OriginalRotInvSize.y) + global.fr_i_scaling_fac) - is_rotated, 1.0);
    int_scale = ((OutputRotSize * OriginalRotInvSize.y) * rot_ar) / vec2(int_scale_factor);
    float_scale = vec2((OutputRotSize.x * global.fr_zoom) * all_zoom) / ((OutputRotSize * 100.0) * rot_ar);
    highp vec2 param_6 = vec2(global.h_overscan_x, global.h_overscan_y);
    uint param_7 = global.Rotation;
    overscan = vec2(100.0) / get_rotated_size(param_6, param_7);
    highp vec2 param_8 = vec2(global.h_angle_x, global.h_angle_y);
    uint param_9 = global.Rotation;
    content_position = get_rotated_vector(param_8, param_9) * 2.0;
    highp vec2 param_10 = mix(float_scale, vec2(1.0) / int_scale, vec2(global.fr_i_scaling));
    uint param_11 = global.Rotation;
    fr_scale = get_rotated_size(param_10, param_11);
    r2 = global.h_radius * global.h_radius;
    aspect = vec2(min(1.0, (OutputRotSize.x * fr_scale.x) / (fr_scale.y * OutputRotSize.y)));
    cornersize = global.h_cornersize * min(aspect.x, aspect.y);
    cornersmooth = global.h_cornersmooth / 100.0;
    highp vec2 param_12 = vec2(global.h_x_tilt, global.h_y_tilt);
    uint param_13 = global.Rotation;
    tilt = sin(get_rotated_vector(param_12, param_13)) * global.h_radius;
    bz_curv_rad = clamp(global.h_radius + global.bz_curve_radius, 1.7999999523162841796875, 10.0);
    rz = bz_curv_rad * bz_curv_rad;
    bz_in_curv_rad = clamp(global.h_radius + global.bz_in_curve_radius, 1.7999999523162841796875, 10.0);
    rz_in = bz_in_curv_rad * bz_in_curv_rad;
    highp vec2 param_14 = vec2(global.bz_center_x, global.bz_center_y) / vec2(100.0);
    uint param_15 = global.Rotation;
    bz_center = get_rotated_vector(param_14, param_15);
    shine_size = 1.0 - global.bz_shine_size;
    amb_size = 1.0 - global.bz_ambient_size;
    highp vec2 param_16 = vec2(0.0, 1.0);
    uint param_17 = global.Rotation;
    shine_position = get_rotated_vector(param_16, param_17);
    highp vec2 param_18 = vec2(0.0, -0.0599999986588954925537109375);
    uint param_19 = global.Rotation;
    bz_shadow = get_rotated_vector(param_18, param_19);
    BZ_COLOR = vec3(global.bz_red, global.bz_green, global.bz_blue) / vec3(255.0);
    highp vec2 param_20 = vec2(global.bz_inner_bezel_x, global.bz_inner_bezel_y);
    uint param_21 = global.Rotation;
    INN_BZ = get_rotated_size(param_20, param_21) + vec2(1.0);
    highp vec2 param_22 = vec2(global.bz_middle_bezel_x, global.bz_middle_bezel_y);
    uint param_23 = global.Rotation;
    MID_BZ = get_rotated_size(param_22, param_23) + INN_BZ;
    highp vec2 param_24 = vec2(global.bz_outer_bezel_x, global.bz_outer_bezel_y);
    uint param_25 = global.Rotation;
    OUT_BZ = get_rotated_size(param_24, param_25) + MID_BZ;
    cyl_shape = ((1.0 - global.bz_outer_curve) * global.h_shape) * global.h_curvature;
    mb_aspect = (MID_BZ.y - INN_BZ.y) / (MID_BZ.x - INN_BZ.x);
    border_pos = vec2(global.border_center_x, global.border_center_y);
    highp vec2 param_26 = uv;
    highp float param_27 = r2;
    highp vec2 param_28 = tilt;
    highp vec2 _1344 = h_warp(param_26, param_27, param_28);
    highp vec2 uvFC = mix(uv, _1344, vec2(global.h_curvature));
    highp vec2 param_29 = uv;
    highp float param_30 = rz_in;
    highp vec2 param_31 = vec2(0.0);
    highp vec2 _1356 = h_warp(param_29, param_30, param_31);
    highp vec2 uvIB = mix(uv, _1356, vec2(global.bz_inner_curve));
    highp vec2 param_32 = bezel_uv;
    highp float param_33 = rz;
    highp vec2 param_34 = vec2(0.0);
    highp vec2 _1370 = h_warp(param_32, param_33, param_34);
    highp vec2 uvMB = mix(bezel_uv, _1370, vec2(global.bz_outer_curve));
    highp vec2 uvOB = bezel_uv;
    uvFC = (uvFC * overscan) - content_position;
    highp vec4 param_35 = vec4(uvMB, uvOB);
    highp vec4 param_36 = vec4(MID_BZ, OUT_BZ);
    highp vec2 param_37 = vec2(global.bz_radius);
    highp vec2 param_38 = vec2(0.0040000001899898052215576171875, -0.0040000001899898052215576171875);
    highp vec2 _1408 = RoundedRectVec(param_35, param_36, param_37, param_38);
    highp vec2 area_out = _1408;
    highp vec2 b_uv = border_uv;
    highp vec4 border = texture(BORDER, b_uv);
    highp vec4 layer2 = texture(LAYER2, b_uv);
    if (global.bz_lights < 0.5)
    {
        highp vec4 _1431 = layer2;
        highp vec3 _1433 = _1431.xyz * global.layer2_dimming;
        layer2.x = _1433.x;
        layer2.y = _1433.y;
        layer2.z = _1433.z;
        highp vec4 _1443 = border;
        highp vec3 _1445 = _1443.xyz * global.border_dimming;
        border.x = _1445.x;
        border.y = _1445.y;
        border.z = _1445.z;
    }
    highp vec4 _1452 = border;
    highp vec3 _1459 = mix(_1452.xyz, layer2.xyz, vec3(layer2.w));
    border.x = _1459.x;
    border.y = _1459.y;
    border.z = _1459.z;
    highp vec3 ambi = texture(ambi_temporal_pass, b_uv).xyz;
    highp vec4 _1472 = border;
    highp vec3 _1480 = _1472.xyz * (ambi + vec3(global.border_weight));
    border.x = _1480.x;
    border.y = _1480.y;
    border.z = _1480.z;
    if (area_out.y < 1.0)
    {
        FragColor = vec4(border.xyz, 1.0);
        return;
    }
    highp vec2 fcTex = (uvFC * 0.5) + vec2(0.5);
    highp vec2 param_39 = fcTex;
    highp float cval = h_corner(param_39) * step(0.0, fract(fcTex.y));
    highp vec2 param_40 = fcTex;
    highp vec2 param_41 = uv;
    highp vec3 content = get_content(param_40, param_41) * vec3(cval);
    highp vec4 param_42 = vec4(uvIB, uvMB);
    highp vec4 param_43 = vec4(INN_BZ, MID_BZ);
    highp vec2 param_44 = vec2(global.bz_radius);
    highp vec2 param_45 = vec2(0.0040000001899898052215576171875, -0.0040000001899898052215576171875);
    highp vec2 _1546 = RoundedRectVec(param_42, param_43, param_44, param_45);
    highp vec2 area_inn = _1546;
    content = mix(content, mix(content, border.xyz, vec3(border.w)), vec3(global.ub_border_top));
    highp float ambient = global.bz_ambient;
    highp float ambient_out = (1.0 * global.bz_ambient) + (0.5 * global.bz_ambient_size);
    highp vec3 shine_content = vec3(0.0);
    highp vec3 ambient_content = vec3(0.0);
    if (global.bz_lights == 1.0)
    {
        highp vec4 param_46 = vec4(uvIB + bz_shadow, uvIB);
        highp vec4 param_47 = INN_BZ.xyxy;
        highp vec2 param_48 = vec2(global.bz_radius);
        highp vec2 param_49 = vec2(-0.00200000009499490261077880859375, -0.0040000001899898052215576171875);
        highp vec2 _1601 = RoundedRectVec(param_46, param_47, param_48, param_49);
        highp vec2 rct = _1601;
        shine_content += vec3(max(0.0, global.bz_shine - (shine_size * length(uvIB + shine_position))) * rct.x);
        ambient_content += vec3(max(0.0, ambient - (amb_size * length(uvIB))) * rct.y);
    }
    else
    {
        highp vec2 param_50 = uvIB;
        highp vec2 param_51 = INN_BZ;
        highp float param_52 = global.bz_radius;
        highp vec2 param_53 = vec2(-0.0040000001899898052215576171875);
        highp float _1649 = RoundedRect(param_50, param_51, param_52, param_53);
        ambient_content += vec3(max(0.0, ambient - (amb_size * length(uvIB))) * _1649);
    }
    highp vec3 frame_content = content + ((ambient_content * global.bz_ambient_enable) + (shine_content * global.bz_shine_enable));
    highp vec3 content_emphasis = clamp(((border.xyz * border.w) * global.border_alpha) + frame_content, vec3(0.0), vec3(1.0));
    highp vec3 baoc = mix(frame_content, border.xyz, vec3(global.border_alpha));
    frame_content = mix(baoc, content_emphasis, vec3(global.black_baoc));
    highp float bezel_inner_area = area_inn.x * area_inn.y;
    highp float bezel_outer_area = area_out.x * area_out.y;
    highp vec3 bezels = vec3(0.0);
    highp vec2 param_54 = uvIB;
    highp float param_55 = global.bz_ref_dist;
    highp vec2 uvR = ReflectionCoords(param_54, param_55);
    highp vec3 Blur = vec3(0.0);
    for (int i = 0; float(i) < clamp(global.bz_blur_iter, 5.0, 32.0); i++)
    {
        highp vec2 param_56 = uvR + vec2(float(i));
        highp vec2 param_57 = (uvR + vec2(float(i))) + vec2(0.0062500000931322574615478515625);
        Blur += texture(Source, uvR + ((vec2(rand(param_56), rand(param_57)) - vec2(0.5)) * 0.0199999995529651641845703125)).xyz;
    }
    Blur /= vec3(global.bz_blur_iter);
    Blur = sqrt(Blur);
    highp float param_58 = 0.800000011920928955078125;
    highp float param_59 = 1.0;
    highp float param_60 = abs(uvFC.x);
    highp float param_61 = 0.800000011920928955078125;
    highp float param_62 = 1.0;
    highp float param_63 = abs(uvFC.y);
    Blur *= ((1.0 - (fsmoothstep(param_58, param_59, param_60) * fsmoothstep(param_61, param_62, param_63))) * global.bz_ref_str);
    highp vec2 IB = abs(uvIB);
    IB = vec2(IB.x * mb_aspect, (IB.y - MID_BZ.y) + (mb_aspect * MID_BZ.x));
    highp float param_64 = -global.bz_radius;
    highp float param_65 = global.bz_radius;
    highp float param_66 = IB.y - mix(IB.x, (global.bz_ang * IB.x) + global.bz_pos, cyl_shape);
    highp float corner = fsmoothstep(param_64, param_65, param_66);
    BZ_COLOR *= (ambi + vec3(global.border_weight));
    ambient_out *= (1.0 + (0.0500000007450580596923828125 * dot(ambi, vec3(1.0))));
    if (global.bz_transparent > 0.5)
    {
        BZ_COLOR = border.xyz;
    }
    if (global.bz_lights == 1.0)
    {
        highp vec2 param_67 = uvIB;
        highp vec2 param_68 = uvIB + vec2(1.0);
        highp vec3 bz_color = clamp((BZ_COLOR + vec3(rand(param_67) * 0.012500000186264514923095703125)) - vec3(0.0062500000931322574615478515625), vec3(0.0), vec3(1.0)) + vec3((rand(param_68) * 0.0625) * cos(2.35619449615478515625 * uvIB.x));
        bezels += (((bz_color + Blur) * bezel_inner_area) * (0.25 * (1.0 + corner)));
        bezels += (mix(BZ_COLOR, border.xyz, vec3(global.bz_outer_transparent)) * bezel_outer_area);
    }
    else
    {
        highp vec2 param_69 = uvOB;
        highp vec2 param_70 = MID_BZ;
        highp float param_71 = global.bz_radius;
        highp vec2 param_72 = vec2(0.008000000379979610443115234375, -0.039999999105930328369140625);
        highp float _1935 = RoundedRect(param_69, param_70, param_71, param_72);
        highp vec2 param_73 = uvOB;
        highp vec2 param_74 = MID_BZ;
        highp float param_75 = global.bz_radius;
        highp vec2 param_76 = vec2(0.008000000379979610443115234375, -0.008000000379979610443115234375);
        highp float _1947 = RoundedRect(param_73, param_74, param_75, param_76);
        bezels -= ((BZ_COLOR * _1935) * _1947);
        bezels += (((BZ_COLOR + Blur) * bezel_inner_area) * (ambient_out * (0.5 + (0.25 * (1.0 - corner)))));
        bezels += (mix(BZ_COLOR * mix(ambient_out, 1.0, global.bz_transparent), border.xyz, vec3(global.bz_outer_transparent)) * bezel_outer_area);
    }
    bezels = mix(frame_content, bezels, vec3(area_inn.x));
    bezels = mix(bezels + ((border.xyz * bezel_inner_area) * global.bz_transparent), mix(bezels, border.xyz, vec3(border.w)), vec3(global.ub_border_top));
    FragColor = vec4(bezels, 1.0);
}

