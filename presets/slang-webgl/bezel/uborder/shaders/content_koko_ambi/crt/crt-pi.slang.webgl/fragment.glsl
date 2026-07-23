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
    highp float CURVATURE_X;
    highp float CURVATURE_Y;
    highp float MASK_BRIGHTNESS;
    highp float SCANLINE_WEIGHT;
    highp float SCANLINE_GAP_BRIGHTNESS;
    highp float BLOOM_FACTOR;
    highp float INPUT_GAMMA;
    highp float OUTPUT_GAMMA;
};

uniform Push param;

uniform highp sampler2D Source;
uniform highp sampler2D BORDER;
uniform highp sampler2D LAYER2;
uniform highp sampler2D ambi_temporal_pass;

in highp float filterWidth;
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
highp float mask_sizex;
highp vec2 CURVATURE_DISTORTION;
highp vec2 barrelScale;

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
    highp vec2 param_1 = -blur;
    highp vec2 param_2 = blur;
    highp vec2 param_3 = shape;
    return fsmoothstep(param_1, param_2, param_3);
}

highp float fsmoothstep(highp float a, highp float b, highp float x)
{
    return clamp((x * (1.0 / (b - a))) - (a / (b - a)), 0.0, 1.0);
}

highp float h_corner(highp vec2 uv_1)
{
    highp vec2 d = abs(((uv_1 * 2.0) - vec2(1.0)) * aspect) - (aspect - vec2(cornersize));
    highp float borderline = (length(max(d, vec2(0.0))) + min(max(d.x, d.y), 0.0)) - cornersize;
    highp float param_1 = cornersmooth;
    highp float param_2 = -cornersmooth;
    highp float param_3 = borderline;
    return fsmoothstep(param_1, param_2, param_3);
}

highp vec2 Distort(inout highp vec2 coord)
{
    coord -= vec2(0.5);
    highp float rsq = (coord.x * coord.x) + (coord.y * coord.y);
    coord += (coord * (CURVATURE_DISTORTION * rsq));
    coord *= barrelScale;
    bool _841 = abs(coord.x) >= 0.5;
    bool _849;
    if (!_841)
    {
        _849 = abs(coord.y) >= 0.5;
    }
    else
    {
        _849 = _841;
    }
    if (_849)
    {
        coord = vec2(-1.0);
    }
    else
    {
        coord += vec2(0.5);
    }
    return coord;
}

highp float CalcScanLineWeight(highp float dist)
{
    return max(1.0 - ((dist * dist) * param.SCANLINE_WEIGHT), param.SCANLINE_GAP_BRIGHTNESS);
}

highp float CalcScanLine(highp float dy)
{
    highp float param_1 = dy;
    highp float scanLineWeight = CalcScanLineWeight(param_1);
    highp float param_2 = dy - filterWidth;
    scanLineWeight += CalcScanLineWeight(param_2);
    highp float param_3 = dy + filterWidth;
    scanLineWeight += CalcScanLineWeight(param_3);
    scanLineWeight *= 0.333333313465118408203125;
    return scanLineWeight;
}

highp vec3 get_content(highp vec2 vTex, highp vec2 uv_1)
{
    highp vec2 texcoord = vTex;
    highp vec2 param_1 = texcoord;
    highp vec2 _903 = Distort(param_1);
    texcoord = _903;
    if (texcoord.x < 0.0)
    {
        return vec3(0.0);
    }
    highp vec2 texcoordInPixels = texcoord * global.SourceSize.xy;
    highp float tempCoord = floor(texcoordInPixels.y) + 0.5;
    highp float coord = tempCoord * global.SourceSize.w;
    highp float deltas = texcoordInPixels.y - tempCoord;
    highp float param_2 = deltas;
    highp float scanLineWeight = CalcScanLine(param_2);
    highp float signs = sign(deltas);
    deltas = abs(deltas) * 2.0;
    deltas = (deltas * deltas) * deltas;
    deltas *= ((0.5 * global.SourceSize.w) * signs);
    highp vec2 tc = vec2(texcoord.x, coord + deltas);
    highp vec3 colour = texture(Source, tc).xyz;
    scanLineWeight *= param.BLOOM_FACTOR;
    colour *= scanLineWeight;
    highp float whichMask = fract((mix(vTex.x, uv_1.x, global.h_curvature) * mask_sizex) * 0.333333313465118408203125);
    highp vec3 mask = vec3(param.MASK_BRIGHTNESS);
    if (whichMask < 0.333333313465118408203125)
    {
        mask.x = 1.0;
    }
    else
    {
        if (whichMask < 0.66666662693023681640625)
        {
            mask.y = 1.0;
        }
        else
        {
            mask.z = 1.0;
        }
    }
    colour *= mask;
    return colour;
}

