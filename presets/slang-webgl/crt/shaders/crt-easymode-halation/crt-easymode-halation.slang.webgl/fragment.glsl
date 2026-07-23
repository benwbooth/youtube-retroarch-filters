#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    uint FrameCount;
    highp vec4 OriginalSize;
    highp vec4 ORIG_LINEARIZEDSize;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OutputSize;
    highp float GAMMA_OUTPUT;
    highp float SHARPNESS_H;
    highp float SHARPNESS_V;
    highp float MASK_TYPE;
    highp float MASK_STRENGTH_MIN;
    highp float MASK_STRENGTH_MAX;
    highp float MASK_SIZE;
    highp float SCANLINE_STRENGTH_MIN;
    highp float SCANLINE_STRENGTH_MAX;
    highp float SCANLINE_BEAM_MIN;
    highp float SCANLINE_BEAM_MAX;
    highp float GEOM_CURVATURE;
    highp float GEOM_WARP;
    highp float GEOM_CORNER_SIZE;
    highp float GEOM_CORNER_SMOOTH;
    highp float INTERLACING_TOGGLE;
    highp float HALATION;
    highp float DIFFUSION;
    highp float BRIGHTNESS;
};

uniform Push params;

uniform highp sampler2D ORIG_LINEARIZED;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec2 curve_coordinate(inout highp vec2 co, highp float curvature)
{
    highp vec2 curve = vec2(curvature, curvature * 0.75);
    highp vec2 co2 = (co + (co * curve)) - (curve / vec2(2.0));
    highp vec2 co_weight = (vec2(co.y, co.x) * 2.0) - vec2(1.0);
    co = mix(co, co2, co_weight * co_weight);
    return co;
}

highp float get_corner_weight(inout highp vec2 co, highp vec2 corner, highp float smoothfunc)
{
    co = min(co, vec2(1.0) - co) * vec2(1.0, 0.75);
    co = corner - min(co, corner);
    highp float corner_weight = clamp((corner.x - sqrt(dot(co, co))) * smoothfunc, 0.0, 1.0);
    corner_weight = mix(1.0, corner_weight, ceil(corner.x));
    return corner_weight;
}

highp float curve_distance(highp float x, highp float sharp)
{
    highp float x_step = step(0.5, x);
    highp float curve = 0.5 - (sqrt(0.25 - ((x - x_step) * (x - x_step))) * sign(0.5 - x));
    return mix(x, curve, sharp);
}

highp mat4 get_color_matrix(highp sampler2D tex, highp vec2 co, highp vec2 dx)
{
    return mat4(vec4(texture(tex, co - dx)), vec4(texture(tex, co)), vec4(texture(tex, co + dx)), vec4(texture(tex, co + (dx * 2.0))));
}

highp vec4 filter_lanczos(highp vec4 coeffs, highp mat4 color_matrix)
{
    highp vec4 col = color_matrix * coeffs;
    highp vec4 sample_min = min(color_matrix[1], color_matrix[2]);
    highp vec4 sample_max = max(color_matrix[1], color_matrix[2]);
    col = clamp(col, sample_min, sample_max);
    return col;
}

highp vec3 get_scanline_weight(highp float pos, highp float beam, highp float strength)
{
    highp float weight = 1.0 - pow((cos((pos * 2.0) * 3.1415927410125732421875) * 0.5) + 0.5, beam);
    weight = ((weight * strength) * 2.0) + (1.0 - strength);
    return vec3(weight);
}

