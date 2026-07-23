#version 300 es
precision highp float;
precision highp int;

struct lines_t
{
    highp float upper_sample_y;
    highp float lower_sample_y;
    highp float upper_distance_y;
    highp float lower_distance_y;
};

const vec3 _93[2] = vec3[](vec3(1.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0));
const vec3 _112[3] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0));
const vec3 _130[4] = vec3[](vec3(1.0, 0.0, 0.0), vec3(1.0, 1.0, 0.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 0.0, 1.0));
const vec3 _146[5] = vec3[](vec3(1.0, 0.0, 0.0), vec3(1.0, 0.0, 1.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 1.0, 0.0));
const vec3 _170[3] = vec3[](vec3(1.0, 0.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 0.0, 1.0));
const vec3 _182[4] = vec3[](vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 0.0, 0.0));
const vec3 _194[5] = vec3[](vec3(0.0, 0.0, 1.0), vec3(1.0, 0.0, 1.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 1.0, 0.0));

struct UBO
{
    highp mat4 MVP;
};

uniform UBO _1015;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float MaxSpotSize;
    highp float MinSpotSize;
    highp float OddFieldFirst;
    highp float OverscanHorizontal;
    highp float OverscanVertical;
    highp float MaskType;
    highp float SubpixelMaskPattern;
    highp float SubpixelPattern;
    highp float DynamicMaskTriads;
    highp float OutputGamma;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 viewportCoord;

lines_t get_doubled_lines(highp float v, highp vec4 sourceSize)
{
    highp float upper_distance_y = (ceil((2.0 * (v * sourceSize.y)) - 0.5) + 0.5) - (2.0 * (v * sourceSize.y));
    highp float lower_distance_y = upper_distance_y - 1.0;
    highp float upper_sample_y = (ceil((v * sourceSize.y) + 0.25) - 0.5) * sourceSize.w;
    highp float lower_sample_y = (ceil((v * sourceSize.y) - 0.25) - 0.5) * sourceSize.w;
    return lines_t(upper_sample_y, lower_sample_y, upper_distance_y, lower_distance_y);
}

highp vec3 scanlines(lines_t lines, highp float u)
{
    highp vec3 upper_sample = textureLod(Source, vec2(u, lines.upper_sample_y), 0.0).xyz;
    highp vec3 upper_width_rcp = vec3(1.0) / (vec3(params.MinSpotSize * params.MaxSpotSize) - (sqrt(upper_sample) * ((params.MinSpotSize * params.MaxSpotSize) - params.MaxSpotSize)));
    highp vec3 upper_y = clamp(upper_width_rcp * abs(lines.upper_distance_y), vec3(0.0), vec3(1.0));
    highp vec3 upper_value = (upper_sample * upper_width_rcp) * (((upper_y * upper_y) * ((upper_y * 2.0) - vec3(3.0))) + vec3(1.0));
    highp vec3 lower_sample = textureLod(Source, vec2(u, lines.lower_sample_y), 0.0).xyz;
    highp vec3 lower_width_rcp = vec3(1.0) / (vec3(params.MinSpotSize * params.MaxSpotSize) - (sqrt(lower_sample) * ((params.MinSpotSize * params.MaxSpotSize) - params.MaxSpotSize)));
    highp vec3 lower_y = clamp(lower_width_rcp * abs(lines.lower_distance_y), vec3(0.0), vec3(1.0));
    highp vec3 lower_value = (lower_sample * lower_width_rcp) * (((lower_y * lower_y) * ((lower_y * 2.0) - vec3(3.0))) + vec3(1.0));
    return (upper_value + lower_value) * params.MaxSpotSize;
}

lines_t get_closest_lines(highp float v, highp vec4 sourceSize)
{
    highp float upper_sample_y = round(v * sourceSize.y) + 0.5;
    highp float lower_sample_y = upper_sample_y - 1.0;
    highp float upper_distance_y = upper_sample_y - (v * sourceSize.y);
    highp float lower_distance_y = upper_distance_y - 1.0;
    upper_sample_y *= sourceSize.w;
    lower_sample_y *= sourceSize.w;
    return lines_t(upper_sample_y, lower_sample_y, upper_distance_y, lower_distance_y);
}

