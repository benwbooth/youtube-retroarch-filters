#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 OutputSize;
    uint FrameCount;
    float ASPECT;
    float MASK_TYPE;
    float MASK_INTENSITY;
    float TVL;
};

uniform Push config;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float maskAR;
out float units_x_total;
out float units_y_total;
out float mask_intensity;
out vec2 pixels_per_unit;
out float peak_mask_value;
out float avg_mask_gain;
out float peak_mask_gain;
mat3 XYZ_TO_sRGB;
mat3 XYZ_TO_BT2020;
mat3 XYZ_TO_AdobeRGB;
mat3 XYZ_TO_DCIP3;
mat3 XYZ_TO_NTSC;
mat3 XYZ_TO_NTSC_J;
mat3 XYZ_TO_EBU;
mat3 XYZ_TO_SMPTE_C;
mat3 sRGB_TO_XYZ;
mat3 DCIP3_TO_XYZ;
mat3 NTSC_TO_XYZ;
mat3 NTSC_J_TO_XYZ;
mat3 EBU_TO_XYZ;
mat3 SMPTE_C_TO_XYZ;
mat3 BT2020_TO_XYZ;
mat3 XYZ_TO_LMS;
mat3 LMS_TO_XYZ;
mat3 RGB_TO_YIQ;
mat3 YIQ_TO_RGB;
mat3 RGB_TO_YPbPr;
mat3 YPbPr_TO_RGB;
mat3 RGB_TO_YCbCr;
mat3 YCbCr_TO_RGB;
mat3 ParkerCCorrection;
mat3 Parker9300Correction;

float derive_mask_sigma_value(float tvl, float output_height)
{
    float height_scale = 2160.0 / max(output_height, 1.1920928955078125e-07);
    float tvl_4k_equivalent = tvl * height_scale;
    return mix(0.5, 2.0, (tvl_4k_equivalent - 100.0) / 500.0);
}

vec2 derive_mask_sigma()
{
    float param = max(config.TVL, 1.0);
    float param_1 = config.OutputSize.y;
    return vec2(derive_mask_sigma_value(param, param_1));
}

vec2 derive_effective_mask_sigma()
{
    vec2 sigma = derive_mask_sigma();
    if (config.MASK_TYPE >= 1.5)
    {
        sigma *= 0.625;
    }
    return sigma;
}

float cyclicDist(float x, float center, float period)
{
    float d = abs(x - center);
    return min(d, period - d);
}

float slot_vertical_bias()
{
    return 0.0;
}

float slotFamilyWeight(float vcycle, float center, float sigma_v)
{
    float param = vcycle;
    float param_1 = center;
    float param_2 = 3.0;
    float dist_to_segment = max(cyclicDist(param, param_1, param_2) - 0.5, 0.0);
    return exp((((-0.5) * dist_to_segment) * dist_to_segment) / (sigma_v * sigma_v));
}