void main()
{
    highp vec2 tex_size = params.SourceSize.xy;
    highp vec2 midpoint = vec2(0.5);
    highp float scan_offset = 0.0;
    highp float timer = vec2(float(global.FrameCount), float(global.FrameCount)).x;
    bool _268 = params.INTERLACING_TOGGLE > 0.5;
    bool _275;
    if (_268)
    {
        _275 = params.SourceSize.y >= 400.0;
    }
    else
    {
        _275 = _268;
    }
    if (_275)
    {
        tex_size.y *= 0.5;
        if (mod(timer, 2.0) > 0.0)
        {
            midpoint.y = 0.75;
            scan_offset = 0.5;
        }
        else
        {
            midpoint.y = 0.25;
        }
    }
    highp vec2 co = (vTexCoord * tex_size) * params.SourceSize.zw;
    highp vec2 param = co;
    highp float param_1 = params.GEOM_WARP;
    highp vec2 _307 = curve_coordinate(param, param_1);
    highp vec2 xy = _307;
    highp vec2 param_2 = co;
    highp float param_3 = params.GEOM_CURVATURE;
    highp vec2 _315 = curve_coordinate(param_2, param_3);
    highp vec2 param_4 = _315;
    highp vec2 param_5 = vec2(params.GEOM_CORNER_SIZE);
    highp float param_6 = params.GEOM_CORNER_SMOOTH;
    highp float _326 = get_corner_weight(param_4, param_5, param_6);
    highp float corner_weight = _326;
    xy *= (params.SourceSize.xy / tex_size);
    highp vec2 dx = vec2(1.0 / tex_size.x, 0.0);
    highp vec2 dy = vec2(0.0, 1.0 / tex_size.y);
    highp vec2 pix_co = (xy * tex_size) - midpoint;
    highp vec2 tex_co = (floor(pix_co) + midpoint) / tex_size;
    highp vec2 dist = fract(pix_co);
    highp float param_7 = dist.x;
    highp float param_8 = params.SHARPNESS_H * params.SHARPNESS_H;
    highp float curve_x = curve_distance(param_7, param_8);
    highp float param_9 = dist.y;
    highp float param_10 = params.SHARPNESS_V * params.SHARPNESS_V;
    highp float curve_y = curve_distance(param_9, param_10);
    highp vec4 coeffs_x = vec4(1.0 + curve_x, curve_x, 1.0 - curve_x, 2.0 - curve_x) * 3.1415927410125732421875;
    highp vec4 coeffs_y = vec4(1.0 + curve_y, curve_y, 1.0 - curve_y, 2.0 - curve_y) * 3.1415927410125732421875;
    coeffs_x = max(abs(coeffs_x), vec4(9.9999997473787516355514526367188e-06));
    coeffs_x = ((sin(coeffs_x) * 2.0) * sin(coeffs_x / vec4(2.0))) / (coeffs_x * coeffs_x);
    coeffs_x /= vec4(dot(coeffs_x, vec4(1.0)));
    coeffs_y = max(abs(coeffs_y), vec4(9.9999997473787516355514526367188e-06));
    coeffs_y = ((sin(coeffs_y) * 2.0) * sin(coeffs_y / vec4(2.0))) / (coeffs_y * coeffs_y);
    coeffs_y /= vec4(dot(coeffs_y, vec4(1.0)));
    highp vec2 param_11 = tex_co - dy;
    highp vec2 param_12 = dx;
    highp vec4 param_13 = coeffs_x;
    highp mat4 param_14 = get_color_matrix(ORIG_LINEARIZED, param_11, param_12);
    highp mat4 color_matrix;
    color_matrix[0] = filter_lanczos(param_13, param_14);
    highp vec2 param_15 = tex_co;
    highp vec2 param_16 = dx;
    highp vec4 param_17 = coeffs_x;
    highp mat4 param_18 = get_color_matrix(ORIG_LINEARIZED, param_15, param_16);
    color_matrix[1] = filter_lanczos(param_17, param_18);
    highp vec2 param_19 = tex_co + dy;
    highp vec2 param_20 = dx;
    highp vec4 param_21 = coeffs_x;
    highp mat4 param_22 = get_color_matrix(ORIG_LINEARIZED, param_19, param_20);
    color_matrix[2] = filter_lanczos(param_21, param_22);
    highp vec2 param_23 = tex_co + (dy * 2.0);
    highp vec2 param_24 = dx;
    highp vec4 param_25 = coeffs_x;
    highp mat4 param_26 = get_color_matrix(ORIG_LINEARIZED, param_23, param_24);
    color_matrix[3] = filter_lanczos(param_25, param_26);
    highp vec4 param_27 = coeffs_y;
    highp mat4 param_28 = color_matrix;
    highp vec3 col = filter_lanczos(param_27, param_28).xyz;
    highp vec3 diff = texture(Source, xy).xyz;
    highp float rgb_max = max(col.x, max(col.y, col.z));
    highp float sample_offset = (params.SourceSize.y * params.OutputSize.w) * 0.5;
    highp float scan_pos = (xy.y * tex_size.y) + scan_offset;
    highp float scan_strength = mix(params.SCANLINE_STRENGTH_MAX, params.SCANLINE_STRENGTH_MIN, rgb_max);
    highp float scan_beam = clamp(rgb_max * params.SCANLINE_BEAM_MAX, params.SCANLINE_BEAM_MIN, params.SCANLINE_BEAM_MAX);
    highp vec3 scan_weight = vec3(0.0);
    highp vec4 mask_config;
    if (params.MASK_TYPE == 1.0)
    {
        mask_config = vec4(2.0, 1.0, 1.0, 0.0);
    }
    else
    {
        if (params.MASK_TYPE == 2.0)
        {
            mask_config = vec4(3.0, 1.0, 1.0, 0.0);
        }
        else
        {
            if (params.MASK_TYPE == 3.0)
            {
                mask_config = vec4(2.099999904632568359375, 1.0, 1.0, 0.0);
            }
            else
            {
                if (params.MASK_TYPE == 4.0)
                {
                    mask_config = vec4(3.099999904632568359375, 1.0, 1.0, 0.0);
                }
                else
                {
                    if (params.MASK_TYPE == 5.0)
                    {
                        mask_config = vec4(2.0, 1.0, 1.0, 1.0);
                    }
                    else
                    {
                        if (params.MASK_TYPE == 6.0)
                        {
                            mask_config = vec4(3.0, 2.0, 1.0, 3.0);
                        }
                        else
                        {
                            if (params.MASK_TYPE == 7.0)
                            {
                                mask_config = vec4(3.0, 2.0, 2.0, 3.0);
                            }
                        }
                    }
                }
            }
        }
    }
    highp float mask_colors = floor(mask_config.x);
    highp float mask_dot_width = mask_config.y;
    highp float mask_dot_height = mask_config.z;
    highp float mask_stagger = mask_config.w;
    highp float mask_dither = fract(mask_config.x) * 10.0;
    highp vec2 mod_fac = floor(((vTexCoord * params.OutputSize.xy) * params.SourceSize.xy) / (params.SourceSize.xy * vec2(params.MASK_SIZE, mask_dot_height * params.MASK_SIZE)));
    int dot_no = int(mod((mod_fac.x + (mod(mod_fac.y, 2.0) * mask_stagger)) / mask_dot_width, mask_colors));
    highp float dither = mod(mod_fac.y + mod(floor(mod_fac.x / mask_colors), 2.0), 2.0);
    highp float mask_strength = mix(params.MASK_STRENGTH_MAX, params.MASK_STRENGTH_MIN, rgb_max);
    highp float mask_dark = 1.0 - mask_strength;
    highp float mask_bright = 1.0 + (mask_strength * 2.0);
    highp vec3 mask_weight;
    if (dot_no == 0)
    {
        mask_weight = mix(vec3(mask_bright), vec3(mask_bright, mask_dark, mask_dark), vec3(mask_colors - 2.0));
    }
    else
    {
        if (dot_no == 1)
        {
            mask_weight = mix(vec3(mask_dark), vec3(mask_dark, mask_bright, mask_dark), vec3(mask_colors - 2.0));
        }
        else
        {
            mask_weight = vec3(mask_dark, mask_dark, mask_bright);
        }
    }
    highp float mask_mul;
    if (dither > 0.89999997615814208984375)
    {
        mask_mul = mask_dark;
    }
    else
    {
        mask_mul = mask_bright;
    }
    mask_weight *= mix(1.0, mask_mul, mask_dither);
    mask_weight = mix(vec3(1.0), mask_weight, vec3(clamp(params.MASK_TYPE, 0.0, 1.0)));
    highp vec3 col2 = col * mask_weight;
    col2 *= params.BRIGHTNESS;
    highp float param_29 = scan_pos - sample_offset;
    highp float param_30 = scan_beam;
    highp float param_31 = scan_strength;
    scan_weight = get_scanline_weight(param_29, param_30, param_31);
    col = clamp(col2 * scan_weight, vec3(0.0), vec3(1.0));
    highp float param_32 = scan_pos;
    highp float param_33 = scan_beam;
    highp float param_34 = scan_strength;
    scan_weight = get_scanline_weight(param_32, param_33, param_34);
    col += clamp(col2 * scan_weight, vec3(0.0), vec3(1.0));
    highp float param_35 = scan_pos + sample_offset;
    highp float param_36 = scan_beam;
    highp float param_37 = scan_strength;
    scan_weight = get_scanline_weight(param_35, param_36, param_37);
    col += clamp(col2 * scan_weight, vec3(0.0), vec3(1.0));
    col /= vec3(3.0);
    col *= vec3(corner_weight);
    col += (((diff * mask_weight) * params.HALATION) * vec3(corner_weight));
    col += ((diff * params.DIFFUSION) * vec3(corner_weight));
    col = pow(col, vec3(1.0 / params.GAMMA_OUTPUT));
    FragColor = vec4(col, 1.0);
}