lines_t get_even_lines(highp float v, highp vec4 sourceSize)
{
    highp float upper_sample_y = (ceil(((0.5 * v) * sourceSize.y) - 0.25) * 2.0) + 0.5;
    highp float lower_sample_y = upper_sample_y - 2.0;
    highp float upper_distance_y = 0.5 * (upper_sample_y - (v * sourceSize.y));
    highp float lower_distance_y = upper_distance_y - 1.0;
    upper_sample_y *= sourceSize.w;
    lower_sample_y *= sourceSize.w;
    return lines_t(upper_sample_y, lower_sample_y, upper_distance_y, lower_distance_y);
}

lines_t get_odd_lines(highp float v, highp vec4 sourceSize)
{
    highp float upper_sample_y = (ceil(((0.5 * v) * sourceSize.y) + 0.25) * 2.0) - 0.5;
    highp float lower_sample_y = upper_sample_y - 2.0;
    highp float upper_distance_y = 0.5 * (upper_sample_y - (v * sourceSize.y));
    highp float lower_distance_y = upper_distance_y - 1.0;
    upper_sample_y *= sourceSize.w;
    lower_sample_y *= sourceSize.w;
    return lines_t(upper_sample_y, lower_sample_y, upper_distance_y, lower_distance_y);
}

highp vec4 subpixel_aperture_grille(highp vec2 coord, highp vec4 output_size, highp float subpixel_pattern, highp float pixels_per_triad)
{
    highp float x = coord.x * output_size.x;
    highp vec3 mask = vec3(1.0);
    highp float mask_coverage = 1.0;
    if (subpixel_pattern == 0.0)
    {
        if (pixels_per_triad == 2.0)
        {
            mask = _93[int(mod(x, 2.0))];
            mask_coverage = 2.0;
        }
        else
        {
            if (pixels_per_triad == 3.0)
            {
                mask = _112[int(mod(x, 3.0))];
                mask_coverage = 3.0;
            }
            else
            {
                if (pixels_per_triad == 4.0)
                {
                    mask = _130[int(mod(x, 4.0))];
                    mask_coverage = 2.0;
                }
                else
                {
                    if (pixels_per_triad == 5.0)
                    {
                        mask = _146[int(mod(x, 5.0))];
                        mask_coverage = 2.5;
                    }
                }
            }
        }
    }
    else
    {
        if (pixels_per_triad == 2.0)
        {
            mask = _93[int(mod(x, 2.0))];
            mask_coverage = 2.0;
        }
        else
        {
            if (pixels_per_triad == 3.0)
            {
                mask = _170[int(mod(x, 3.0))];
                mask_coverage = 3.0;
            }
            else
            {
                if (pixels_per_triad == 4.0)
                {
                    mask = _182[int(mod(x, 4.0))];
                    mask_coverage = 2.0;
                }
                else
                {
                    if (pixels_per_triad == 5.0)
                    {
                        mask = _194[int(mod(x, 5.0))];
                        mask_coverage = 2.5;
                    }
                }
            }
        }
    }
    return vec4(mask, mask_coverage);
}

highp vec3 blend_mask(highp vec3 mask, highp vec3 pixel_value, highp float mask_coverage)
{
    highp vec3 a = clamp((pixel_value - vec3(1.0)) / vec3(1.0 - mask_coverage), vec3(0.0), pixel_value);
    highp vec3 b = clamp((vec3(1.0) - (pixel_value * mask_coverage)) / vec3(1.0 - mask_coverage), vec3(0.0), pixel_value);
    return ((a * mask_coverage) * mask) + b;
}