vec3 compute_mask_point_sample(float x_units, float y_units, vec2 sigma, float mask_type)
{
    if (mask_type < 0.5)
    {
        float cycle = mod(x_units - 0.5, 6.0);
        float param = cycle;
        float param_1 = 0.0;
        float param_2 = 6.0;
        float dr = cyclicDist(param, param_1, param_2);
        float param_3 = cycle;
        float param_4 = 2.0;
        float param_5 = 6.0;
        float dg = cyclicDist(param_3, param_4, param_5);
        float param_6 = cycle;
        float param_7 = 4.0;
        float param_8 = 6.0;
        float db = cyclicDist(param_6, param_7, param_8);
        return vec3(exp((((-0.5) * dr) * dr) / (sigma.x * sigma.x)), exp((((-0.5) * dg) * dg) / (sigma.x * sigma.x)), exp((((-0.5) * db) * db) / (sigma.x * sigma.x)));
    }
    if (mask_type < 1.5)
    {
        float cycle_1 = mod(x_units - 0.5, 12.0);
        float vcycle = mod(y_units - 0.5, 3.0);
        float sigma_v = sigma.y;
        float vertical_bias = slot_vertical_bias();
        float param_9 = vcycle;
        float param_10 = 0.5 + vertical_bias;
        float param_11 = sigma_v;
        float wA = slotFamilyWeight(param_9, param_10, param_11);
        float param_12 = vcycle;
        float param_13 = 2.0 - vertical_bias;
        float param_14 = sigma_v;
        float wB = slotFamilyWeight(param_12, param_13, param_14);
        float param_15 = cycle_1;
        float param_16 = 0.0;
        float param_17 = 12.0;
        float dR0 = cyclicDist(param_15, param_16, param_17);
        float param_18 = cycle_1;
        float param_19 = 2.0;
        float param_20 = 12.0;
        float dG0 = cyclicDist(param_18, param_19, param_20);
        float param_21 = cycle_1;
        float param_22 = 4.0;
        float param_23 = 12.0;
        float dB0 = cyclicDist(param_21, param_22, param_23);
        vec3 familyA = vec3(exp((((-0.5) * dR0) * dR0) / (sigma.x * sigma.x)), exp((((-0.5) * dG0) * dG0) / (sigma.x * sigma.x)), exp((((-0.5) * dB0) * dB0) / (sigma.x * sigma.x)));
        float param_24 = cycle_1;
        float param_25 = 6.0;
        float param_26 = 12.0;
        float dR1 = cyclicDist(param_24, param_25, param_26);
        float param_27 = cycle_1;
        float param_28 = 8.0;
        float param_29 = 12.0;
        float dG1 = cyclicDist(param_27, param_28, param_29);
        float param_30 = cycle_1;
        float param_31 = 10.0;
        float param_32 = 12.0;
        float dB1 = cyclicDist(param_30, param_31, param_32);
        vec3 familyB = vec3(exp((((-0.5) * dR1) * dR1) / (sigma.x * sigma.x)), exp((((-0.5) * dG1) * dG1) / (sigma.x * sigma.x)), exp((((-0.5) * dB1) * dB1) / (sigma.x * sigma.x)));
        float brightness_ratio = sqrt(1.0 + (sigma.y * sigma.y));
        return ((familyA * wA) + (familyB * wB)) / vec3(brightness_ratio);
    }
    float cycle_2 = mod(x_units - 0.5, 6.0);
    float vcycle_1 = mod(y_units - 1.0, 4.0);
    float param_33 = vcycle_1;
    float param_34 = 0.0;
    float param_35 = 4.0;
    float w0 = exp(((-0.5) * pow(cyclicDist(param_33, param_34, param_35), 2.0)) / (sigma.y * sigma.y));
    float param_36 = vcycle_1;
    float param_37 = 2.0;
    float param_38 = 4.0;
    float w2 = exp(((-0.5) * pow(cyclicDist(param_36, param_37, param_38), 2.0)) / (sigma.y * sigma.y));
    float param_39 = cycle_2;
    float param_40 = 0.0;
    float param_41 = 6.0;
    float dR0_1 = cyclicDist(param_39, param_40, param_41);
    float param_42 = cycle_2;
    float param_43 = 2.0;
    float param_44 = 6.0;
    float dG0_1 = cyclicDist(param_42, param_43, param_44);
    float param_45 = cycle_2;
    float param_46 = 4.0;
    float param_47 = 6.0;
    float dB0_1 = cyclicDist(param_45, param_46, param_47);
    vec3 rgb0 = vec3(exp((((-0.5) * dR0_1) * dR0_1) / (sigma.x * sigma.x)), exp((((-0.5) * dG0_1) * dG0_1) / (sigma.x * sigma.x)), exp((((-0.5) * dB0_1) * dB0_1) / (sigma.x * sigma.x)));
    float param_48 = cycle_2;
    float param_49 = 1.0;
    float param_50 = 6.0;
    float dB2 = cyclicDist(param_48, param_49, param_50);
    float param_51 = cycle_2;
    float param_52 = 3.0;
    float param_53 = 6.0;
    float dR2 = cyclicDist(param_51, param_52, param_53);
    float param_54 = cycle_2;
    float param_55 = 5.0;
    float param_56 = 6.0;
    float dG2 = cyclicDist(param_54, param_55, param_56);
    vec3 rgb2 = vec3(exp((((-0.5) * dR2) * dR2) / (sigma.x * sigma.x)), exp((((-0.5) * dG2) * dG2) / (sigma.x * sigma.x)), exp((((-0.5) * dB2) * dB2) / (sigma.x * sigma.x)));
    float brightness_ratio_1 = sqrt(1.0 + (sigma.y * sigma.y));
    return ((rgb0 * w0) + (rgb2 * w2)) / vec3(brightness_ratio_1);
}

float compute_peak_mask_value(vec2 sigma, float mask_type)
{
    float period_x = 6.0;
    float period_y = 1.0;
    int samples_x = 96;
    int samples_y = 1;
    if (mask_type < 0.5)
    {
        samples_x = 144;
    }
    else
    {
        if (mask_type < 1.5)
        {
            period_x = 12.0;
            period_y = 3.0;
            samples_x = 216;
            samples_y = 72;
        }
        else
        {
            period_y = 4.0;
            samples_x = 144;
            samples_y = 96;
        }
    }
    float peak = 0.0;
    for (int j = 0; j < samples_y; j++)
    {
        float y_units = (float(j) + 0.5) * (period_y / float(samples_y));
        for (int i = 0; i < samples_x; i++)
        {
            float x_units = (float(i) + 0.5) * (period_x / float(samples_x));
            float param = x_units;
            float param_1 = y_units;
            vec2 param_2 = sigma;
            float param_3 = mask_type;
            vec3 mask_color = compute_mask_point_sample(param, param_1, param_2, param_3);
            peak = max(peak, max(mask_color.x, max(mask_color.y, mask_color.z)));
        }
    }
    return max(peak, 1.1920928955078125e-07);
}

