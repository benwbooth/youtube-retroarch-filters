#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 OutputSize;
    uint FrameCount;
    highp float ASPECT;
    highp float MASK_TYPE;
    highp float MASK_INTENSITY;
    highp float TVL;
};

uniform Push config;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp float units_x_total;
in highp float units_y_total;
in highp vec2 pixels_per_unit;
in highp float peak_mask_value;
in highp float mask_intensity;
in highp float avg_mask_gain;
in highp float peak_mask_gain;
layout(location = 0) out highp vec4 FragColor;
in highp float maskAR;
highp mat3 XYZ_TO_sRGB;
highp mat3 XYZ_TO_BT2020;
highp mat3 XYZ_TO_AdobeRGB;
highp mat3 XYZ_TO_DCIP3;
highp mat3 XYZ_TO_NTSC;
highp mat3 XYZ_TO_NTSC_J;
highp mat3 XYZ_TO_EBU;
highp mat3 XYZ_TO_SMPTE_C;
highp mat3 sRGB_TO_XYZ;
highp mat3 DCIP3_TO_XYZ;
highp mat3 NTSC_TO_XYZ;
highp mat3 NTSC_J_TO_XYZ;
highp mat3 EBU_TO_XYZ;
highp mat3 SMPTE_C_TO_XYZ;
highp mat3 BT2020_TO_XYZ;
highp mat3 XYZ_TO_LMS;
highp mat3 LMS_TO_XYZ;
highp mat3 RGB_TO_YIQ;
highp mat3 YIQ_TO_RGB;
highp mat3 RGB_TO_YPbPr;
highp mat3 YPbPr_TO_RGB;
highp mat3 RGB_TO_YCbCr;
highp mat3 YCbCr_TO_RGB;
highp mat3 ParkerCCorrection;
highp mat3 Parker9300Correction;

highp float derive_mask_sigma_value(highp float tvl, highp float output_height)
{
    highp float height_scale = 2160.0 / max(output_height, 1.1920928955078125e-07);
    highp float tvl_4k_equivalent = tvl * height_scale;
    return mix(0.5, 2.0, (tvl_4k_equivalent - 100.0) / 500.0);
}

highp vec2 derive_mask_sigma()
{
    highp float param = max(config.TVL, 1.0);
    highp float param_1 = config.OutputSize.y;
    return vec2(derive_mask_sigma_value(param, param_1));
}

highp vec2 derive_effective_mask_sigma()
{
    highp vec2 sigma = derive_mask_sigma();
    if (config.MASK_TYPE >= 1.5)
    {
        sigma *= 0.625;
    }
    return sigma;
}

highp float cyclicDist(highp float x, highp float center, highp float period)
{
    highp float d = abs(x - center);
    return min(d, period - d);
}

highp vec3 integrate_aperture_grille_numerical(highp float x_min, highp float x_max, highp float sigma_x, int samples)
{
    highp vec3 sum = vec3(0.0);
    highp float _step = (x_max - x_min) / float(samples);
    for (int i = 0; i < samples; i++)
    {
        highp float x = x_min + ((float(i) + 0.5) * _step);
        highp float param = mod(x - 0.5, 6.0);
        highp float param_1 = 0.0;
        highp float param_2 = 6.0;
        highp float dr = cyclicDist(param, param_1, param_2);
        highp float param_3 = mod(x - 0.5, 6.0);
        highp float param_4 = 2.0;
        highp float param_5 = 6.0;
        highp float dg = cyclicDist(param_3, param_4, param_5);
        highp float param_6 = mod(x - 0.5, 6.0);
        highp float param_7 = 4.0;
        highp float param_8 = 6.0;
        highp float db = cyclicDist(param_6, param_7, param_8);
        sum.x += exp((((-0.5) * dr) * dr) / (sigma_x * sigma_x));
        sum.y += exp((((-0.5) * dg) * dg) / (sigma_x * sigma_x));
        sum.z += exp((((-0.5) * db) * db) / (sigma_x * sigma_x));
    }
    return sum / vec3(float(samples));
}

highp float slot_vertical_bias()
{
    return 0.0;
}

highp float slotFamilyWeight(highp float vcycle, highp float center, highp float sigma_v)
{
    highp float param = vcycle;
    highp float param_1 = center;
    highp float param_2 = 3.0;
    highp float dist_to_segment = max(cyclicDist(param, param_1, param_2) - 0.5, 0.0);
    return exp((((-0.5) * dist_to_segment) * dist_to_segment) / (sigma_v * sigma_v));
}

