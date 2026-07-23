#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp float AUTOCROP_MAX;
    highp float AUTOCROP_MIN;
    highp float AUTOCROP_SAMPLES;
    highp float AUTOCROP_SAMPLE_SIZE;
    highp float AUTOCROP_TRANSITION_SPEED;
    highp float AUTOCROP_STEADINESS;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D autocrop_precut;
uniform highp sampler2D autocrop_computeFeedback;
uniform highp sampler2D autocrop_precutFeedback;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

bool is_first_inside_rect(highp vec2 point, highp vec4 rect)
{
    highp vec2 bounded = clamp(point, rect.xy, rect.zw);
    return all(equal(point, bounded));
}

highp float rgb_to_gray(highp vec3 rgb)
{
    return dot(rgb, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
}

bool scene_changed(highp sampler2D pre_smp, highp sampler2D cur_smp, highp float threshold)
{
    highp vec3 pre_mip = textureLod(pre_smp, vec2(0.5), 20.0).xyz;
    highp vec3 cur_mip = textureLod(cur_smp, vec2(0.5), 20.0).xyz;
    highp vec3 param = pre_mip;
    highp float pre_v = rgb_to_gray(param);
    highp vec3 param_1 = cur_mip;
    highp float cur_v = rgb_to_gray(param_1);
    highp float diff_v = cur_v - pre_v;
    if (pre_v < 0.007843137718737125396728515625)
    {
        if (pre_v < cur_v)
        {
            return true;
        }
    }
    highp float diff_v_abs = abs(diff_v);
    if (diff_v_abs >= threshold)
    {
        return true;
    }
    return false;
}

highp float quasirandom(highp float n, highp float dmin, highp float dmax)
{
    highp float x = fract(n * 0.754877626895904541015625);
    return ((dmax - dmin) * x) + dmin;
}

highp float get_next_autocrop_amount(highp float max_autocrop_amount)
{
    highp float size_max = max(params.OriginalSize.x, params.OriginalSize.y);
    highp float next_line_step = 1.0 / size_max;
    highp vec2 d = (params.OriginalSize.zw * 0.5) * (1.0 + (global.AUTOCROP_MIN * 2.0));
    highp vec3 ref = textureLod(autocrop_precut, d, 0.0).xyz;
    highp float ref_lum = (ref.x + ref.y) + ref.z;
    highp float max_crop_lines = (size_max * (max_autocrop_amount - 1.0)) / (2.0 * max_autocrop_amount);
    for (highp float croppedlines = global.AUTOCROP_MIN; croppedlines < max_crop_lines; croppedlines += 1.0)
    {
        highp float fuzzy = global.AUTOCROP_SAMPLE_SIZE;
        highp vec3 smp_sum = vec3(0.0);
        highp float _199 = float(params.FrameCount);
        for (highp float x = _199; x < (float(params.FrameCount) + global.AUTOCROP_SAMPLES); x += 1.0)
        {
            highp float param = x;
            highp float param_1 = d.x;
            highp float param_2 = 1.0 - d.x;
            smp_sum += textureLod(autocrop_precut, vec2(quasirandom(param, param_1, param_2), 0.0 + (next_line_step * croppedlines)), fuzzy).xyz;
        }
        highp float line_lum = ((smp_sum.x + smp_sum.y) + smp_sum.z) / global.AUTOCROP_SAMPLES;
        if (abs(ref_lum - line_lum) > 0.0039215688593685626983642578125)
        {
            return size_max / (size_max - (croppedlines * 2.0));
        }
        smp_sum = vec3(0.0);
        highp float _266 = float(params.FrameCount);
        for (highp float x_1 = _266; x_1 < (float(params.FrameCount) + global.AUTOCROP_SAMPLES); x_1 += 1.0)
        {
            highp float param_3 = x_1;
            highp float param_4 = d.x;
            highp float param_5 = 1.0 - d.x;
            smp_sum += textureLod(autocrop_precut, vec2(quasirandom(param_3, param_4, param_5), 0.999989986419677734375 - (next_line_step * croppedlines)), fuzzy).xyz;
        }
        line_lum = ((smp_sum.x + smp_sum.y) + smp_sum.z) / global.AUTOCROP_SAMPLES;
        if (abs(ref_lum - line_lum) > 0.0039215688593685626983642578125)
        {
            return size_max / (size_max - (croppedlines * 2.0));
        }
        smp_sum = vec3(0.0);
        highp float _332 = float(params.FrameCount);
        for (highp float y = _332; y < (float(params.FrameCount) + global.AUTOCROP_SAMPLES); y += 1.0)
        {
            highp float param_6 = y;
            highp float param_7 = d.y;
            highp float param_8 = 1.0 - d.y;
            smp_sum += textureLod(autocrop_precut, vec2(0.0 + (next_line_step * croppedlines), quasirandom(param_6, param_7, param_8)), fuzzy).xyz;
        }
        line_lum = ((smp_sum.x + smp_sum.y) + smp_sum.z) / global.AUTOCROP_SAMPLES;
        if (abs(ref_lum - line_lum) > 0.0039215688593685626983642578125)
        {
            return size_max / (size_max - (croppedlines * 2.0));
        }
        smp_sum = vec3(0.0);
        highp float _397 = float(params.FrameCount);
        for (highp float y_1 = _397; y_1 < (float(params.FrameCount) + global.AUTOCROP_SAMPLES); y_1 += 1.0)
        {
            highp float param_9 = y_1;
            highp float param_10 = d.y;
            highp float param_11 = 1.0 - d.y;
            smp_sum += textureLod(autocrop_precut, vec2(0.999989986419677734375 - (next_line_step * croppedlines), quasirandom(param_9, param_10, param_11)), fuzzy).xyz;
        }
        line_lum = ((smp_sum.x + smp_sum.y) + smp_sum.z) / global.AUTOCROP_SAMPLES;
        if (abs(ref_lum - line_lum) > 0.0039215688593685626983642578125)
        {
            return size_max / (size_max - (croppedlines * 2.0));
        }
    }
    return max_autocrop_amount;
}

highp float get_autocrop()
{
    highp float previous_autocrop_amount = global.AUTOCROP_MAX + 1.0;
    if (float(params.FrameCount) < 30.0)
    {
        previous_autocrop_amount = global.AUTOCROP_MAX + 1.0;
    }
    else
    {
        previous_autocrop_amount = texture(autocrop_computeFeedback, vec2(0.125)).w;
    }
    highp float param = global.AUTOCROP_STEADINESS;
    highp float next_autocrop_amount;
    if (scene_changed(autocrop_precutFeedback, autocrop_precut, param))
    {
        highp float param_1 = global.AUTOCROP_MAX + 1.0;
        next_autocrop_amount = get_next_autocrop_amount(param_1);
        return next_autocrop_amount;
    }
    else
    {
        previous_autocrop_amount = texture(autocrop_computeFeedback, vec2(0.125)).w;
        highp float param_2 = previous_autocrop_amount;
        next_autocrop_amount = get_next_autocrop_amount(param_2);
        highp float r = mix(previous_autocrop_amount, next_autocrop_amount, global.AUTOCROP_TRANSITION_SPEED);
        return clamp(r, 1.0, global.AUTOCROP_MAX + 1.0);
    }
}

void main()
{
    highp vec2 param = vTexCoord;
    highp vec4 param_1 = vec4(0.115000002086162567138671875, 0.115000002086162567138671875, 0.13500000536441802978515625, 0.13500000536441802978515625);
    if (is_first_inside_rect(param, param_1))
    {
        if (global.AUTOCROP_MAX > 0.001000000047497451305389404296875)
        {
            FragColor.w = get_autocrop();
        }
    }
}