vec3 average_mask_color(vec2 pixels_per_unit_1, vec2 sigma, float peak_mask_value_1)
{
    float passthrough_threshold_x;
    bool passthrough;
    if (config.MASK_TYPE < 0.5)
    {
        passthrough_threshold_x = 0.3333333432674407958984375;
        passthrough = pixels_per_unit_1.x < passthrough_threshold_x;
    }
    else
    {
        float passthrough_threshold_y;
        if (config.MASK_TYPE < 1.5)
        {
            passthrough_threshold_x = 0.16666667163372039794921875;
            passthrough_threshold_y = 0.666666686534881591796875;
            bool _1985 = pixels_per_unit_1.x < passthrough_threshold_x;
            bool _1992;
            if (_1985)
            {
                _1992 = pixels_per_unit_1.y < passthrough_threshold_y;
            }
            else
            {
                _1992 = _1985;
            }
            passthrough = _1992;
        }
        else
        {
            passthrough_threshold_x = 0.3333333432674407958984375;
            passthrough_threshold_y = 0.5;
            bool _1997 = pixels_per_unit_1.x < passthrough_threshold_x;
            bool _2004;
            if (_1997)
            {
                _2004 = pixels_per_unit_1.y < passthrough_threshold_y;
            }
            else
            {
                _2004 = _1997;
            }
            passthrough = _2004;
        }
    }
    if (passthrough)
    {
        return vec3(1.0);
    }
    float period_x = 6.0;
    float period_y = 1.0;
    int samples_x = 96;
    int samples_y = 1;
    if (config.MASK_TYPE < 0.5)
    {
        samples_x = 144;
    }
    else
    {
        if (config.MASK_TYPE < 1.5)
        {
            period_x = 12.0;
            period_y = 3.0;
            samples_x = 216;
            samples_y = 72;
        }
        else
        {
            period_y = 4.0;
            samples_x = 144;
            samples_y = 96;
        }
    }
    vec3 avg_mask_unnormalized = vec3(0.0);
    float sample_count = float(samples_x * samples_y);
    for (int j = 0; j < samples_y; j++)
    {
        float y_units = (float(j) + 0.5) * (period_y / float(samples_y));
        for (int i = 0; i < samples_x; i++)
        {
            float x_units = (float(i) + 0.5) * (period_x / float(samples_x));
            float param = x_units;
            float param_1 = y_units;
            vec2 param_2 = sigma;
            float param_3 = config.MASK_TYPE;
            avg_mask_unnormalized += compute_mask_point_sample(param, param_1, param_2, param_3);
        }
    }
    avg_mask_unnormalized /= vec3(max(sample_count, 1.0));
    return avg_mask_unnormalized / vec3(peak_mask_value_1);
}

vec3 integrate_aperture_grille_numerical(float x_min, float x_max, float sigma_x, int samples)
{
    vec3 sum = vec3(0.0);
    float _step = (x_max - x_min) / float(samples);
    for (int i = 0; i < samples; i++)
    {
        float x = x_min + ((float(i) + 0.5) * _step);
        float param = mod(x - 0.5, 6.0);
        float param_1 = 0.0;
        float param_2 = 6.0;
        float dr = cyclicDist(param, param_1, param_2);
        float param_3 = mod(x - 0.5, 6.0);
        float param_4 = 2.0;
        float param_5 = 6.0;
        float dg = cyclicDist(param_3, param_4, param_5);
        float param_6 = mod(x - 0.5, 6.0);
        float param_7 = 4.0;
        float param_8 = 6.0;
        float db = cyclicDist(param_6, param_7, param_8);
        sum.x += exp((((-0.5) * dr) * dr) / (sigma_x * sigma_x));
        sum.y += exp((((-0.5) * dg) * dg) / (sigma_x * sigma_x));
        sum.z += exp((((-0.5) * db) * db) / (sigma_x * sigma_x));
    }
    return sum / vec3(float(samples));
}