highp vec3 compute_mask_point_sample(highp float x_units, highp float y_units, highp vec2 sigma, highp float mask_type)
{
    if (mask_type < 0.5)
    {
        highp float cycle = mod(x_units - 0.5, 6.0);
        highp float param = cycle;
        highp float param_1 = 0.0;
        highp float param_2 = 6.0;
        highp float dr = cyclicDist(param, param_1, param_2);
        highp float param_3 = cycle;
        highp float param_4 = 2.0;
        highp float param_5 = 6.0;
        highp float dg = cyclicDist(param_3, param_4, param_5);
        highp float param_6 = cycle;
        highp float param_7 = 4.0;
        highp float param_8 = 6.0;
        highp float db = cyclicDist(param_6, param_7, param_8);
        return vec3(exp((((-0.5) * dr) * dr) / (sigma.x * sigma.x)), exp((((-0.5) * dg) * dg) / (sigma.x * sigma.x)), exp((((-0.5) * db) * db) / (sigma.x * sigma.x)));
    }
    if (mask_type < 1.5)
    {
        highp float cycle_1 = mod(x_units - 0.5, 12.0);
        highp float vcycle = mod(y_units - 0.5, 3.0);
        highp float sigma_v = sigma.y;
        highp float vertical_bias = slot_vertical_bias();
        highp float param_9 = vcycle;
        highp float param_10 = 0.5 + vertical_bias;
        highp float param_11 = sigma_v;
        highp float wA = slotFamilyWeight(param_9, param_10, param_11);
        highp float param_12 = vcycle;
        highp float param_13 = 2.0 - vertical_bias;
        highp float param_14 = sigma_v;
        highp float wB = slotFamilyWeight(param_12, param_13, param_14);
        highp float param_15 = cycle_1;
        highp float param_16 = 0.0;
        highp float param_17 = 12.0;
        highp float dR0 = cyclicDist(param_15, param_16, param_17);
        highp float param_18 = cycle_1;
        highp float param_19 = 2.0;
        highp float param_20 = 12.0;
        highp float dG0 = cyclicDist(param_18, param_19, param_20);
        highp float param_21 = cycle_1;
        highp float param_22 = 4.0;
        highp float param_23 = 12.0;
        highp float dB0 = cyclicDist(param_21, param_22, param_23);
        highp vec3 familyA = vec3(exp((((-0.5) * dR0) * dR0) / (sigma.x * sigma.x)), exp((((-0.5) * dG0) * dG0) / (sigma.x * sigma.x)), exp((((-0.5) * dB0) * dB0) / (sigma.x * sigma.x)));
        highp float param_24 = cycle_1;
        highp float param_25 = 6.0;
        highp float param_26 = 12.0;
        highp float dR1 = cyclicDist(param_24, param_25, param_26);
        highp float param_27 = cycle_1;
        highp float param_28 = 8.0;
        highp float param_29 = 12.0;
        highp float dG1 = cyclicDist(param_27, param_28, param_29);
        highp float param_30 = cycle_1;
        highp float param_31 = 10.0;
        highp float param_32 = 12.0;
        highp float dB1 = cyclicDist(param_30, param_31, param_32);
        highp vec3 familyB = vec3(exp((((-0.5) * dR1) * dR1) / (sigma.x * sigma.x)), exp((((-0.5) * dG1) * dG1) / (sigma.x * sigma.x)), exp((((-0.5) * dB1) * dB1) / (sigma.x * sigma.x)));
        highp float brightness_ratio = sqrt(1.0 + (sigma.y * sigma.y));
        return ((familyA * wA) + (familyB * wB)) / vec3(brightness_ratio);
    }
    highp float cycle_2 = mod(x_units - 0.5, 6.0);
    highp float vcycle_1 = mod(y_units - 1.0, 4.0);
    highp float param_33 = vcycle_1;
    highp float param_34 = 0.0;
    highp float param_35 = 4.0;
    highp float w0 = exp(((-0.5) * pow(cyclicDist(param_33, param_34, param_35), 2.0)) / (sigma.y * sigma.y));
    highp float param_36 = vcycle_1;
    highp float param_37 = 2.0;
    highp float param_38 = 4.0;
    highp float w2 = exp(((-0.5) * pow(cyclicDist(param_36, param_37, param_38), 2.0)) / (sigma.y * sigma.y));
    highp float param_39 = cycle_2;
    highp float param_40 = 0.0;
    highp float param_41 = 6.0;
    highp float dR0_1 = cyclicDist(param_39, param_40, param_41);
    highp float param_42 = cycle_2;
    highp float param_43 = 2.0;
    highp float param_44 = 6.0;
    highp float dG0_1 = cyclicDist(param_42, param_43, param_44);
    highp float param_45 = cycle_2;
    highp float param_46 = 4.0;
    highp float param_47 = 6.0;
    highp float dB0_1 = cyclicDist(param_45, param_46, param_47);
    highp vec3 rgb0 = vec3(exp((((-0.5) * dR0_1) * dR0_1) / (sigma.x * sigma.x)), exp((((-0.5) * dG0_1) * dG0_1) / (sigma.x * sigma.x)), exp((((-0.5) * dB0_1) * dB0_1) / (sigma.x * sigma.x)));
    highp float param_48 = cycle_2;
    highp float param_49 = 1.0;
    highp float param_50 = 6.0;
    highp float dB2 = cyclicDist(param_48, param_49, param_50);
    highp float param_51 = cycle_2;
    highp float param_52 = 3.0;
    highp float param_53 = 6.0;
    highp float dR2 = cyclicDist(param_51, param_52, param_53);
    highp float param_54 = cycle_2;
    highp float param_55 = 5.0;
    highp float param_56 = 6.0;
    highp float dG2 = cyclicDist(param_54, param_55, param_56);
    highp vec3 rgb2 = vec3(exp((((-0.5) * dR2) * dR2) / (sigma.x * sigma.x)), exp((((-0.5) * dG2) * dG2) / (sigma.x * sigma.x)), exp((((-0.5) * dB2) * dB2) / (sigma.x * sigma.x)));
    highp float brightness_ratio_1 = sqrt(1.0 + (sigma.y * sigma.y));
    return ((rgb0 * w0) + (rgb2 * w2)) / vec3(brightness_ratio_1);
}

