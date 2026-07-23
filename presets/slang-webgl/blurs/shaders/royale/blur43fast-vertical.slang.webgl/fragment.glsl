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
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 tex_uv;
in highp vec2 blur_dxdy;
layout(location = 0) out highp vec4 FragColor;
highp float ntsc_gamma;
highp float pal_gamma;
highp float crt_reference_gamma_high;
highp float crt_reference_gamma_low;
highp float lcd_reference_gamma;
highp float crt_office_gamma;
highp float lcd_office_gamma;
bool assume_opaque_alpha;
bool linearize_input;
bool gamma_encode_output;
bool gamma_aware_bilinear;
highp float blur3_std_dev;
highp float blur4_std_dev;
highp float blur5_std_dev;
highp float blur6_std_dev;
highp float blur7_std_dev;
highp float blur8_std_dev;
highp float blur9_std_dev;
highp float blur10_std_dev;
highp float blur11_std_dev;
highp float blur12_std_dev;
highp float blur17_std_dev;
highp float blur25_std_dev;
highp float blur31_std_dev;
highp float blur43_std_dev;
highp float error_blurring;

highp float get_fast_gaussian_weight_sum_inv(highp float sigma)
{
    return min(exp(exp(0.3483484089374542236328125 / (sigma - 0.086058728396892547607421875))), 0.3993345797061920166015625 / sigma);
}

highp float get_pass_input_gamma()
{
    return 1.0;
}

highp vec4 decode_input(highp vec4 color)
{
    if (linearize_input)
    {
        if (assume_opaque_alpha)
        {
            return vec4(pow(color.xyz, vec3(get_pass_input_gamma())), 1.0);
        }
        else
        {
            return vec4(pow(color.xyz, vec3(get_pass_input_gamma())), color.w);
        }
    }
    else
    {
        return color;
    }
}

highp vec4 tex2D_linearize(highp sampler2D tex, highp vec2 tex_coords)
{
    highp vec4 param = texture(tex, tex_coords);
    return decode_input(param);
}

highp vec3 tex2Dblur43fast(highp sampler2D tex, highp vec2 tex_uv_1, highp vec2 dxdy, highp float sigma)
{
    highp float denom_inv = 0.5 / (sigma * sigma);
    highp float w0 = 1.0;
    highp float w1 = exp((-1.0) * denom_inv);
    highp float w2 = exp((-4.0) * denom_inv);
    highp float w3 = exp((-9.0) * denom_inv);
    highp float w4 = exp((-16.0) * denom_inv);
    highp float w5 = exp((-25.0) * denom_inv);
    highp float w6 = exp((-36.0) * denom_inv);
    highp float w7 = exp((-49.0) * denom_inv);
    highp float w8 = exp((-64.0) * denom_inv);
    highp float w9 = exp((-81.0) * denom_inv);
    highp float w10 = exp((-100.0) * denom_inv);
    highp float w11 = exp((-121.0) * denom_inv);
    highp float w12 = exp((-144.0) * denom_inv);
    highp float w13 = exp((-169.0) * denom_inv);
    highp float w14 = exp((-196.0) * denom_inv);
    highp float w15 = exp((-225.0) * denom_inv);
    highp float w16 = exp((-256.0) * denom_inv);
    highp float w17 = exp((-289.0) * denom_inv);
    highp float w18 = exp((-324.0) * denom_inv);
    highp float w19 = exp((-361.0) * denom_inv);
    highp float w20 = exp((-400.0) * denom_inv);
    highp float w21 = exp((-441.0) * denom_inv);
    highp float param = sigma;
    highp float weight_sum_inv = get_fast_gaussian_weight_sum_inv(param);
    highp float w0_1 = (w0 * 0.5) + w1;
    highp float w2_3 = w2 + w3;
    highp float w4_5 = w4 + w5;
    highp float w6_7 = w6 + w7;
    highp float w8_9 = w8 + w9;
    highp float w10_11 = w10 + w11;
    highp float w12_13 = w12 + w13;
    highp float w14_15 = w14 + w15;
    highp float w16_17 = w16 + w17;
    highp float w18_19 = w18 + w19;
    highp float w20_21 = w20 + w21;
    highp float w0_1_ratio = w1 / w0_1;
    highp float w2_3_ratio = w3 / w2_3;
    highp float w4_5_ratio = w5 / w4_5;
    highp float w6_7_ratio = w7 / w6_7;
    highp float w8_9_ratio = w9 / w8_9;
    highp float w10_11_ratio = w11 / w10_11;
    highp float w12_13_ratio = w13 / w12_13;
    highp float w14_15_ratio = w15 / w14_15;
    highp float w16_17_ratio = w17 / w16_17;
    highp float w18_19_ratio = w19 / w18_19;
    highp float w20_21_ratio = w21 / w20_21;
    highp vec3 sum = vec3(0.0);
    highp vec2 param_1 = tex_uv_1 - (dxdy * (20.0 + w20_21_ratio));
    sum += (tex2D_linearize(tex, param_1).xyz * w20_21);
    highp vec2 param_2 = tex_uv_1 - (dxdy * (18.0 + w18_19_ratio));
    sum += (tex2D_linearize(tex, param_2).xyz * w18_19);
    highp vec2 param_3 = tex_uv_1 - (dxdy * (16.0 + w16_17_ratio));
    sum += (tex2D_linearize(tex, param_3).xyz * w16_17);
    highp vec2 param_4 = tex_uv_1 - (dxdy * (14.0 + w14_15_ratio));
    sum += (tex2D_linearize(tex, param_4).xyz * w14_15);
    highp vec2 param_5 = tex_uv_1 - (dxdy * (12.0 + w12_13_ratio));
    sum += (tex2D_linearize(tex, param_5).xyz * w12_13);
    highp vec2 param_6 = tex_uv_1 - (dxdy * (10.0 + w10_11_ratio));
    sum += (tex2D_linearize(tex, param_6).xyz * w10_11);
    highp vec2 param_7 = tex_uv_1 - (dxdy * (8.0 + w8_9_ratio));
    sum += (tex2D_linearize(tex, param_7).xyz * w8_9);
    highp vec2 param_8 = tex_uv_1 - (dxdy * (6.0 + w6_7_ratio));
    sum += (tex2D_linearize(tex, param_8).xyz * w6_7);
    highp vec2 param_9 = tex_uv_1 - (dxdy * (4.0 + w4_5_ratio));
    sum += (tex2D_linearize(tex, param_9).xyz * w4_5);
    highp vec2 param_10 = tex_uv_1 - (dxdy * (2.0 + w2_3_ratio));
    sum += (tex2D_linearize(tex, param_10).xyz * w2_3);
    highp vec2 param_11 = tex_uv_1 - (dxdy * w0_1_ratio);
    sum += (tex2D_linearize(tex, param_11).xyz * w0_1);
    highp vec2 param_12 = tex_uv_1 + (dxdy * w0_1_ratio);
    sum += (tex2D_linearize(tex, param_12).xyz * w0_1);
    highp vec2 param_13 = tex_uv_1 + (dxdy * (2.0 + w2_3_ratio));
    sum += (tex2D_linearize(tex, param_13).xyz * w2_3);
    highp vec2 param_14 = tex_uv_1 + (dxdy * (4.0 + w4_5_ratio));
    sum += (tex2D_linearize(tex, param_14).xyz * w4_5);
    highp vec2 param_15 = tex_uv_1 + (dxdy * (6.0 + w6_7_ratio));
    sum += (tex2D_linearize(tex, param_15).xyz * w6_7);
    highp vec2 param_16 = tex_uv_1 + (dxdy * (8.0 + w8_9_ratio));
    sum += (tex2D_linearize(tex, param_16).xyz * w8_9);
    highp vec2 param_17 = tex_uv_1 + (dxdy * (10.0 + w10_11_ratio));
    sum += (tex2D_linearize(tex, param_17).xyz * w10_11);
    highp vec2 param_18 = tex_uv_1 + (dxdy * (12.0 + w12_13_ratio));
    sum += (tex2D_linearize(tex, param_18).xyz * w12_13);
    highp vec2 param_19 = tex_uv_1 + (dxdy * (14.0 + w14_15_ratio));
    sum += (tex2D_linearize(tex, param_19).xyz * w14_15);
    highp vec2 param_20 = tex_uv_1 + (dxdy * (16.0 + w16_17_ratio));
    sum += (tex2D_linearize(tex, param_20).xyz * w16_17);
    highp vec2 param_21 = tex_uv_1 + (dxdy * (18.0 + w18_19_ratio));
    sum += (tex2D_linearize(tex, param_21).xyz * w18_19);
    highp vec2 param_22 = tex_uv_1 + (dxdy * (20.0 + w20_21_ratio));
    sum += (tex2D_linearize(tex, param_22).xyz * w20_21);
    return sum * weight_sum_inv;
}