highp vec4 dynamic_aperture_grille(highp vec2 coord, highp vec4 output_size, highp float mask_triads)
{
    highp float kernel_radius = (3.0 * mask_triads) * output_size.z;
    highp float x = (3.0 * mask_triads) * coord.x;
    highp vec3 mask = vec3(0.0);
    if (kernel_radius < 0.5)
    {
        highp float x1 = clamp((x - round(x)) / kernel_radius, -1.0, 1.0);
        highp vec3 p0 = _170[int(mod(round(x) - 1.0, 3.0) + 0.001000000047497451305389404296875)];
        highp vec3 p1 = p0.zxy;
        mask = (p0 + p1) + ((p1 - p0) * (x1 + (sin(3.1415927410125732421875 * x1) / 3.1415927410125732421875)));
        mask *= 0.5;
    }
    else
    {
        if (kernel_radius < 1.0)
        {
            highp float x1_1 = clamp((x - (floor(x) + 0.0)) / kernel_radius, -1.0, 1.0);
            highp float x2 = clamp((x - (floor(x) + 1.0)) / kernel_radius, -1.0, 1.0);
            highp vec3 p0_1 = _170[int(mod(floor(x) - 1.0, 3.0) + 0.001000000047497451305389404296875)];
            highp vec3 p1_1 = p0_1.zxy;
            highp vec3 p2 = p1_1.zxy;
            mask = ((p0_1 + p2) + ((p1_1 - p0_1) * (x1_1 + (sin(3.1415927410125732421875 * x1_1) / 3.1415927410125732421875)))) + ((p2 - p1_1) * (x2 + (sin(3.1415927410125732421875 * x2) / 3.1415927410125732421875)));
            mask *= 0.5;
        }
        else
        {
            highp float x1_2 = clamp((x - (round(x) - 1.0)) / kernel_radius, -1.0, 1.0);
            highp float x2_1 = clamp((x - (round(x) + 0.0)) / kernel_radius, -1.0, 1.0);
            highp float x3 = clamp((x - (round(x) + 1.0)) / kernel_radius, -1.0, 1.0);
            highp vec3 p0_2 = _170[int(mod(round(x) - 2.0, 3.0) + 0.001000000047497451305389404296875)];
            highp vec3 p1_2 = p0_2.zxy;
            highp vec3 p2_1 = p1_2.zxy;
            highp vec3 p3 = p2_1.zxy;
            mask = (((p0_2 + p3) + ((p1_2 - p0_2) * (x1_2 + (sin(3.1415927410125732421875 * x1_2) / 3.1415927410125732421875)))) + ((p2_1 - p1_2) * (x2_1 + (sin(3.1415927410125732421875 * x2_1) / 3.1415927410125732421875)))) + ((p3 - p2_1) * (x3 + (sin(3.1415927410125732421875 * x3) / 3.1415927410125732421875)));
            mask *= 0.5;
        }
    }
    return vec4(mask, 3.0);
}

highp vec3 linear_to_srgb(inout highp vec3 rgb)
{
    rgb = clamp(rgb, vec3(0.0), vec3(1.0));
    bvec3 cutoff = lessThan(rgb, vec3(0.003130800090730190277099609375));
    highp vec3 higher = (vec3(1.05499994754791259765625) * pow(rgb, vec3(0.4166666567325592041015625))) - vec3(0.054999999701976776123046875);
    highp vec3 lower = rgb * vec3(12.9200000762939453125);
    return vec3(cutoff.x ? lower.x : higher.x, cutoff.y ? lower.y : higher.y, cutoff.z ? lower.z : higher.z);
}

highp vec3 linear_to_gamma(inout highp vec3 rgb)
{
    rgb = clamp(rgb, vec3(0.0), vec3(1.0));
    return pow(rgb, vec3(0.4545454680919647216796875));
}