highp float RoundedRect(highp vec2 uv_1, highp vec2 size, inout highp float radius, highp vec2 blur)
{
    radius *= min(size.x, size.y);
    highp vec2 d = abs(uv_1) - (size - vec2(radius));
    highp float shape = (length(max(d, vec2(0.0))) + min(max(d.x, d.y), 0.0)) - radius;
    highp float param_1 = -blur.x;
    highp float param_2 = blur.y;
    highp float param_3 = shape;
    return fsmoothstep(param_1, param_2, param_3);
}

highp vec2 ReflectionCoords(highp vec2 uv_1, highp float r)
{
    highp vec2 size = vec2(1.0 - r);
    highp vec2 maxs = uv_1 - max(vec2(0.0), (uv_1 - size) * 2.0);
    highp vec2 mins = uv_1 - min(vec2(0.0), (uv_1 + size) * 2.0);
    highp float _694;
    if (uv_1.x >= 0.0)
    {
        _694 = maxs.x;
    }
    else
    {
        _694 = mins.x;
    }
    highp vec2 ref_coord;
    ref_coord.x = _694;
    highp float _707;
    if (uv_1.y >= 0.0)
    {
        _707 = maxs.y;
    }
    else
    {
        _707 = mins.y;
    }
    ref_coord.y = _707;
    return (ref_coord * 0.5) + vec2(0.5);
}

highp float rand(highp vec2 co)
{
    return fract(sin(dot(co, vec2(12.98980045318603515625, 78.233001708984375))) * 43758.546875);
}