highp vec3 tex2Dblur43fast(highp sampler2D tex, highp vec2 tex_uv_1, highp vec2 dxdy)
{
    highp vec2 param = tex_uv_1;
    highp vec2 param_1 = dxdy;
    highp float param_2 = blur43_std_dev;
    return tex2Dblur43fast(tex, param, param_1, param_2);
}

highp float get_pass_output_gamma()
{
    return 1.0;
}

highp vec4 encode_output(highp vec4 color)
{
    if (gamma_encode_output)
    {
        if (assume_opaque_alpha)
        {
            return vec4(pow(color.xyz, vec3(1.0 / get_pass_output_gamma())), 1.0);
        }
        else
        {
            return vec4(pow(color.xyz, vec3(1.0 / get_pass_output_gamma())), color.w);
        }
    }
    else
    {
        return color;
    }
}

void main()
{
    ntsc_gamma = 2.2000000476837158203125;
    pal_gamma = 2.7999999523162841796875;
    crt_reference_gamma_high = 2.5;
    crt_reference_gamma_low = 2.349999904632568359375;
    lcd_reference_gamma = 2.5;
    crt_office_gamma = 2.2000000476837158203125;
    lcd_office_gamma = 2.2000000476837158203125;
    assume_opaque_alpha = false;
    linearize_input = false;
    gamma_encode_output = false;
    gamma_aware_bilinear = !linearize_input;
    blur3_std_dev = 0.626660168170928955078125;
    blur4_std_dev = 0.66171872615814208984375;
    blur5_std_dev = 0.984570324420928955078125;
    blur6_std_dev = 1.02626955509185791015625;
    blur7_std_dev = 1.3610351085662841796875;
    blur8_std_dev = 1.4080078601837158203125;
    blur9_std_dev = 1.75332033634185791015625;
    blur10_std_dev = 1.80478513240814208984375;
    blur11_std_dev = 2.1598632335662841796875;
    blur12_std_dev = 2.215234279632568359375;
    blur17_std_dev = 3.4553558826446533203125;
    blur25_std_dev = 5.3409576416015625;
    blur31_std_dev = 6.86488056182861328125;
    blur43_std_dev = 10.1852054595947265625;
    error_blurring = 0.5;
    highp vec2 param = tex_uv;
    highp vec2 param_1 = blur_dxdy;
    highp vec3 color = tex2Dblur43fast(Source, param, param_1);
    highp vec4 param_2 = vec4(color, 1.0);
    FragColor = encode_output(param_2);
}