vec3 integrate_slot_mask_numerical(float x_min, float x_max, float y_min, float y_max, float sigma_x, float sigma_v, int samples_x, int samples_y)
{
    vec2 family_weights = vec2(0.0);
    float step_y = (y_max - y_min) / float(samples_y);
    for (int j = 0; j < samples_y; j++)
    {
        float y = y_min + ((float(j) + 0.5) * step_y);
        float vc = mod(y - 0.5, 3.0);
        float vertical_bias = slot_vertical_bias();
        float param = vc;
        float param_1 = 0.5 + vertical_bias;
        float param_2 = sigma_v;
        float wA = slotFamilyWeight(param, param_1, param_2);
        float param_3 = vc;
        float param_4 = 2.0 - vertical_bias;
        float param_5 = sigma_v;
        float wB = slotFamilyWeight(param_3, param_4, param_5);
        family_weights += vec2(wA, wB);
    }
    family_weights /= vec2(float(samples_y));
    float step_x = (x_max - x_min) / float(samples_x);
    vec3 familyA = vec3(0.0);
    vec3 familyB = vec3(0.0);
    for (int i = 0; i < samples_x; i++)
    {
        float x = x_min + ((float(i) + 0.5) * step_x);
        float cycle = mod(x - 0.5, 12.0);
        float param_6 = cycle;
        float param_7 = 0.0;
        float param_8 = 12.0;
        float dR0 = cyclicDist(param_6, param_7, param_8);
        float param_9 = cycle;
        float param_10 = 2.0;
        float param_11 = 12.0;
        float dG0 = cyclicDist(param_9, param_10, param_11);
        float param_12 = cycle;
        float param_13 = 4.0;
        float param_14 = 12.0;
        float dB0 = cyclicDist(param_12, param_13, param_14);
        familyA += vec3(exp((((-0.5) * dR0) * dR0) / (sigma_x * sigma_x)), exp((((-0.5) * dG0) * dG0) / (sigma_x * sigma_x)), exp((((-0.5) * dB0) * dB0) / (sigma_x * sigma_x)));
        float param_15 = cycle;
        float param_16 = 6.0;
        float param_17 = 12.0;
        float dR1 = cyclicDist(param_15, param_16, param_17);
        float param_18 = cycle;
        float param_19 = 8.0;
        float param_20 = 12.0;
        float dG1 = cyclicDist(param_18, param_19, param_20);
        float param_21 = cycle;
        float param_22 = 10.0;
        float param_23 = 12.0;
        float dB1 = cyclicDist(param_21, param_22, param_23);
        familyB += vec3(exp((((-0.5) * dR1) * dR1) / (sigma_x * sigma_x)), exp((((-0.5) * dG1) * dG1) / (sigma_x * sigma_x)), exp((((-0.5) * dB1) * dB1) / (sigma_x * sigma_x)));
    }
    familyA /= vec3(float(samples_x));
    familyB /= vec3(float(samples_x));
    return (familyA * family_weights.x) + (familyB * family_weights.y);
}

vec3 integrate_shadow_mask_numerical(float x_min, float x_max, float y_min, float y_max, float sigma_x, float sigma_y, int samples_x, int samples_y)
{
    vec2 v_weights = vec2(0.0);
    float step_y = (y_max - y_min) / float(samples_y);
    for (int j = 0; j < samples_y; j++)
    {
        float y = y_min + ((float(j) + 0.5) * step_y);
        float vc = mod(y - 1.0, 4.0);
        float param = vc;
        float param_1 = 0.0;
        float param_2 = 4.0;
        float w0 = exp(((-0.5) * pow(cyclicDist(param, param_1, param_2), 2.0)) / (sigma_y * sigma_y));
        float param_3 = vc;
        float param_4 = 2.0;
        float param_5 = 4.0;
        float w2 = exp(((-0.5) * pow(cyclicDist(param_3, param_4, param_5), 2.0)) / (sigma_y * sigma_y));
        v_weights += vec2(w0, w2);
    }
    v_weights /= vec2(float(samples_y));
    float step_x = (x_max - x_min) / float(samples_x);
    vec3 row0 = vec3(0.0);
    vec3 row2 = vec3(0.0);
    for (int i = 0; i < samples_x; i++)
    {
        float x = x_min + ((float(i) + 0.5) * step_x);
        float cycle = mod(x - 0.5, 6.0);
        float param_6 = cycle;
        float param_7 = 0.0;
        float param_8 = 6.0;
        float dR0 = cyclicDist(param_6, param_7, param_8);
        float param_9 = cycle;
        float param_10 = 2.0;
        float param_11 = 6.0;
        float dG0 = cyclicDist(param_9, param_10, param_11);
        float param_12 = cycle;
        float param_13 = 4.0;
        float param_14 = 6.0;
        float dB0 = cyclicDist(param_12, param_13, param_14);
        row0 += vec3(exp((((-0.5) * dR0) * dR0) / (sigma_x * sigma_x)), exp((((-0.5) * dG0) * dG0) / (sigma_x * sigma_x)), exp((((-0.5) * dB0) * dB0) / (sigma_x * sigma_x)));
        float param_15 = cycle;
        float param_16 = 1.0;
        float param_17 = 6.0;
        float dB2 = cyclicDist(param_15, param_16, param_17);
        float param_18 = cycle;
        float param_19 = 3.0;
        float param_20 = 6.0;
        float dR2 = cyclicDist(param_18, param_19, param_20);
        float param_21 = cycle;
        float param_22 = 5.0;
        float param_23 = 6.0;
        float dG2 = cyclicDist(param_21, param_22, param_23);
        row2 += vec3(exp((((-0.5) * dR2) * dR2) / (sigma_x * sigma_x)), exp((((-0.5) * dG2) * dG2) / (sigma_x * sigma_x)), exp((((-0.5) * dB2) * dB2) / (sigma_x * sigma_x)));
    }
    row0 /= vec3(float(samples_x));
    row2 /= vec3(float(samples_x));
    return (row0 * v_weights.x) + (row2 * v_weights.y);
}

