#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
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
    highp float RSUBPIX_R;
    highp float RSUBPIX_G;
    highp float RSUBPIX_B;
    highp float GSUBPIX_R;
    highp float GSUBPIX_G;
    highp float GSUBPIX_B;
    highp float BSUBPIX_R;
    highp float BSUBPIX_G;
    highp float BSUBPIX_B;
    highp float gain;
    highp float gamma;
    highp float blacklevel;
    highp float ambient;
    highp float BGR;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D BORDER;
uniform highp sampler2D LAYER2;
uniform highp sampler2D ambi_temporal_pass;

in highp vec2 uv;
in highp vec2 bezel_uv;
in highp vec2 border_uv;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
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
highp float coeffs_x[7];
highp float coeffs_y[7];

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

highp float intsmear_func(highp float z, highp float coeffs[7])
{
    highp float z2 = z * z;
    highp float zn = z;
    highp float ret = 0.0;
    for (int i = 0; i < 7; i++)
    {
        ret += (zn * coeffs[i]);
        zn *= z2;
    }
    return ret;
}

highp float intsmear(highp float x, highp float dx, highp float d, highp float coeffs[7])
{
    highp float zl = clamp((x - (dx * 0.5)) / d, -1.0, 1.0);
    highp float zh = clamp((x + (dx * 0.5)) / d, -1.0, 1.0);
    highp float param = zh;
    highp float param_1[7] = coeffs;
    highp float param_2 = zl;
    highp float param_3[7] = coeffs;
    return (d * (intsmear_func(param, param_1) - intsmear_func(param_2, param_3))) / dx;
}

highp vec3 get_content(highp vec2 vTex, highp vec2 uv_1)
{
    highp vec2 texelSize = global.SourceSize.zw;
    highp vec2 range = global.OutputSize.zw;
    highp vec3 cred = pow(vec3(params.RSUBPIX_R, params.RSUBPIX_G, params.RSUBPIX_B), vec3(2.2000000476837158203125));
    highp vec3 cgreen = pow(vec3(params.GSUBPIX_R, params.GSUBPIX_G, params.GSUBPIX_B), vec3(2.2000000476837158203125));
    highp vec3 cblue = pow(vec3(params.BSUBPIX_R, params.BSUBPIX_G, params.BSUBPIX_B), vec3(2.2000000476837158203125));
    ivec2 tli = ivec2(floor((vTex / texelSize) - vec2(0.4999000132083892822265625)));
    highp float subpix = (((vTex.x / texelSize.x) - 0.4999000132083892822265625) - float(tli.x)) * 3.0;
    highp float rsubpix = (range.x / texelSize.x) * 3.0;
    highp float param = subpix + 1.0;
    highp float param_1 = rsubpix;
    highp float param_2 = 1.5;
    highp float param_3[7] = coeffs_x;
    highp float param_4 = subpix;
    highp float param_5 = rsubpix;
    highp float param_6 = 1.5;
    highp float param_7[7] = coeffs_x;
    highp float param_8 = subpix - 1.0;
    highp float param_9 = rsubpix;
    highp float param_10 = 1.5;
    highp float param_11[7] = coeffs_x;
    highp vec3 lcol = vec3(intsmear(param, param_1, param_2, param_3), intsmear(param_4, param_5, param_6, param_7), intsmear(param_8, param_9, param_10, param_11));
    highp float param_12 = subpix - 2.0;
    highp float param_13 = rsubpix;
    highp float param_14 = 1.5;
    highp float param_15[7] = coeffs_x;
    highp float param_16 = subpix - 3.0;
    highp float param_17 = rsubpix;
    highp float param_18 = 1.5;
    highp float param_19[7] = coeffs_x;
    highp float param_20 = subpix - 4.0;
    highp float param_21 = rsubpix;
    highp float param_22 = 1.5;
    highp float param_23[7] = coeffs_x;
    highp vec3 rcol = vec3(intsmear(param_12, param_13, param_14, param_15), intsmear(param_16, param_17, param_18, param_19), intsmear(param_20, param_21, param_22, param_23));
    if (params.BGR > 0.5)
    {
        lcol = lcol.zyx;
        rcol = rcol.zyx;
    }
    subpix = ((vTex.y / texelSize.y) - 0.4999000132083892822265625) - float(tli.y);
    rsubpix = range.y / texelSize.y;
    highp float param_24 = subpix;
    highp float param_25 = rsubpix;
    highp float param_26 = 0.62999999523162841796875;
    highp float param_27[7] = coeffs_y;
    highp float tcol = intsmear(param_24, param_25, param_26, param_27);
    highp float param_28 = subpix - 1.0;
    highp float param_29 = rsubpix;
    highp float param_30 = 0.62999999523162841796875;
    highp float param_31[7] = coeffs_y;
    highp float bcol = intsmear(param_28, param_29, param_30, param_31);
    highp vec3 topLeftColor = ((pow((vec3(params.gain) * texelFetchOffset(Source, tli, 0, ivec2(0)).xyz) + vec3(params.blacklevel), vec3(params.gamma)) + vec3(params.ambient)) * lcol) * vec3(tcol);
    highp vec3 bottomRightColor = ((pow((vec3(params.gain) * texelFetchOffset(Source, tli, 0, ivec2(1)).xyz) + vec3(params.blacklevel), vec3(params.gamma)) + vec3(params.ambient)) * rcol) * vec3(bcol);
    highp vec3 bottomLeftColor = ((pow((vec3(params.gain) * texelFetchOffset(Source, tli, 0, ivec2(0, 1)).xyz) + vec3(params.blacklevel), vec3(params.gamma)) + vec3(params.ambient)) * lcol) * vec3(bcol);
    highp vec3 topRightColor = ((pow((vec3(params.gain) * texelFetchOffset(Source, tli, 0, ivec2(1, 0)).xyz) + vec3(params.blacklevel), vec3(params.gamma)) + vec3(params.ambient)) * rcol) * vec3(tcol);
    highp vec3 averageColor = ((topLeftColor + bottomRightColor) + bottomLeftColor) + topRightColor;
    averageColor = mat3(vec3(cred), vec3(cgreen), vec3(cblue)) * averageColor;
    return pow(averageColor, vec3(0.4545454680919647216796875));
}