void main()
{
    highp vec3 value = vec3(0.0);
    bool _792 = params.OddFieldFirst == 3.0;
    bool _799;
    if (_792)
    {
        _799 = params.SourceSize.y < 350.0;
    }
    else
    {
        _799 = _792;
    }
    if (_799)
    {
        highp float param = vTexCoord.y;
        highp vec4 param_1 = params.SourceSize;
        lines_t lines = get_doubled_lines(param, param_1);
        lines_t param_2 = lines;
        highp float param_3 = vTexCoord.x;
        value = scanlines(param_2, param_3);
    }
    else
    {
        bool _823 = params.OddFieldFirst == 4.0;
        bool _830;
        if (!_823)
        {
            _830 = params.OddFieldFirst == 3.0;
        }
        else
        {
            _830 = _823;
        }
        bool _838;
        if (!_830)
        {
            _838 = params.SourceSize.y <= 300.0;
        }
        else
        {
            _838 = _830;
        }
        if (_838)
        {
            highp float param_4 = vTexCoord.y;
            highp vec4 param_5 = params.SourceSize;
            lines_t lines_1 = get_closest_lines(param_4, param_5);
            lines_t param_6 = lines_1;
            highp float param_7 = vTexCoord.x;
            value = scanlines(param_6, param_7);
        }
        else
        {
            if (params.OddFieldFirst == 2.0)
            {
                highp float param_8 = vTexCoord.y;
                highp vec4 param_9 = params.SourceSize;
                lines_t lines_even = get_even_lines(param_8, param_9);
                highp float param_10 = vTexCoord.y;
                highp vec4 param_11 = params.SourceSize;
                lines_t lines_odd = get_odd_lines(param_10, param_11);
                lines_t param_12 = lines_even;
                highp float param_13 = vTexCoord.x;
                lines_t param_14 = lines_odd;
                highp float param_15 = vTexCoord.x;
                value = (scanlines(param_12, param_13) + scanlines(param_14, param_15)) * 0.5;
            }
            else
            {
                if (((params.FrameCount + uint(params.OddFieldFirst == 1.0)) % 2u) == 0u)
                {
                    highp float param_16 = vTexCoord.y;
                    highp vec4 param_17 = params.SourceSize;
                    lines_t lines_2 = get_odd_lines(param_16, param_17);
                    lines_t param_18 = lines_2;
                    highp float param_19 = vTexCoord.x;
                    value = scanlines(param_18, param_19);
                }
                else
                {
                    highp float param_20 = vTexCoord.y;
                    highp vec4 param_21 = params.SourceSize;
                    lines_t lines_3 = get_even_lines(param_20, param_21);
                    lines_t param_22 = lines_3;
                    highp float param_23 = vTexCoord.x;
                    value = scanlines(param_22, param_23);
                }
            }
        }
    }
    if (params.MaskType == 1.0)
    {
        highp vec2 param_24 = vTexCoord;
        highp vec4 param_25 = params.OutputSize;
        highp float param_26 = params.SubpixelPattern;
        highp float param_27 = params.SubpixelMaskPattern;
        highp vec4 mask = subpixel_aperture_grille(param_24, param_25, param_26, param_27);
        highp vec3 param_28 = mask.xyz;
        highp vec3 param_29 = value;
        highp float param_30 = mask.w;
        value = blend_mask(param_28, param_29, param_30);
    }
    else
    {
        if (params.MaskType == 2.0)
        {
            highp vec2 param_31 = vTexCoord;
            highp vec4 param_32 = params.OutputSize;
            highp float param_33 = params.DynamicMaskTriads;
            highp vec4 mask_1 = dynamic_aperture_grille(param_31, param_32, param_33);
            highp vec3 param_34 = mask_1.xyz;
            highp vec3 param_35 = value;
            highp float param_36 = mask_1.w;
            value = blend_mask(param_34, param_35, param_36);
        }
    }
    if (params.OutputGamma < 0.5)
    {
        highp vec3 param_37 = value;
        highp vec3 _997 = linear_to_srgb(param_37);
        value = _997;
    }
    else
    {
        highp vec3 param_38 = value;
        highp vec3 _1001 = linear_to_gamma(param_38);
        value = _1001;
    }
    FragColor.x = value.x;
    FragColor.y = value.y;
    FragColor.z = value.z;
}