vec3 compute_mask(vec2 screen_uv, float units_x_total_1, float units_y_total_1, vec2 pixels_per_unit_1, vec2 sigma, float peak_mask_value_1)
{
    float x_units = screen_uv.x * units_x_total_1;
    float y_units = screen_uv.y * units_y_total_1;
    float passthrough_threshold_x;
    float passthrough_threshold_y;
    if (config.MASK_TYPE < 0.5)
    {
        passthrough_threshold_x = 0.3333333432674407958984375;
        passthrough_threshold_y = 0.0;
    }
    else
    {
        if (config.MASK_TYPE < 1.5)
        {
            passthrough_threshold_x = 0.16666667163372039794921875;
            passthrough_threshold_y = 0.666666686534881591796875;
        }
        else
        {
            passthrough_threshold_x = 0.3333333432674407958984375;
            passthrough_threshold_y = 0.5;
        }
    }
    bool _1552 = pixels_per_unit_1.x >= passthrough_threshold_x;
    bool _1558;
    if (_1552)
    {
        _1558 = pixels_per_unit_1.x < 1.0;
    }
    else
    {
        _1558 = _1552;
    }
    bool use_integration_x = _1558;
    bool _1563 = pixels_per_unit_1.y >= passthrough_threshold_y;
    bool _1569;
    if (_1563)
    {
        _1569 = pixels_per_unit_1.y < 1.0;
    }
    else
    {
        _1569 = _1563;
    }
    bool use_integration_y = _1569;
    bool passthrough_x = pixels_per_unit_1.x < passthrough_threshold_x;
    bool passthrough_y = pixels_per_unit_1.y < passthrough_threshold_y;
    float pixel_width_units = 1.0 / max(pixels_per_unit_1.x, 1.1920928955078125e-07);
    float pixel_height_units = 1.0 / max(pixels_per_unit_1.y, 1.1920928955078125e-07);
    float x_min = x_units - (pixel_width_units * 0.5);
    float x_max = x_units + (pixel_width_units * 0.5);
    float y_min = y_units - (pixel_height_units * 0.5);
    float y_max = y_units + (pixel_height_units * 0.5);
    vec3 mask_color;
    if (config.MASK_TYPE < 0.5)
    {
        if (passthrough_x)
        {
            mask_color = vec3(1.0);
        }
        else
        {
            if (use_integration_x)
            {
                int samples = int(clamp(pixel_width_units * 6.0, 6.0, 24.0));
                float param = x_min;
                float param_1 = x_max;
                float param_2 = sigma.x;
                int param_3 = samples;
                mask_color = integrate_aperture_grille_numerical(param, param_1, param_2, param_3);
            }
            else
            {
                float param_4 = x_units;
                float param_5 = y_units;
                vec2 param_6 = sigma;
                float param_7 = config.MASK_TYPE;
                mask_color = compute_mask_point_sample(param_4, param_5, param_6, param_7);
            }
        }
    }
    else
    {
        if (config.MASK_TYPE < 1.5)
        {
            if (passthrough_x && passthrough_y)
            {
                mask_color = vec3(1.0);
            }
            else
            {
                if (use_integration_x || use_integration_y)
                {
                    int samples_x = int(clamp(pixel_width_units * 6.0, 6.0, 24.0));
                    int samples_y = int(clamp(pixel_height_units * 4.0, 4.0, 16.0));
                    float sigma_v = sigma.y;
                    float param_8 = x_min;
                    float param_9 = x_max;
                    float param_10 = y_min;
                    float param_11 = y_max;
                    float param_12 = sigma.x;
                    float param_13 = sigma_v;
                    int param_14 = samples_x;
                    int param_15 = samples_y;
                    mask_color = integrate_slot_mask_numerical(param_8, param_9, param_10, param_11, param_12, param_13, param_14, param_15);
                    float brightness_ratio = sqrt(1.0 + (sigma.y * sigma.y));
                    mask_color /= vec3(brightness_ratio);
                }
                else
                {
                    float param_16 = x_units;
                    float param_17 = y_units;
                    vec2 param_18 = sigma;
                    float param_19 = config.MASK_TYPE;
                    mask_color = compute_mask_point_sample(param_16, param_17, param_18, param_19);
                }
            }
        }
        else
        {
            if (passthrough_x && passthrough_y)
            {
                mask_color = vec3(1.0);
            }
            else
            {
                if (use_integration_x || use_integration_y)
                {
                    int samples_x_1 = int(clamp(pixel_width_units * 6.0, 6.0, 24.0));
                    int samples_y_1 = int(clamp(pixel_height_units * 4.0, 4.0, 16.0));
                    float param_20 = x_min;
                    float param_21 = x_max;
                    float param_22 = y_min;
                    float param_23 = y_max;
                    float param_24 = sigma.x;
                    float param_25 = sigma.y;
                    int param_26 = samples_x_1;
                    int param_27 = samples_y_1;
                    mask_color = integrate_shadow_mask_numerical(param_20, param_21, param_22, param_23, param_24, param_25, param_26, param_27);
                    float brightness_ratio_1 = sqrt(1.0 + (sigma.y * sigma.y));
                    mask_color /= vec3(brightness_ratio_1);
                }
                else
                {
                    float param_28 = x_units;
                    float param_29 = y_units;
                    vec2 param_30 = sigma;
                    float param_31 = config.MASK_TYPE;
                    mask_color = compute_mask_point_sample(param_28, param_29, param_30, param_31);
                }
            }
        }
    }
    mask_color /= vec3(peak_mask_value_1);
    return mask_color;
}