highp vec3 integrate_slot_mask_numerical(highp float x_min, highp float x_max, highp float y_min, highp float y_max, highp float sigma_x, highp float sigma_v, int samples_x, int samples_y)
{
    highp vec2 family_weights = vec2(0.0);
    highp float step_y = (y_max - y_min) / float(samples_y);
    for (int j = 0; j < samples_y; j++)
    {
        highp float y = y_min + ((float(j) + 0.5) * step_y);
        highp float vc = mod(y - 0.5, 3.0);
        highp float vertical_bias = slot_vertical_bias();
        highp float param = vc;
        highp float param_1 = 0.5 + vertical_bias;
        highp float param_2 = sigma_v;
        highp float wA = slotFamilyWeight(param, param_1, param_2);
        highp float param_3 = vc;
        highp float param_4 = 2.0 - vertical_bias;
        highp float param_5 = sigma_v;
        highp float wB = slotFamilyWeight(param_3, param_4, param_5);
        family_weights += vec2(wA, wB);
    }
    family_weights /= vec2(float(samples_y));
    highp float step_x = (x_max - x_min) / float(samples_x);
    highp vec3 familyA = vec3(0.0);
    highp vec3 familyB = vec3(0.0);
    for (int i = 0; i < samples_x; i++)
    {
        highp float x = x_min + ((float(i) + 0.5) * step_x);
        highp float cycle = mod(x - 0.5, 12.0);
        highp float param_6 = cycle;
        highp float param_7 = 0.0;
        highp float param_8 = 12.0;
        highp float dR0 = cyclicDist(param_6, param_7, param_8);
        highp float param_9 = cycle;
        highp float param_10 = 2.0;
        highp float param_11 = 12.0;
        highp float dG0 = cyclicDist(param_9, param_10, param_11);
        highp float param_12 = cycle;
        highp float param_13 = 4.0;
        highp float param_14 = 12.0;
        highp float dB0 = cyclicDist(param_12, param_13, param_14);
        familyA += vec3(exp((((-0.5) * dR0) * dR0) / (sigma_x * sigma_x)), exp((((-0.5) * dG0) * dG0) / (sigma_x * sigma_x)), exp((((-0.5) * dB0) * dB0) / (sigma_x * sigma_x)));
        highp float param_15 = cycle;
        highp float param_16 = 6.0;
        highp float param_17 = 12.0;
        highp float dR1 = cyclicDist(param_15, param_16, param_17);
        highp float param_18 = cycle;
        highp float param_19 = 8.0;
        highp float param_20 = 12.0;
        highp float dG1 = cyclicDist(param_18, param_19, param_20);
        highp float param_21 = cycle;
        highp float param_22 = 10.0;
        highp float param_23 = 12.0;
        highp float dB1 = cyclicDist(param_21, param_22, param_23);
        familyB += vec3(exp((((-0.5) * dR1) * dR1) / (sigma_x * sigma_x)), exp((((-0.5) * dG1) * dG1) / (sigma_x * sigma_x)), exp((((-0.5) * dB1) * dB1) / (sigma_x * sigma_x)));
    }
    familyA /= vec3(float(samples_x));
    familyB /= vec3(float(samples_x));
    return (familyA * family_weights.x) + (familyB * family_weights.y);
}