void main()
{
    is_rotated = mod(float(global.Rotation), 2.0);
    highp vec2 param_1 = vec2(global.fr_center_x, global.fr_center_y) / vec2(100.0);
    uint param_2 = global.Rotation;
    fr_center = get_rotated_vector(param_1, param_2);
    all_zoom = global.all_zoom / 100.0;
    highp vec2 param_3 = global.OutputSize.xy;
    uint param_4 = global.Rotation;
    OutputRotSize = get_rotated_size(param_3, param_4);
    highp vec2 param_5 = global.OriginalSize.zw;
    uint param_6 = global.Rotation;
    OriginalRotInvSize = get_rotated_size(param_5, param_6);
    int_ar = vec2(global.fr_aspect_y / global.fr_aspect_x, 1.0);
    rot_ar = mix(int_ar, vec2(1.0) / int_ar.yx, vec2(is_rotated));
    int_scale_factor = max((floor(OutputRotSize.y * OriginalRotInvSize.y) + global.fr_i_scaling_fac) - is_rotated, 1.0);
    int_scale = ((OutputRotSize * OriginalRotInvSize.y) * rot_ar) / vec2(int_scale_factor);
    float_scale = vec2((OutputRotSize.x * global.fr_zoom) * all_zoom) / ((OutputRotSize * 100.0) * rot_ar);
    highp vec2 param_7 = vec2(global.h_overscan_x, global.h_overscan_y);
    uint param_8 = global.Rotation;
    overscan = vec2(100.0) / get_rotated_size(param_7, param_8);
    highp vec2 param_9 = vec2(global.h_angle_x, global.h_angle_y);
    uint param_10 = global.Rotation;
    content_position = get_rotated_vector(param_9, param_10) * 2.0;
    highp vec2 param_11 = mix(float_scale, vec2(1.0) / int_scale, vec2(global.fr_i_scaling));
    uint param_12 = global.Rotation;
    fr_scale = get_rotated_size(param_11, param_12);
    r2 = global.h_radius * global.h_radius;
    aspect = vec2(min(1.0, (OutputRotSize.x * fr_scale.x) / (fr_scale.y * OutputRotSize.y)));
    cornersize = global.h_cornersize * min(aspect.x, aspect.y);
    cornersmooth = global.h_cornersmooth / 100.0;
    highp vec2 param_13 = vec2(global.h_x_tilt, global.h_y_tilt);
    uint param_14 = global.Rotation;
    tilt = sin(get_rotated_vector(param_13, param_14)) * global.h_radius;
    bz_curv_rad = clamp(global.h_radius + global.bz_curve_radius, 1.7999999523162841796875, 10.0);
    rz = bz_curv_rad * bz_curv_rad;
    bz_in_curv_rad = clamp(global.h_radius + global.bz_in_curve_radius, 1.7999999523162841796875, 10.0);
    rz_in = bz_in_curv_rad * bz_in_curv_rad;
    highp vec2 param_15 = vec2(global.bz_center_x, global.bz_center_y) / vec2(100.0);
    uint param_16 = global.Rotation;
    bz_center = get_rotated_vector(param_15, param_16);
    shine_size = 1.0 - global.bz_shine_size;
    amb_size = 1.0 - global.bz_ambient_size;
    highp vec2 param_17 = vec2(0.0, 1.0);
    uint param_18 = global.Rotation;
    shine_position = get_rotated_vector(param_17, param_18);
    highp vec2 param_19 = vec2(0.0, -0.0599999986588954925537109375);
    uint param_20 = global.Rotation;
    bz_shadow = get_rotated_vector(param_19, param_20);
    BZ_COLOR = vec3(global.bz_red, global.bz_green, global.bz_blue) / vec3(255.0);
    highp vec2 param_21 = vec2(global.bz_inner_bezel_x, global.bz_inner_bezel_y);
    uint param_22 = global.Rotation;
    INN_BZ = get_rotated_size(param_21, param_22) + vec2(1.0);
    highp vec2 param_23 = vec2(global.bz_middle_bezel_x, global.bz_middle_bezel_y);
    uint param_24 = global.Rotation;
    MID_BZ = get_rotated_size(param_23, param_24) + INN_BZ;
    highp vec2 param_25 = vec2(global.bz_outer_bezel_x, global.bz_outer_bezel_y);
    uint param_26 = global.Rotation;
    OUT_BZ = get_rotated_size(param_25, param_26) + MID_BZ;
    cyl_shape = ((1.0 - global.bz_outer_curve) * global.h_shape) * global.h_curvature;
    mb_aspect = (MID_BZ.y - INN_BZ.y) / (MID_BZ.x - INN_BZ.x);
    border_pos = vec2(global.border_center_x, global.border_center_y);
    mask_sizex = (global.OutputSize.x * fr_scale.x) * (1.0 - (0.5 * global.h_curvature));
    CURVATURE_DISTORTION = vec2(param.CURVATURE_X, param.CURVATURE_Y);
    barrelScale = vec2(1.0) - (CURVATURE_DISTORTION * 0.23000000417232513427734375);
    highp vec2 param_27 = uv;
    highp float param_28 = r2;
    highp vec2 param_29 = tilt;
    highp vec2 _1025 = h_warp(param_27, param_28, param_29);
    highp vec2 uvFC = mix(uv, _1025, vec2(global.h_curvature));
    highp vec2 param_30 = uv;
    highp float param_31 = rz_in;
    highp vec2 param_32 = vec2(0.0);
    highp vec2 _1037 = h_warp(param_30, param_31, param_32);
    highp vec2 uvIB = mix(uv, _1037, vec2(global.bz_inner_curve));
    highp vec2 param_33 = bezel_uv;
    highp float param_34 = rz;
    highp vec2 param_35 = vec2(0.0);
    highp vec2 _1051 = h_warp(param_33, param_34, param_35);
    highp vec2 uvMB = mix(bezel_uv, _1051, vec2(global.bz_outer_curve));
    highp vec2 uvOB = bezel_uv;
    uvFC = (uvFC * overscan) - content_position;
    highp vec4 param_36 = vec4(uvMB, uvOB);
    highp vec4 param_37 = vec4(MID_BZ, OUT_BZ);
    highp vec2 param_38 = vec2(global.bz_radius);
    highp vec2 param_39 = vec2(0.0040000001899898052215576171875, -0.0040000001899898052215576171875);
    highp vec2 _1089 = RoundedRectVec(param_36, param_37, param_38, param_39);
    highp vec2 area_out = _1089;
    highp vec2 b_uv = border_uv;
    highp vec4 border = texture(BORDER, b_uv);
    highp vec4 layer2 = texture(LAYER2, b_uv);
    if (global.bz_lights < 0.5)
    {
        highp vec4 _1112 = layer2;
        highp vec3 _1114 = _1112.xyz * global.layer2_dimming;
        layer2.x = _1114.x;
        layer2.y = _1114.y;
        layer2.z = _1114.z;
        highp vec4 _1124 = border;
        highp vec3 _1126 = _1124.xyz * global.border_dimming;
        border.x = _1126.x;
        border.y = _1126.y;
        border.z = _1126.z;
    }
    highp vec4 _1133 = border;
    highp vec3 _1140 = mix(_1133.xyz, layer2.xyz, vec3(layer2.w));
    border.x = _1140.x;
    border.y = _1140.y;
    border.z = _1140.z;
    highp vec3 ambi = texture(ambi_temporal_pass, b_uv).xyz;
    highp vec4 _1153 = border;
    highp vec3 _1161 = _1153.xyz * (ambi + vec3(global.border_weight));
    border.x = _1161.x;
    border.y = _1161.y;
    border.z = _1161.z;
    if (area_out.y < 1.0)
    {
        FragColor = vec4(border.xyz, 1.0);
        return;
    }
    highp vec2 fcTex = (uvFC * 0.5) + vec2(0.5);
    highp vec2 param_40 = fcTex;
    highp float cval = h_corner(param_40) * step(0.0, fract(fcTex.y));
    highp vec2 param_41 = fcTex;
    highp vec2 param_42 = uv;
    highp vec3 content = get_content(param_41, param_42) * vec3(cval);
    highp vec4 param_43 = vec4(uvIB, uvMB);
    highp vec4 param_44 = vec4(INN_BZ, MID_BZ);
    highp vec2 param_45 = vec2(global.bz_radius);
    highp vec2 param_46 = vec2(0.0040000001899898052215576171875, -0.0040000001899898052215576171875);
    highp vec2 _1227 = RoundedRectVec(param_43, param_44, param_45, param_46);
    highp vec2 area_inn = _1227;
    content = mix(content, mix(content, border.xyz, vec3(border.w)), vec3(global.ub_border_top));
    highp float ambient = global.bz_ambient;
    highp float ambient_out = (1.0 * global.bz_ambient) + (0.5 * global.bz_ambient_size);
    highp vec3 shine_content = vec3(0.0);
    highp vec3 ambient_content = vec3(0.0);
    if (global.bz_lights == 1.0)
    {
        highp vec4 param_47 = vec4(uvIB + bz_shadow, uvIB);
        highp vec4 param_48 = INN_BZ.xyxy;
        highp vec2 param_49 = vec2(global.bz_radius);
        highp vec2 param_50 = vec2(-0.00200000009499490261077880859375, -0.0040000001899898052215576171875);
        highp vec2 _1281 = RoundedRectVec(param_47, param_48, param_49, param_50);
        highp vec2 rct = _1281;
        shine_content += vec3(max(0.0, global.bz_shine - (shine_size * length(uvIB + shine_position))) * rct.x);
        ambient_content += vec3(max(0.0, ambient - (amb_size * length(uvIB))) * rct.y);
    }
    else
    {
        highp vec2 param_51 = uvIB;
        highp vec2 param_52 = INN_BZ;
        highp float param_53 = global.bz_radius;
        highp vec2 param_54 = vec2(-0.0040000001899898052215576171875);
        highp float _1329 = RoundedRect(param_51, param_52, param_53, param_54);
        ambient_content += vec3(max(0.0, ambient - (amb_size * length(uvIB))) * _1329);
    }
    highp vec3 frame_content = content + ((ambient_content * global.bz_ambient_enable) + (shine_content * global.bz_shine_enable));
    highp vec3 content_emphasis = clamp(((border.xyz * border.w) * global.border_alpha) + frame_content, vec3(0.0), vec3(1.0));
    highp vec3 baoc = mix(frame_content, border.xyz, vec3(global.border_alpha));
    frame_content = mix(baoc, content_emphasis, vec3(global.black_baoc));
    highp float bezel_inner_area = area_inn.x * area_inn.y;
    highp float bezel_outer_area = area_out.x * area_out.y;
    highp vec3 bezels = vec3(0.0);
    highp vec2 param_55 = uvIB;
    highp float param_56 = global.bz_ref_dist;
    highp vec2 uvR = ReflectionCoords(param_55, param_56);
    highp vec3 Blur = vec3(0.0);
    for (int i = 0; float(i) < clamp(global.bz_blur_iter, 5.0, 32.0); i++)
    {
        highp vec2 param_57 = uvR + vec2(float(i));
        highp vec2 param_58 = (uvR + vec2(float(i))) + vec2(0.0062500000931322574615478515625);
        Blur += texture(Source, uvR + ((vec2(rand(param_57), rand(param_58)) - vec2(0.5)) * 0.0199999995529651641845703125)).xyz;
    }
    Blur /= vec3(global.bz_blur_iter);
    Blur = sqrt(Blur);
    highp float param_59 = 0.800000011920928955078125;
    highp float param_60 = 1.0;
    highp float param_61 = abs(uvFC.x);
    highp float param_62 = 0.800000011920928955078125;
    highp float param_63 = 1.0;
    highp float param_64 = abs(uvFC.y);
    Blur *= ((1.0 - (fsmoothstep(param_59, param_60, param_61) * fsmoothstep(param_62, param_63, param_64))) * global.bz_ref_str);
    highp vec2 IB = abs(uvIB);
    IB = vec2(IB.x * mb_aspect, (IB.y - MID_BZ.y) + (mb_aspect * MID_BZ.x));
    highp float param_65 = -global.bz_radius;
    highp float param_66 = global.bz_radius;
    highp float param_67 = IB.y - mix(IB.x, (global.bz_ang * IB.x) + global.bz_pos, cyl_shape);
    highp float corner = fsmoothstep(param_65, param_66, param_67);
    BZ_COLOR *= (ambi + vec3(global.border_weight));
    ambient_out *= (1.0 + (0.0500000007450580596923828125 * dot(ambi, vec3(1.0))));
    if (global.bz_transparent > 0.5)
    {
        BZ_COLOR = border.xyz;
    }
    if (global.bz_lights == 1.0)
    {
        highp vec2 param_68 = uvIB;
        highp vec2 param_69 = uvIB + vec2(1.0);
        highp vec3 bz_color = clamp((BZ_COLOR + vec3(rand(param_68) * 0.012500000186264514923095703125)) - vec3(0.0062500000931322574615478515625), vec3(0.0), vec3(1.0)) + vec3((rand(param_69) * 0.0625) * cos(2.35619449615478515625 * uvIB.x));
        bezels += (((bz_color + Blur) * bezel_inner_area) * (0.25 * (1.0 + corner)));
        bezels += (mix(BZ_COLOR, border.xyz, vec3(global.bz_outer_transparent)) * bezel_outer_area);
    }
    else
    {
        highp vec2 param_70 = uvOB;
        highp vec2 param_71 = MID_BZ;
        highp float param_72 = global.bz_radius;
        highp vec2 param_73 = vec2(0.008000000379979610443115234375, -0.039999999105930328369140625);
        highp float _1615 = RoundedRect(param_70, param_71, param_72, param_73);
        highp vec2 param_74 = uvOB;
        highp vec2 param_75 = MID_BZ;
        highp float param_76 = global.bz_radius;
        highp vec2 param_77 = vec2(0.008000000379979610443115234375, -0.008000000379979610443115234375);
        highp float _1627 = RoundedRect(param_74, param_75, param_76, param_77);
        bezels -= ((BZ_COLOR * _1615) * _1627);
        bezels += (((BZ_COLOR + Blur) * bezel_inner_area) * (ambient_out * (0.5 + (0.25 * (1.0 - corner)))));
        bezels += (mix(BZ_COLOR * mix(ambient_out, 1.0, global.bz_transparent), border.xyz, vec3(global.bz_outer_transparent)) * bezel_outer_area);
    }
    bezels = mix(frame_content, bezels, vec3(area_inn.x));
    bezels = mix(bezels + ((border.xyz * bezel_inner_area) * global.bz_transparent), mix(bezels, border.xyz, vec3(border.w)), vec3(global.ub_border_top));
    FragColor = vec4(bezels, 1.0);
}