float compute_peak_mask_gain(float units_x_total_1, float units_y_total_1, vec2 pixels_per_unit_1, float mask_intensity_1, vec2 sigma, float peak_mask_value_1)
{
    float passthrough_threshold_x;
    bool passthrough;
    if (config.MASK_TYPE < 0.5)
    {
        passthrough_threshold_x = 0.3333333432674407958984375;
        passthrough = pixels_per_unit_1.x < passthrough_threshold_x;
    }
    else
    {
        float passthrough_threshold_y;
        if (config.MASK_TYPE < 1.5)
        {
            passthrough_threshold_x = 0.16666667163372039794921875;
            passthrough_threshold_y = 0.666666686534881591796875;
            bool _1814 = pixels_per_unit_1.x < passthrough_threshold_x;
            bool _1821;
            if (_1814)
            {
                _1821 = pixels_per_unit_1.y < passthrough_threshold_y;
            }
            else
            {
                _1821 = _1814;
            }
            passthrough = _1821;
        }
        else
        {
            passthrough_threshold_x = 0.3333333432674407958984375;
            passthrough_threshold_y = 0.5;
            bool _1826 = pixels_per_unit_1.x < passthrough_threshold_x;
            bool _1833;
            if (_1826)
            {
                _1833 = pixels_per_unit_1.y < passthrough_threshold_y;
            }
            else
            {
                _1833 = _1826;
            }
            passthrough = _1833;
        }
    }
    if (passthrough)
    {
        return 1.0;
    }
    float period_x = 6.0;
    float period_y = 1.0;
    bool _1842 = config.MASK_TYPE >= 0.5;
    bool _1848;
    if (_1842)
    {
        _1848 = config.MASK_TYPE < 1.5;
    }
    else
    {
        _1848 = _1842;
    }
    if (_1848)
    {
        period_x = 12.0;
        period_y = 3.0;
    }
    else
    {
        if (config.MASK_TYPE >= 1.5)
        {
            period_x = 6.0;
            period_y = 4.0;
        }
    }
    int samples_x = int(clamp(floor((pixels_per_unit_1.x * period_x) + 0.5), 2.0, 77.0));
    int samples_y = int(clamp(floor((pixels_per_unit_1.y * period_y) + 0.5), 2.0, 58.0));
    float max_sum = 0.0;
    for (int j = 0; j < samples_y; j++)
    {
        float y_units = (float(j) + 0.5) * (period_y / float(samples_y));
        float v = y_units / max(units_y_total_1, 1.1920928955078125e-07);
        for (int i = 0; i < samples_x; i++)
        {
            float x_units = (float(i) + 0.5) * (period_x / float(samples_x));
            float u = x_units / max(units_x_total_1, 1.1920928955078125e-07);
            vec2 param = vec2(u, v);
            float param_1 = units_x_total_1;
            float param_2 = units_y_total_1;
            vec2 param_3 = pixels_per_unit_1;
            vec2 param_4 = sigma;
            float param_5 = peak_mask_value_1;
            vec3 mask_color = compute_mask(param, param_1, param_2, param_3, param_4, param_5);
            float sum = (mask_color.x + mask_color.y) + mask_color.z;
            max_sum = max(max_sum, sum);
        }
    }
    float blended_sum = mix(3.0, max_sum, mask_intensity_1);
    return blended_sum / 3.0;
}