highp vec3 integrate_shadow_mask_numerical(highp float x_min, highp float x_max, highp float y_min, highp float y_max, highp float sigma_x, highp float sigma_y, int samples_x, int samples_y)
{
    highp vec2 v_weights = vec2(0.0);
    highp float step_y = (y_max - y_min) / float(samples_y);
    for (int j = 0; j < samples_y; j++)
    {
        highp float y = y_min + ((float(j) + 0.5) * step_y);
        highp float vc = mod(y - 1.0, 4.0);
        highp float param = vc;
        highp float param_1 = 0.0;
        highp float param_2 = 4.0;
        highp float w0 = exp(((-0.5) * pow(cyclicDist(param, param_1, param_2), 2.0)) / (sigma_y * sigma_y));
        highp float param_3 = vc;
        highp float param_4 = 2.0;
        highp float param_5 = 4.0;
        highp float w2 = exp(((-0.5) * pow(cyclicDist(param_3, param_4, param_5), 2.0)) / (sigma_y * sigma_y));
        v_weights += vec2(w0, w2);
    }
    v_weights /= vec2(float(samples_y));
    highp float step_x = (x_max - x_min) / float(samples_x);
    highp vec3 row0 = vec3(0.0);
    highp vec3 row2 = vec3(0.0);
    for (int i = 0; i < samples_x; i++)
    {
        highp float x = x_min + ((float(i) + 0.5) * step_x);
        highp float cycle = mod(x - 0.5, 6.0);
        highp float param_6 = cycle;
        highp float param_7 = 0.0;
        highp float param_8 = 6.0;
        highp float dR0 = cyclicDist(param_6, param_7, param_8);
        highp float param_9 = cycle;
        highp float param_10 = 2.0;
        highp float param_11 = 6.0;
        highp float dG0 = cyclicDist(param_9, param_10, param_11);
        highp float param_12 = cycle;
        highp float param_13 = 4.0;
        highp float param_14 = 6.0;
        highp float dB0 = cyclicDist(param_12, param_13, param_14);
        row0 += vec3(exp((((-0.5) * dR0) * dR0) / (sigma_x * sigma_x)), exp((((-0.5) * dG0) * dG0) / (sigma_x * sigma_x)), exp((((-0.5) * dB0) * dB0) / (sigma_x * sigma_x)));
        highp float param_15 = cycle;
        highp float param_16 = 1.0;
        highp float param_17 = 6.0;
        highp float dB2 = cyclicDist(param_15, param_16, param_17);
        highp float param_18 = cycle;
        highp float param_19 = 3.0;
        highp float param_20 = 6.0;
        highp float dR2 = cyclicDist(param_18, param_19, param_20);
        highp float param_21 = cycle;
        highp float param_22 = 5.0;
        highp float param_23 = 6.0;
        highp float dG2 = cyclicDist(param_21, param_22, param_23);
        row2 += vec3(exp((((-0.5) * dR2) * dR2) / (sigma_x * sigma_x)), exp((((-0.5) * dG2) * dG2) / (sigma_x * sigma_x)), exp((((-0.5) * dB2) * dB2) / (sigma_x * sigma_x)));
    }
    row0 /= vec3(float(samples_x));
    row2 /= vec3(float(samples_x));
    return (row0 * v_weights.x) + (row2 * v_weights.y);
}

