#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
    vec4 OriginalHistorySize1;
    float color_toggle;
    float pixel_size;
    float pixel_softness;
    float sharpening_amount;
    float integer_mode;
    float video_scale;
    float baseline_alpha;
    float grey_balance;
    float response_time;
    float brightness_mode;
    float sharp_mode;
    float pixel_shape;
    float palette;
    float auto_soften;
};

uniform Push registers;

out float video_scale_factor;
out vec2 scale_bounds;
layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 original_coord;
out vec2 dot_size;
out vec2 one_texel;
out vec2 screen_bounds;
out vec2 tx_coord;
out vec2 tx_to_px;
out vec2 dot_size_in_px;
out float effective_softness;
out float aa_compensation_factor;

float intersect_line_segment(float pixel_start, float pixel_end, float dot_start, float dot_end)
{
    float overlap_start = max(pixel_start, dot_start);
    float overlap_end = min(pixel_end, dot_end);
    return max(overlap_end - overlap_start, 0.0);
}

float intersect_rect_area(vec4 px_square, vec4 rect)
{
    vec2 bl = max(px_square.xy, rect.xy);
    vec2 tr = min(px_square.zw, rect.zw);
    vec2 coverage = max(tr - bl, vec2(0.0));
    return coverage.x * coverage.y;
}

float calculate_coverage_at_point(vec2 tx_coord_f, float pixel_size, float pixel_softness, float sharpening_amount, float pixel_shape, float sharp_mode)
{
    vec2 pixel_center = tx_coord_f - vec2(0.5);
    vec4 pixel_rect = vec4(pixel_center - vec2(0.5), pixel_center + vec2(0.5));
    vec2 dot_size_in_px_1 = vec2(pixel_size);
    vec4 dot_rect = vec4((-dot_size_in_px_1) * 0.5, dot_size_in_px_1 * 0.5);
    float param = pixel_rect.x;
    float param_1 = pixel_rect.z;
    float param_2 = dot_rect.x;
    float param_3 = dot_rect.z;
    float x_coverage = intersect_line_segment(param, param_1, param_2, param_3);
    float param_4 = pixel_rect.y;
    float param_5 = pixel_rect.w;
    float param_6 = dot_rect.y;
    float param_7 = dot_rect.w;
    float y_coverage = intersect_line_segment(param_4, param_5, param_6, param_7);
    float rect_linear = x_coverage * y_coverage;
    float rect_sharpened;
    if (sharp_mode < 0.5)
    {
        float sharp_factor = 1.0 / max(pixel_softness, 0.001000000047497451305389404296875);
        rect_sharpened = pow(x_coverage, sharp_factor) * pow(y_coverage, sharp_factor);
    }
    else
    {
        float sigmoid_strength = 10.0 / max(pixel_softness, 0.001000000047497451305389404296875);
        float x_sharp = 1.0 / (1.0 + exp((-sigmoid_strength) * (x_coverage - 0.5)));
        float y_sharp = 1.0 / (1.0 + exp((-sigmoid_strength) * (y_coverage - 0.5)));
        rect_sharpened = x_sharp * y_sharp;
    }
    float rect_coverage = mix(rect_linear, rect_sharpened, sharpening_amount);
    vec4 param_8 = pixel_rect;
    vec4 param_9 = dot_rect;
    float circ_linear = intersect_rect_area(param_8, param_9);
    float circ_sharpened;
    if (sharp_mode < 0.5)
    {
        circ_sharpened = pow(circ_linear, 1.0 / max(pixel_softness, 0.001000000047497451305389404296875));
    }
    else
    {
        float sigmoid_strength_1 = 10.0 / max(pixel_softness, 0.001000000047497451305389404296875);
        circ_sharpened = 1.0 / (1.0 + exp((-sigmoid_strength_1) * (circ_linear - 0.5)));
    }
    float circ_coverage = mix(circ_linear, circ_sharpened, sharpening_amount);
    return mix(circ_coverage, rect_coverage, pixel_shape);
}

float sample_average_coverage(float pixel_size, float pixel_softness, float sharpening_amount, float pixel_shape, float sharp_mode)
{
    float total = 0.0;
    for (int y = 0; y < 4; y++)
    {
        for (int x = 0; x < 4; x++)
        {
            vec2 sample_pos = vec2((-0.375) + (float(x) * 0.25), (-0.375) + (float(y) * 0.25));
            vec2 param = sample_pos;
            float param_1 = pixel_size;
            float param_2 = pixel_softness;
            float param_3 = sharpening_amount;
            float param_4 = pixel_shape;
            float param_5 = sharp_mode;
            total += calculate_coverage_at_point(param, param_1, param_2, param_3, param_4, param_5);
        }
    }
    return total / 16.0;
}