void main()
{
    XYZ_TO_sRGB = mat3(vec3(3.2406253814697265625, -0.968930721282958984375, 0.055710099637508392333984375), vec3(-1.53720796108245849609375, 1.87585604190826416015625, -0.20402109622955322265625), vec3(-0.4986285865306854248046875, 0.0415174998342990875244140625, 1.056995868682861328125));
    XYZ_TO_BT2020 = mat3(vec3(1.7166500091552734375, -0.66667997837066650390625, 0.01764000020921230316162109375), vec3(-0.355670988559722900390625, 1.61648094654083251953125, -0.0427710004150867462158203125), vec3(-0.253365993499755859375, 0.01576899923384189605712890625, 0.94210302829742431640625));
    XYZ_TO_AdobeRGB = mat3(vec3(2.0415899753570556640625, -0.969240009784698486328125, 0.01343999989330768585205078125), vec3(-0.565010011196136474609375, 1.87597000598907470703125, -0.11835999786853790283203125), vec3(-0.3447299897670745849609375, 0.041560001671314239501953125, 1.01516997814178466796875));
    XYZ_TO_DCIP3 = mat3(vec3(2.49349689483642578125, -0.8294889926910400390625, 0.0358459986746311187744140625), vec3(-0.931384027004241943359375, 1.76266396045684814453125, -0.076172001659870147705078125), vec3(-0.4027110040187835693359375, 0.02362499944865703582763671875, 0.95688498020172119140625));
    XYZ_TO_NTSC = mat3(vec3(1.90999996662139892578125, -0.98500001430511474609375, 0.0579999983310699462890625), vec3(-0.532000005245208740234375, 2.0, -0.1180000007152557373046875), vec3(-0.28799998760223388671875, 0.0280000008642673492431640625, 0.897000014781951904296875));
    XYZ_TO_NTSC_J = mat3(vec3(3.3770000934600830078125, -1.1342999935150146484375, 0.0601000003516674041748046875), vec3(-1.46089994907379150390625, 1.9974000453948974609375, -0.1787000000476837158203125), vec3(-0.53659999370574951171875, 0.05933000147342681884765625, 0.79379999637603759765625));
    XYZ_TO_EBU = mat3(vec3(3.0634000301361083984375, -0.96920001506805419921875, 0.067900002002716064453125), vec3(-1.3933999538421630859375, 1.87600004673004150390625, -0.228799998760223388671875), vec3(-0.4758000075817108154296875, 0.0416000001132488250732421875, 1.06910002231597900390625));
    XYZ_TO_SMPTE_C = mat3(vec3(3.506000041961669921875, -1.0690000057220458984375, 0.05629999935626983642578125), vec3(-1.739799976348876953125, 1.97780001163482666015625, -0.1969999969005584716796875), vec3(-0.544099986553192138671875, 0.0351000018417835235595703125, 1.049900054931640625));
    sRGB_TO_XYZ = mat3(vec3(0.4124000072479248046875, 0.2125999927520751953125, 0.01930000074207782745361328125), vec3(0.3576000034809112548828125, 0.715200006961822509765625, 0.119199998676776885986328125), vec3(0.1805000007152557373046875, 0.072200000286102294921875, 0.950500011444091796875));
    DCIP3_TO_XYZ = mat3(vec3(0.4866000115871429443359375, 0.2290000021457672119140625, 0.0), vec3(0.2657000124454498291015625, 0.691699981689453125, 0.0450999997556209564208984375), vec3(0.19820000231266021728515625, 0.07930000126361846923828125, 1.043900012969970703125));
    NTSC_TO_XYZ = mat3(vec3(0.60699999332427978515625, 0.2989999949932098388671875, 0.0), vec3(0.17299999296665191650390625, 0.586000025272369384765625, 0.06599999964237213134765625), vec3(0.20000000298023223876953125, 0.115000002086162567138671875, 1.11699998378753662109375));
    NTSC_J_TO_XYZ = mat3(vec3(0.39649999141693115234375, 0.22460000216960906982421875, 0.0205000005662441253662109375), vec3(0.3118999898433685302734375, 0.6740000247955322265625, 0.12809999287128448486328125), vec3(0.24469999969005584716796875, 0.10140000283718109130859375, 1.26400005817413330078125));
    EBU_TO_XYZ = mat3(vec3(0.430599987506866455078125, 0.22200000286102294921875, 0.02019999921321868896484375), vec3(0.3411000072956085205078125, 0.706600010395050048828125, 0.12919999659061431884765625), vec3(0.178499996662139892578125, 0.07140000164508819580078125, 0.939300000667572021484375));
    SMPTE_C_TO_XYZ = mat3(vec3(0.3935000002384185791015625, 0.21240000426769256591796875, 0.0186999998986721038818359375), vec3(0.365299999713897705078125, 0.70109999179840087890625, 0.1119000017642974853515625), vec3(0.19120000302791595458984375, 0.086599998176097869873046875, 0.9584000110626220703125));
    BT2020_TO_XYZ = mat3(vec3(0.637000024318695068359375, 0.2626999914646148681640625, 0.0), vec3(0.1446000039577484130859375, 0.677999973297119140625, 0.02810000069439411163330078125), vec3(0.16889999806880950927734375, 0.0593000017106533050537109375, 1.06099998950958251953125));
    XYZ_TO_LMS = mat3(vec3(0.89509999752044677734375, -0.750199973583221435546875, 0.0388999991118907928466796875), vec3(0.2664000093936920166015625, 1.71350002288818359375, -0.06849999725818634033203125), vec3(-0.16140000522136688232421875, 0.0366999991238117218017578125, 1.02960002422332763671875));
    LMS_TO_XYZ = mat3(vec3(0.986992895603179931640625, 0.4323053061962127685546875, -0.00852870009839534759521484375), vec3(-0.14705429971218109130859375, 0.518360316753387451171875, 0.0400427989661693572998046875), vec3(0.15996269881725311279296875, 0.049291200935840606689453125, 0.968486726284027099609375));
    RGB_TO_YIQ = mat3(vec3(0.2989999949932098388671875, 0.595899999141693115234375, 0.21150000393390655517578125), vec3(0.58700001239776611328125, -0.2745999991893768310546875, -0.522700011730194091796875), vec3(0.114000000059604644775390625, -0.3212999999523162841796875, 0.3111999928951263427734375));
    YIQ_TO_RGB = mat3(vec3(1.0), vec3(0.95599997043609619140625, -0.272000014781951904296875, -1.10599994659423828125), vec3(0.620999991893768310546875, -0.647000014781951904296875, 1.70299994945526123046875));
    RGB_TO_YPbPr = mat3(vec3(0.2989999949932098388671875, -0.16873599588871002197265625, 0.5), vec3(0.58700001239776611328125, -0.3312639892101287841796875, -0.418687999248504638671875), vec3(0.114000000059604644775390625, 0.5, -0.081312000751495361328125));
    YPbPr_TO_RGB = mat3(vec3(1.0), vec3(0.0, -0.3441359996795654296875, 1.77199995517730712890625), vec3(1.401999950408935546875, -0.71413600444793701171875, 0.0));
    RGB_TO_YCbCr = mat3(vec3(0.2125999927520751953125, -0.114600002765655517578125, 0.5), vec3(0.715200006961822509765625, -0.385399997234344482421875, -0.4541999995708465576171875), vec3(0.072200000286102294921875, 0.5, -0.0458000004291534423828125));
    YCbCr_TO_RGB = mat3(vec3(1.0), vec3(0.0, -0.1872999966144561767578125, 1.85559999942779541015625), vec3(1.574800014495849609375, -0.468100011348724365234375, 0.0));
    ParkerCCorrection = mat3(vec3(1.29030001163482666015625, -0.0035999999381601810455322265625, 0.03170000016689300537109375), vec3(-0.2703000009059906005859375, 0.951499998569488525390625, 0.19799999892711639404296875), vec3(-0.01989999972283840179443359375, 0.0520999990403652191162109375, 1.1663000583648681640625));
    Parker9300Correction = mat3(vec3(1.54680001735687255859375, -0.0186999998986721038818359375, 0.009499999694526195526123046875), vec3(-0.1976999938488006591796875, 0.89600002765655517578125, 0.223100006580352783203125), vec3(-0.34909999370574951171875, 0.122599996626377105712890625, 1.21350002288818359375));
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    float _2122;
    if (config.ASPECT < 0.5)
    {
        _2122 = 1.33333337306976318359375;
    }
    else
    {
        float _2130;
        if (config.ASPECT < 1.5)
        {
            _2130 = 1.77777779102325439453125;
        }
        else
        {
            _2130 = (config.ASPECT < 2.5) ? 1.25 : 1.60000002384185791015625;
        }
        _2122 = _2130;
    }
    maskAR = _2122;
    float tvl = max(config.TVL, 1.0);
    units_x_total = tvl * 6.0;
    if (config.MASK_TYPE < 0.5)
    {
        units_y_total = tvl;
    }
    else
    {
        if (config.MASK_TYPE < 1.5)
        {
            units_y_total = (tvl / maskAR) * 2.5;
        }
        else
        {
            units_y_total = (tvl / maskAR) * 6.0;
        }
    }
    mask_intensity = config.MASK_INTENSITY * 0.00999999977648258209228515625;
    pixels_per_unit = config.OutputSize.xy / vec2(units_x_total, units_y_total);
    vec2 sigma = derive_effective_mask_sigma();
    vec2 param = sigma;
    float param_1 = config.MASK_TYPE;
    peak_mask_value = compute_peak_mask_value(param, param_1);
    vec2 param_2 = pixels_per_unit;
    vec2 param_3 = sigma;
    float param_4 = peak_mask_value;
    vec3 avg_mask = average_mask_color(param_2, param_3, param_4);
    vec3 avg_mask_rgb = mix(vec3(1.0), avg_mask, vec3(mask_intensity));
    avg_mask_gain = dot(avg_mask_rgb, vec3(0.3333333432674407958984375));
    float param_5 = units_x_total;
    float param_6 = units_y_total;
    vec2 param_7 = pixels_per_unit;
    float param_8 = mask_intensity;
    vec2 param_9 = sigma;
    float param_10 = peak_mask_value;
    peak_mask_gain = compute_peak_mask_gain(param_5, param_6, param_7, param_8, param_9, param_10);
}