highp vec3 compute_mask(highp vec2 screen_uv, highp float units_x_total_1, highp float units_y_total_1, highp vec2 pixels_per_unit_1, highp vec2 sigma, highp float peak_mask_value_1)
{
    highp float x_units = screen_uv.x * units_x_total_1;
    highp float y_units = screen_uv.y * units_y_total_1;
    highp float passthrough_threshold_x;
    highp float passthrough_threshold_y;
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
    bool _1453 = pixels_per_unit_1.x >= passthrough_threshold_x;
    bool _1459;
    if (_1453)
    {
        _1459 = pixels_per_unit_1.x < 1.0;
    }
    else
    {
        _1459 = _1453;
    }
    bool use_integration_x = _1459;
    bool _1464 = pixels_per_unit_1.y >= passthrough_threshold_y;
    bool _1470;
    if (_1464)
    {
        _1470 = pixels_per_unit_1.y < 1.0;
    }
    else
    {
        _1470 = _1464;
    }
    bool use_integration_y = _1470;
    bool passthrough_x = pixels_per_unit_1.x < passthrough_threshold_x;
    bool passthrough_y = pixels_per_unit_1.y < passthrough_threshold_y;
    highp float pixel_width_units = 1.0 / max(pixels_per_unit_1.x, 1.1920928955078125e-07);
    highp float pixel_height_units = 1.0 / max(pixels_per_unit_1.y, 1.1920928955078125e-07);
    highp float x_min = x_units - (pixel_width_units * 0.5);
    highp float x_max = x_units + (pixel_width_units * 0.5);
    highp float y_min = y_units - (pixel_height_units * 0.5);
    highp float y_max = y_units + (pixel_height_units * 0.5);
    highp vec3 mask_color;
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
                highp float param = x_min;
                highp float param_1 = x_max;
                highp float param_2 = sigma.x;
                int param_3 = samples;
                mask_color = integrate_aperture_grille_numerical(param, param_1, param_2, param_3);
            }
            else
            {
                highp float param_4 = x_units;
                highp float param_5 = y_units;
                highp vec2 param_6 = sigma;
                highp float param_7 = config.MASK_TYPE;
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
                    highp float sigma_v = sigma.y;
                    highp float param_8 = x_min;
                    highp float param_9 = x_max;
                    highp float param_10 = y_min;
                    highp float param_11 = y_max;
                    highp float param_12 = sigma.x;
                    highp float param_13 = sigma_v;
                    int param_14 = samples_x;
                    int param_15 = samples_y;
                    mask_color = integrate_slot_mask_numerical(param_8, param_9, param_10, param_11, param_12, param_13, param_14, param_15);
                    highp float brightness_ratio = sqrt(1.0 + (sigma.y * sigma.y));
                    mask_color /= vec3(brightness_ratio);
                }
                else
                {
                    highp float param_16 = x_units;
                    highp float param_17 = y_units;
                    highp vec2 param_18 = sigma;
                    highp float param_19 = config.MASK_TYPE;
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
                    highp float param_20 = x_min;
                    highp float param_21 = x_max;
                    highp float param_22 = y_min;
                    highp float param_23 = y_max;
                    highp float param_24 = sigma.x;
                    highp float param_25 = sigma.y;
                    int param_26 = samples_x_1;
                    int param_27 = samples_y_1;
                    mask_color = integrate_shadow_mask_numerical(param_20, param_21, param_22, param_23, param_24, param_25, param_26, param_27);
                    highp float brightness_ratio_1 = sqrt(1.0 + (sigma.y * sigma.y));
                    mask_color /= vec3(brightness_ratio_1);
                }
                else
                {
                    highp float param_28 = x_units;
                    highp float param_29 = y_units;
                    highp vec2 param_30 = sigma;
                    highp float param_31 = config.MASK_TYPE;
                    mask_color = compute_mask_point_sample(param_28, param_29, param_30, param_31);
                }
            }
        }
    }
    mask_color /= vec3(peak_mask_value_1);
    return mask_color;
}

highp float pack_gain_pair(highp float avg_gain, highp float peak_gain)
{
    highp float avg8 = floor((clamp(avg_gain, 0.0, 1.0) * 255.0) + 0.5);
    highp float peak8 = floor((clamp(peak_gain, 0.0, 1.0) * 255.0) + 0.5);
    return ((avg8 * 256.0) + peak8) / 65535.0;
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
    highp vec4 color_gain = texture(Source, vTexCoord);
    highp vec3 color = color_gain.xyz;
    highp float incoming_gain = color_gain.w;
    highp vec2 sigma = derive_effective_mask_sigma();
    highp vec2 param = vTexCoord;
    highp float param_1 = units_x_total;
    highp float param_2 = units_y_total;
    highp vec2 param_3 = pixels_per_unit;
    highp vec2 param_4 = sigma;
    highp float param_5 = peak_mask_value;
    highp vec3 mask_color = compute_mask(param, param_1, param_2, param_3, param_4, param_5);
    highp vec3 masked_color = mix(color, color * mask_color, vec3(mask_intensity));
    highp float combined_gain = incoming_gain * avg_mask_gain;
    highp float param_6 = combined_gain;
    highp float param_7 = peak_mask_gain;
    highp float packed_gain = pack_gain_pair(param_6, param_7);
    FragColor = vec4(masked_color, packed_gain);
}

