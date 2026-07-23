#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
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
    uint FrameCount;
    highp float CRTgamma;
    highp float monitorgamma;
    highp float d;
    highp float R;
    highp float cornersize;
    highp float cornersmooth;
    highp float x_tilt;
    highp float y_tilt;
    highp float overscan_x;
    highp float overscan_y;
    highp float DOTMASK;
    highp float SHARPER;
    highp float scanline_weight;
    highp float CURVATURE;
    highp float interlace_detect;
    highp float lum;
    highp float invert_aspect;
    highp float vertical_scanlines;
    highp float xsize;
    highp float ysize;
};

uniform Push registers;

uniform highp sampler2D Source;
uniform highp sampler2D BORDER;
uniform highp sampler2D LAYER2;
uniform highp sampler2D ambi_temporal_pass;

in highp vec2 sinangle;
in highp vec2 cosangle;
in highp vec3 stretch;
in highp vec2 ilfac;
in highp vec2 TextureSize;
in highp vec2 one;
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
highp vec2 height;
highp vec2 width;
highp vec4 SourceSize;
highp vec2 g_aspect;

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

highp float intersect(highp vec2 xy)
{
    highp float A = dot(xy, xy) + (registers.d * registers.d);
    highp float B;
    highp float C;
    if (registers.vertical_scanlines < 0.5)
    {
        B = 2.0 * ((registers.R * (dot(xy, sinangle) - ((registers.d * cosangle.x) * cosangle.y))) - (registers.d * registers.d));
        C = (registers.d * registers.d) + ((((2.0 * registers.R) * registers.d) * cosangle.x) * cosangle.y);
    }
    else
    {
        B = 2.0 * ((registers.R * (dot(xy, sinangle) - ((registers.d * cosangle.y) * cosangle.x))) - (registers.d * registers.d));
        C = (registers.d * registers.d) + ((((2.0 * registers.R) * registers.d) * cosangle.y) * cosangle.x);
    }
    return ((-B) - sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
}

highp vec2 bkwtrans(highp vec2 xy)
{
    highp vec2 param = xy;
    highp float c = intersect(param);
    highp vec2 point = ((vec2(c) * xy) - (vec2(-registers.R, -registers.R) * sinangle)) / vec2(registers.R, registers.R);
    highp vec2 poc = point / cosangle;
    highp vec2 tang = sinangle / cosangle;
    highp float A = dot(tang, tang) + 1.0;
    highp float B = (-2.0) * dot(poc, tang);
    highp float C = dot(poc, poc) - 1.0;
    highp float a = ((-B) + sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    highp vec2 uv_1 = (point - (sinangle * a)) / cosangle;
    highp float r = max(abs(registers.R * acos(a)), 9.9999997473787516355514526367188e-06);
    return (uv_1 * r) / vec2(sin(r / registers.R));
}

highp vec2 transform(inout highp vec2 coord)
{
    coord = (((coord - vec2(0.5)) * g_aspect) * stretch.z) + stretch.xy;
    highp vec2 param = coord;
    return ((bkwtrans(param) / vec2(registers.overscan_x / 100.0, registers.overscan_y / 100.0)) / g_aspect) + vec2(0.5);
}

highp float corner(inout highp vec2 coord)
{
    coord = ((coord - vec2(0.5)) * vec2(registers.overscan_x / 100.0, registers.overscan_y / 100.0)) + vec2(0.5);
    coord = min(coord, vec2(1.0) - coord) * g_aspect;
    highp vec2 cdist = vec2(registers.cornersize);
    coord = cdist - min(coord, cdist);
    highp float dist = sqrt(dot(coord, coord));
    if (registers.vertical_scanlines < 0.5)
    {
        return clamp((cdist.x - dist) * registers.cornersmooth, 0.0, 1.0);
    }
    else
    {
        return clamp((cdist.y - dist) * registers.cornersmooth, 0.0, 1.0);
    }
}

highp vec4 scanlineWeights(highp float _distance, highp vec4 color)
{
    highp vec4 wid = vec4(2.0) + (pow(color, vec4(4.0)) * 2.0);
    highp vec4 weights = vec4(_distance / registers.scanline_weight);
    return (exp(-pow(weights * inversesqrt(wid * 0.5), wid)) * (registers.lum + 1.39999997615814208984375)) / (vec4(0.60000002384185791015625) + (wid * 0.20000000298023223876953125));
}

highp vec3 get_content(highp vec2 vTex, highp vec2 uv_1)
{
    highp vec2 xy;
    if (registers.CURVATURE > 0.5)
    {
        highp vec2 param = vTex;
        highp vec2 _1201 = transform(param);
        xy = _1201;
    }
    else
    {
        xy = vTex;
    }
    highp vec2 param_1 = xy;
    highp float _1207 = corner(param_1);
    highp float cval = _1207;
    highp vec2 ilvec;
    if (registers.vertical_scanlines < 0.5)
    {
        highp float _1222;
        if ((ilfac.y * registers.interlace_detect) > 1.5)
        {
            _1222 = mod(float(registers.FrameCount), 2.0);
        }
        else
        {
            _1222 = 0.0;
        }
        ilvec = vec2(0.0, _1222);
    }
    else
    {
        highp float _1241;
        if ((ilfac.x * registers.interlace_detect) > 1.5)
        {
            _1241 = mod(float(registers.FrameCount), 2.0);
        }
        else
        {
            _1241 = 0.0;
        }
        ilvec = vec2(_1241, 0.0);
    }
    highp vec2 ratio_scale = (((xy * TextureSize) - vec2(0.5)) + ilvec) / ilfac;
    highp vec2 uv_ratio = fract(ratio_scale);
    xy = (((floor(ratio_scale) * ilfac) + vec2(0.5)) - ilvec) / TextureSize;
    highp vec4 coeffs;
    if (registers.vertical_scanlines < 0.5)
    {
        coeffs = vec4(1.0 + uv_ratio.x, uv_ratio.x, 1.0 - uv_ratio.x, 2.0 - uv_ratio.x) * 3.1415927410125732421875;
    }
    else
    {
        coeffs = vec4(1.0 + uv_ratio.y, uv_ratio.y, 1.0 - uv_ratio.y, 2.0 - uv_ratio.y) * 3.1415927410125732421875;
    }
    coeffs = max(abs(coeffs), vec4(9.9999997473787516355514526367188e-06));
    coeffs = ((sin(coeffs) * 2.0) * sin(coeffs / vec4(2.0))) / (coeffs * coeffs);
    coeffs /= vec4(dot(coeffs, vec4(1.0)));
    highp vec4 col;
    highp vec4 col2;
    if (registers.vertical_scanlines < 0.5)
    {
        col = clamp(mat4(vec4(pow(texture(Source, xy + vec2(-one.x, 0.0)), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy + vec2(one.x, 0.0)), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy + vec2(2.0 * one.x, 0.0)), vec4(registers.CRTgamma)))) * coeffs, vec4(0.0), vec4(1.0));
        highp vec4 _1479 = mat4(vec4(pow(texture(Source, xy + vec2(-one.x, one.y)), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy + vec2(0.0, one.y)), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy + one), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy + vec2(2.0 * one.x, one.y)), vec4(registers.CRTgamma)))) * coeffs;
        col2 = clamp(_1479, vec4(0.0), vec4(1.0));
    }
    else
    {
        col = clamp(mat4(vec4(pow(texture(Source, xy + vec2(0.0, -one.y)), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy + vec2(0.0, one.y)), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy + vec2(0.0, 2.0 * one.y)), vec4(registers.CRTgamma)))) * coeffs, vec4(0.0), vec4(1.0));
        highp vec4 _1622 = mat4(vec4(pow(texture(Source, xy + vec2(one.x, -one.y)), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy + vec2(one.x, 0.0)), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy + one), vec4(registers.CRTgamma))), vec4(pow(texture(Source, xy + vec2(one.x, 2.0 * one.y)), vec4(registers.CRTgamma)))) * coeffs;
        col2 = clamp(_1622, vec4(0.0), vec4(1.0));
    }
    highp vec4 weights;
    highp vec4 weights2;
    if (registers.vertical_scanlines < 0.5)
    {
        highp float param_2 = uv_ratio.y;
        highp vec4 param_3 = col;
        weights = scanlineWeights(param_2, param_3);
        highp float param_4 = 1.0 - uv_ratio.y;
        highp vec4 param_5 = col2;
        weights2 = scanlineWeights(param_4, param_5);
        highp float filter_ = fwidth(ratio_scale.y);
        uv_ratio.y += (0.3333333432674407958984375 * filter_);
        highp float param_6 = uv_ratio.y;
        highp vec4 param_7 = col;
        weights = (weights + scanlineWeights(param_6, param_7)) / vec4(3.0);
        highp float param_8 = abs(1.0 - uv_ratio.y);
        highp vec4 param_9 = col2;
        weights2 = (weights2 + scanlineWeights(param_8, param_9)) / vec4(3.0);
        uv_ratio.y -= (0.666666686534881591796875 * filter_);
        highp float param_10 = abs(uv_ratio.y);
        highp vec4 param_11 = col;
        weights += (scanlineWeights(param_10, param_11) / vec4(3.0));
        highp float param_12 = abs(1.0 - uv_ratio.y);
        highp vec4 param_13 = col2;
        weights2 += (scanlineWeights(param_12, param_13) / vec4(3.0));
    }
    else
    {
        highp float param_14 = uv_ratio.x;
        highp vec4 param_15 = col;
        weights = scanlineWeights(param_14, param_15);
        highp float param_16 = 1.0 - uv_ratio.x;
        highp vec4 param_17 = col2;
        weights2 = scanlineWeights(param_16, param_17);
        highp float filter_1 = fwidth(ratio_scale.x);
        uv_ratio.x += (0.3333333432674407958984375 * filter_1);
        highp float param_18 = uv_ratio.x;
        highp vec4 param_19 = col;
        weights = (weights + scanlineWeights(param_18, param_19)) / vec4(3.0);
        highp float param_20 = abs(1.0 - uv_ratio.x);
        highp vec4 param_21 = col2;
        weights2 = (weights2 + scanlineWeights(param_20, param_21)) / vec4(3.0);
        uv_ratio.x -= (0.666666686534881591796875 * filter_1);
        highp float param_22 = abs(uv_ratio.x);
        highp vec4 param_23 = col;
        weights += (scanlineWeights(param_22, param_23) / vec4(3.0));
        highp float param_24 = abs(1.0 - uv_ratio.x);
        highp vec4 param_25 = col2;
        weights2 += (scanlineWeights(param_24, param_25) / vec4(3.0));
    }
    highp vec3 mul_res = ((col * weights) + (col2 * weights2)).xyz * vec3(cval);
    highp vec3 dotMaskWeights = mix(vec3(1.0, 1.0 - registers.DOTMASK, 1.0), vec3(1.0 - registers.DOTMASK, 1.0, 1.0 - registers.DOTMASK), vec3(floor(mod(gl_FragCoord.x, 2.0))));
    mul_res *= dotMaskWeights;
    mul_res = pow(mul_res, vec3(1.0 / registers.monitorgamma));
    return mul_res;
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
    highp float _738;
    if (uv_1.x >= 0.0)
    {
        _738 = maxs.x;
    }
    else
    {
        _738 = mins.x;
    }
    highp vec2 ref_coord;
    ref_coord.x = _738;
    highp float _751;
    if (uv_1.y >= 0.0)
    {
        _751 = maxs.y;
    }
    else
    {
        _751 = mins.y;
    }
    ref_coord.y = _751;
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
    highp vec2 _476;
    if (registers.ysize > 0.001000000047497451305389404296875)
    {
        _476 = vec2(registers.ysize, 1.0 / registers.ysize);
    }
    else
    {
        _476 = global.SourceSize.yw;
    }
    height = _476;
    highp vec2 _495;
    if (registers.xsize > 0.001000000047497451305389404296875)
    {
        _495 = vec2(registers.xsize, 1.0 / registers.xsize);
    }
    else
    {
        _495 = global.SourceSize.xz;
    }
    width = _495;
    SourceSize = vec4(width.x, height.x, width.y, height.y);
    highp vec2 _525;
    if (registers.invert_aspect > 0.5)
    {
        _525 = aspect.yx;
    }
    else
    {
        _525 = aspect;
    }
    g_aspect = _525;
    highp vec2 param_26 = uv;
    highp float param_27 = r2;
    highp vec2 param_28 = tilt;
    highp vec2 _1839 = h_warp(param_26, param_27, param_28);
    highp vec2 uvFC = mix(uv, _1839, vec2(global.h_curvature));
    highp vec2 param_29 = uv;
    highp float param_30 = rz_in;
    highp vec2 param_31 = vec2(0.0);
    highp vec2 _1851 = h_warp(param_29, param_30, param_31);
    highp vec2 uvIB = mix(uv, _1851, vec2(global.bz_inner_curve));
    highp vec2 param_32 = bezel_uv;
    highp float param_33 = rz;
    highp vec2 param_34 = vec2(0.0);
    highp vec2 _1865 = h_warp(param_32, param_33, param_34);
    highp vec2 uvMB = mix(bezel_uv, _1865, vec2(global.bz_outer_curve));
    highp vec2 uvOB = bezel_uv;
    uvFC = (uvFC * overscan) - content_position;
    highp vec4 param_35 = vec4(uvMB, uvOB);
    highp vec4 param_36 = vec4(MID_BZ, OUT_BZ);
    highp vec2 param_37 = vec2(global.bz_radius);
    highp vec2 param_38 = vec2(0.0040000001899898052215576171875, -0.0040000001899898052215576171875);
    highp vec2 _1903 = RoundedRectVec(param_35, param_36, param_37, param_38);
    highp vec2 area_out = _1903;
    highp vec2 b_uv = border_uv;
    highp vec4 border = texture(BORDER, b_uv);
    highp vec4 layer2 = texture(LAYER2, b_uv);
    if (global.bz_lights < 0.5)
    {
        highp vec4 _1926 = layer2;
        highp vec3 _1928 = _1926.xyz * global.layer2_dimming;
        layer2.x = _1928.x;
        layer2.y = _1928.y;
        layer2.z = _1928.z;
        highp vec4 _1938 = border;
        highp vec3 _1940 = _1938.xyz * global.border_dimming;
        border.x = _1940.x;
        border.y = _1940.y;
        border.z = _1940.z;
    }
    highp vec4 _1947 = border;
    highp vec3 _1955 = mix(_1947.xyz, layer2.xyz, vec3(layer2.w));
    border.x = _1955.x;
    border.y = _1955.y;
    border.z = _1955.z;
    highp vec3 ambi = texture(ambi_temporal_pass, b_uv).xyz;
    highp vec4 _1968 = border;
    highp vec3 _1976 = _1968.xyz * (ambi + vec3(global.border_weight));
    border.x = _1976.x;
    border.y = _1976.y;
    border.z = _1976.z;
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
    highp vec2 _2042 = RoundedRectVec(param_42, param_43, param_44, param_45);
    highp vec2 area_inn = _2042;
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
        highp vec2 _2097 = RoundedRectVec(param_46, param_47, param_48, param_49);
        highp vec2 rct = _2097;
        shine_content += vec3(max(0.0, global.bz_shine - (shine_size * length(uvIB + shine_position))) * rct.x);
        ambient_content += vec3(max(0.0, ambient - (amb_size * length(uvIB))) * rct.y);
    }
    else
    {
        highp vec2 param_50 = uvIB;
        highp vec2 param_51 = INN_BZ;
        highp float param_52 = global.bz_radius;
        highp vec2 param_53 = vec2(-0.0040000001899898052215576171875);
        highp float _2145 = RoundedRect(param_50, param_51, param_52, param_53);
        ambient_content += vec3(max(0.0, ambient - (amb_size * length(uvIB))) * _2145);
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
    highp float corner_1 = fsmoothstep(param_64, param_65, param_66);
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
        bezels += (((bz_color + Blur) * bezel_inner_area) * (0.25 * (1.0 + corner_1)));
        bezels += (mix(BZ_COLOR, border.xyz, vec3(global.bz_outer_transparent)) * bezel_outer_area);
    }
    else
    {
        highp vec2 param_69 = uvOB;
        highp vec2 param_70 = MID_BZ;
        highp float param_71 = global.bz_radius;
        highp vec2 param_72 = vec2(0.008000000379979610443115234375, -0.039999999105930328369140625);
        highp float _2431 = RoundedRect(param_69, param_70, param_71, param_72);
        highp vec2 param_73 = uvOB;
        highp vec2 param_74 = MID_BZ;
        highp float param_75 = global.bz_radius;
        highp vec2 param_76 = vec2(0.008000000379979610443115234375, -0.008000000379979610443115234375);
        highp float _2443 = RoundedRect(param_73, param_74, param_75, param_76);
        bezels -= ((BZ_COLOR * _2431) * _2443);
        bezels += (((BZ_COLOR + Blur) * bezel_inner_area) * (ambient_out * (0.5 + (0.25 * (1.0 - corner_1)))));
        bezels += (mix(BZ_COLOR * mix(ambient_out, 1.0, global.bz_transparent), border.xyz, vec3(global.bz_outer_transparent)) * bezel_outer_area);
    }
    bezels = mix(frame_content, bezels, vec3(area_inn.x));
    bezels = mix(bezels + ((border.xyz * bezel_inner_area) * global.bz_transparent), mix(bezels, border.xyz, vec3(border.w)), vec3(global.ub_border_top));
    FragColor = vec4(bezels, 1.0);
}