highp float RoundedRect(highp vec2 uv_1, highp vec2 size, inout highp float radius, highp vec2 blur)
{
    radius *= min(size.x, size.y);
    highp vec2 d = abs(uv_1) - (size - vec2(radius));
    highp float shape = (length(max(d, vec2(0.0))) + min(max(d.x, d.y), 0.0)) - radius;
    highp float param = -blur.x;
    highp float param_1 = blur.y;
    highp float param_2 = shape;
    return fsmoothstep(param, param_1, param_2);
}

highp vec2 ReflectionCoords(highp vec2 uv_1, highp float r)
{
    highp vec2 size = vec2(1.0 - r);
    highp vec2 maxs = uv_1 - max(vec2(0.0), (uv_1 - size) * 2.0);
    highp vec2 mins = uv_1 - min(vec2(0.0), (uv_1 + size) * 2.0);
    highp float _684;
    if (uv_1.x >= 0.0)
    {
        _684 = maxs.x;
    }
    else
    {
        _684 = mins.x;
    }
    highp vec2 ref_coord;
    ref_coord.x = _684;
    highp float _697;
    if (uv_1.y >= 0.0)
    {
        _697 = maxs.y;
    }
    else
    {
        _697 = mins.y;
    }
    ref_coord.y = _697;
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
    highp vec2 param_2 = global.OutputSize.xy;
    uint param_3 = global.Rotation;
    OutputRotSize = get_rotated_size(param_2, param_3);
    highp vec2 param_4 = global.OriginalSize.zw;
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
    coeffs_x = float[](1.0, -0.666666686534881591796875, -0.20000000298023223876953125, 0.571428596973419189453125, -0.111111111938953399658203125, -0.181818187236785888671875, 0.076923079788684844970703125);
    coeffs_y = float[](1.0, 0.0, -0.800000011920928955078125, 0.2857142984867095947265625, 0.4444444477558135986328125, -0.36363637447357177734375, 0.076923079788684844970703125);
    highp vec2 param_26 = uv;
    highp float param_27 = r2;
    highp vec2 param_28 = tilt;
    highp vec2 _1206 = h_warp(param_26, param_27, param_28);
    highp vec2 uvFC = mix(uv, _1206, vec2(global.h_curvature));
    highp vec2 param_29 = uv;
    highp float param_30 = rz_in;
    highp vec2 param_31 = vec2(0.0);
    highp vec2 _1218 = h_warp(param_29, param_30, param_31);
    highp vec2 uvIB = mix(uv, _1218, vec2(global.bz_inner_curve));
    highp vec2 param_32 = bezel_uv;
    highp float param_33 = rz;
    highp vec2 param_34 = vec2(0.0);
    highp vec2 _1232 = h_warp(param_32, param_33, param_34);
    highp vec2 uvMB = mix(bezel_uv, _1232, vec2(global.bz_outer_curve));
    highp vec2 uvOB = bezel_uv;
    uvFC = (uvFC * overscan) - content_position;
    highp vec4 param_35 = vec4(uvMB, uvOB);
    highp vec4 param_36 = vec4(MID_BZ, OUT_BZ);
    highp vec2 param_37 = vec2(global.bz_radius);
    highp vec2 param_38 = vec2(0.0040000001899898052215576171875, -0.0040000001899898052215576171875);
    highp vec2 _1270 = RoundedRectVec(param_35, param_36, param_37, param_38);
    highp vec2 area_out = _1270;
    highp vec2 b_uv = border_uv;
    highp vec4 border = texture(BORDER, b_uv);
    highp vec4 layer2 = texture(LAYER2, b_uv);
    if (global.bz_lights < 0.5)
    {
        highp vec4 _1293 = layer2;
        highp vec3 _1295 = _1293.xyz * global.layer2_dimming;
        layer2.x = _1295.x;
        layer2.y = _1295.y;
        layer2.z = _1295.z;
        highp vec4 _1305 = border;
        highp vec3 _1307 = _1305.xyz * global.border_dimming;
        border.x = _1307.x;
        border.y = _1307.y;
        border.z = _1307.z;
    }
    highp vec4 _1314 = border;
    highp vec3 _1322 = mix(_1314.xyz, layer2.xyz, vec3(layer2.w));
    border.x = _1322.x;
    border.y = _1322.y;
    border.z = _1322.z;
    highp vec3 ambi = texture(ambi_temporal_pass, b_uv).xyz;
    highp vec4 _1335 = border;
    highp vec3 _1343 = _1335.xyz * (ambi + vec3(global.border_weight));
    border.x = _1343.x;
    border.y = _1343.y;
    border.z = _1343.z;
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
    highp vec2 _1409 = RoundedRectVec(param_42, param_43, param_44, param_45);
    highp vec2 area_inn = _1409;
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
        highp vec2 _1464 = RoundedRectVec(param_46, param_47, param_48, param_49);
        highp vec2 rct = _1464;
        shine_content += vec3(max(0.0, global.bz_shine - (shine_size * length(uvIB + shine_position))) * rct.x);
        ambient_content += vec3(max(0.0, ambient - (amb_size * length(uvIB))) * rct.y);
    }
    else
    {
        highp vec2 param_50 = uvIB;
        highp vec2 param_51 = INN_BZ;
        highp float param_52 = global.bz_radius;
        highp vec2 param_53 = vec2(-0.0040000001899898052215576171875);
        highp float _1512 = RoundedRect(param_50, param_51, param_52, param_53);
        ambient_content += vec3(max(0.0, ambient - (amb_size * length(uvIB))) * _1512);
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
        highp float _1797 = RoundedRect(param_69, param_70, param_71, param_72);
        highp vec2 param_73 = uvOB;
        highp vec2 param_74 = MID_BZ;
        highp float param_75 = global.bz_radius;
        highp vec2 param_76 = vec2(0.008000000379979610443115234375, -0.008000000379979610443115234375);
        highp float _1809 = RoundedRect(param_73, param_74, param_75, param_76);
        bezels -= ((BZ_COLOR * _1797) * _1809);
        bezels += (((BZ_COLOR + Blur) * bezel_inner_area) * (ambient_out * (0.5 + (0.25 * (1.0 - corner)))));
        bezels += (mix(BZ_COLOR * mix(ambient_out, 1.0, global.bz_transparent), border.xyz, vec3(global.bz_outer_transparent)) * bezel_outer_area);
    }
    bezels = mix(frame_content, bezels, vec3(area_inn.x));
    bezels = mix(bezels + ((border.xyz * bezel_inner_area) * global.bz_transparent), mix(bezels, border.xyz, vec3(border.w)), vec3(global.ub_border_top));
    FragColor = vec4(bezels, 1.0);
}