void main()
{
    if (registers.integer_mode > 0.5)
    {
        if (registers.integer_mode > 1.5)
        {
            video_scale_factor = registers.video_scale;
        }
        else
        {
            video_scale_factor = floor(registers.OutputSize.y * registers.SourceSize.w);
        }
        vec2 scaled_video_out = registers.SourceSize.xy * vec2(video_scale_factor);
        scale_bounds = scaled_video_out / registers.OutputSize.xy;
        gl_Position = global.MVP * Position;
        vTexCoord = TexCoord * 1.00010001659393310546875;
        original_coord = TexCoord;
        dot_size = registers.SourceSize.zw;
        one_texel = vec2(1.0) / (registers.SourceSize.xy * video_scale_factor);
        screen_bounds = scale_bounds;
        tx_coord = vec2(0.0);
        tx_to_px = vec2(0.0);
        dot_size_in_px = vec2(0.0);
    }
    else
    {
        video_scale_factor = 1.0;
        scale_bounds = vec2(1.0);
        gl_Position = global.MVP * Position;
        vTexCoord = TexCoord;
        original_coord = TexCoord;
        tx_coord = TexCoord * registers.SourceSize.xy;
        tx_to_px = registers.OutputSize.xy / registers.SourceSize.xy;
        dot_size_in_px = tx_to_px * registers.pixel_size;
        dot_size = vec2(0.0);
        one_texel = vec2(0.0);
        screen_bounds = vec2(1.0);
    }
    effective_softness = registers.pixel_softness;
    bool _417 = registers.auto_soften > 0.5;
    bool _423;
    if (_417)
    {
        _423 = registers.integer_mode < 0.5;
    }
    else
    {
        _423 = _417;
    }
    if (_423)
    {
        vec2 scale = registers.OutputSize.xy / registers.SourceSize.xy;
        vec2 fract_scale = fract(scale);
        float fract_factor = max(0.5 - abs(fract_scale.x - 0.5), 0.5 - abs(fract_scale.y - 0.5));
        effective_softness += (fract_factor * 4.0);
    }
    if (registers.integer_mode < 0.5)
    {
        float param = 0.800000011920928955078125;
        float param_1 = 0.800000011920928955078125;
        float param_2 = 1.0;
        float param_3 = 1.0;
        float param_4 = registers.sharp_mode;
        float ref_brightness = sample_average_coverage(param, param_1, param_2, param_3, param_4);
        float param_5 = registers.pixel_size;
        float param_6 = effective_softness;
        float param_7 = registers.sharpening_amount;
        float param_8 = registers.pixel_shape;
        float param_9 = registers.sharp_mode;
        float cur_brightness = sample_average_coverage(param_5, param_6, param_7, param_8, param_9);
        float _492;
        if (registers.sharp_mode < 0.5)
        {
            _492 = 2.7999999523162841796875;
        }
        else
        {
            _492 = mix(2.5, 1.60000002384185791015625, registers.pixel_shape);
        }
        float base_comp = _492;
        float brightness_ratio = ref_brightness / max(cur_brightness, 0.001000000047497451305389404296875);
        float _512;
        if (registers.pixel_size > 0.800000011920928955078125)
        {
            _512 = pow(registers.pixel_size / 0.800000011920928955078125, 0.62000000476837158203125);
        }
        else
        {
            _512 = 1.0;
        }
        float size_comp = _512;
        float _525;
        if (effective_softness > 1.0)
        {
            _525 = pow(effective_softness, 0.4440000057220458984375);
        }
        else
        {
            _525 = 1.0;
        }
        float softness_comp = _525;
        float _537;
        if (registers.sharp_mode < 0.5)
        {
            _537 = mix(0.85699999332427978515625, 1.0, registers.sharpening_amount);
        }
        else
        {
            _537 = mix(1.5, 1.0, registers.sharpening_amount);
        }
        float sharpening_comp = _537;
        bool _552 = registers.sharp_mode >= 0.5;
        bool _558;
        if (_552)
        {
            _558 = registers.pixel_shape > 1.0;
        }
        else
        {
            _558 = _552;
        }
        float _559;
        if (_558)
        {
            _559 = 1.0 + ((registers.pixel_shape - 1.0) * 0.666999995708465576171875);
        }
        else
        {
            _559 = 1.0;
        }
        float shape_comp = _559;
        aa_compensation_factor = ((((base_comp * brightness_ratio) * size_comp) * softness_comp) * sharpening_comp) * shape_comp;
    }
    else
    {
        aa_compensation_factor = 1.0;
    }
}

