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
    highp vec4 OutputSize;
    highp float WORKING_BITS;
    highp float UPSAMPLER_INPUT;
    highp float GAMMA_CORRECT_BLENDING;
};

uniform Push config;

uniform highp sampler2D Source;

in highp vec2 scale;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
in highp vec2 taps;
in highp vec2 fc_norm;

highp float sq(highp float x)
{
    return x * x;
}

highp float kaiser_i0(highp float x)
{
    highp float ax = abs(x);
    if (ax < 3.75)
    {
        highp float y = sq(x / 3.75);
        return 1.0 + (y * (3.5156228542327880859375 + (y * (3.089942455291748046875 + (y * (1.2067492008209228515625 + (y * (0.26597321033477783203125 + (y * (0.03607679903507232666015625 + (y * 0.0045813000760972499847412109375)))))))))));
    }
    else
    {
        highp float y_1 = 3.75 / ax;
        return (exp(ax) / sqrt(ax)) * (0.398942291736602783203125 + (y_1 * (0.01328592002391815185546875 + (y_1 * (0.00225318991579115390777587890625 + (y_1 * ((-0.00157564994879066944122314453125) + (y_1 * (0.0091628096997737884521484375 + (y_1 * ((-0.02057706005871295928955078125) + (y_1 * (0.02635537087917327880859375 + (y_1 * ((-0.0164763294160366058349609375) + (y_1 * 0.0039237700402736663818359375))))))))))))))));
    }
}

highp float kaiser(highp float n, highp float N, highp float beta)
{
    highp float Ne = max(N - 1.0, 1.0);
    highp float k = n + (0.5 * Ne);
    highp float alpha = ((2.0 * k) / Ne) - 1.0;
    highp float arg = beta * sqrt(max(1.0 - sq(alpha), 0.0));
    highp float param = arg;
    highp float param_1 = beta;
    return kaiser_i0(param) / kaiser_i0(param_1);
}

highp float sinc_lowpass_kaiser(highp float n, highp float fc_norm_1, highp float N, highp float beta, inout highp float w)
{
    highp float sinc;
    if (abs(n) < 1.1920928955078125e-07)
    {
        sinc = 2.0 * fc_norm_1;
    }
    else
    {
        highp float x = (6.283185482025146484375 * fc_norm_1) * n;
        sinc = sin(x) / (3.1415927410125732421875 * n);
    }
    highp float param = n;
    highp float param_1 = N;
    highp float param_2 = beta;
    w = kaiser(param, param_1, param_2);
    return sinc * w;
}

highp vec3 sdr_linear(highp vec3 x)
{
    return (vec3(lessThanEqual(x, vec3(0.017999999225139617919921875))) * (x / vec3(4.5))) + (vec3(greaterThan(x, vec3(0.017999999225139617919921875))) * pow((x + vec3(0.098999999463558197021484375)) / vec3(1.09899997711181640625), vec3(2.22222232818603515625)));
}

highp vec3 to_linear(highp vec3 c)
{
    if (config.GAMMA_CORRECT_BLENDING < 0.5)
    {
        return c;
    }
    else
    {
        if (config.GAMMA_CORRECT_BLENDING < 1.5)
        {
            return c * c;
        }
        else
        {
            return sdr_linear(c);
        }
    }
}

highp vec3 sdr_gamma(highp vec3 x)
{
    return (vec3(lessThanEqual(x, vec3(0.017999999225139617919921875))) * (x * 4.5)) + (vec3(greaterThan(x, vec3(0.017999999225139617919921875))) * ((pow(x, vec3(0.449999988079071044921875)) * 1.09899997711181640625) - vec3(0.098999999463558197021484375)));
}

highp vec3 to_gamma(highp vec3 c)
{
    if (config.GAMMA_CORRECT_BLENDING < 0.5)
    {
        return c;
    }
    else
    {
        if (config.GAMMA_CORRECT_BLENDING < 1.5)
        {
            return sqrt(c);
        }
        else
        {
            return sdr_gamma(c);
        }
    }
}

highp float quantize_6bit(highp float value)
{
    return round(value * 63.0) / 63.0;
}

highp vec3 quantize_6bit(highp vec3 value)
{
    highp float param = value.x;
    highp float param_1 = value.y;
    highp float param_2 = value.z;
    return vec3(quantize_6bit(param), quantize_6bit(param_1), quantize_6bit(param_2));
}

highp float quantize_8bit(highp float value)
{
    return round(value * 255.0) / 255.0;
}

highp vec3 quantize_8bit(highp vec3 value)
{
    highp float param = value.x;
    highp float param_1 = value.y;
    highp float param_2 = value.z;
    return vec3(quantize_8bit(param), quantize_8bit(param_1), quantize_8bit(param_2));
}

highp float quantize_10bit(highp float value)
{
    return round(value * 1023.0) / 1023.0;
}

highp vec3 quantize_10bit(highp vec3 value)
{
    highp float param = value.x;
    highp float param_1 = value.y;
    highp float param_2 = value.z;
    return vec3(quantize_10bit(param), quantize_10bit(param_1), quantize_10bit(param_2));
}

highp float quantize(highp float value, int bits)
{
    highp float levels = pow(2.0, float(bits)) - 1.0;
    return round(value * levels) / levels;
}

highp vec3 quantize(highp vec3 value, int bits)
{
    highp float param = value.x;
    int param_1 = bits;
    highp float param_2 = value.y;
    int param_3 = bits;
    highp float param_4 = value.z;
    int param_5 = bits;
    return vec3(quantize(param, param_1), quantize(param_2, param_3), quantize(param_4, param_5));
}

void main()
{
    bool _435 = scale.x < 1.00100004673004150390625;
    bool _441;
    if (_435)
    {
        _441 = scale.y < 1.00100004673004150390625;
    }
    else
    {
        _441 = _435;
    }
    if (_441)
    {
        FragColor = texture(Source, vTexCoord);
        return;
    }
    highp vec2 output_pixel = vTexCoord * config.OutputSize.xy;
    highp vec2 source_pixel = output_pixel / scale;
    highp float src_idx = source_pixel.x;
    highp float base_idx = floor(src_idx);
    highp float frac = src_idx - (base_idx + 0.5);
    highp vec2 src_center = vec2(base_idx + 0.5, floor(source_pixel.y) + 0.5);
    highp vec3 sum = vec3(0.0);
    highp float weight_sum = 0.0;
    int max_tap_half_x = int(floor(taps.x * 0.5));
    int scale_x = int(scale.x);
    highp float param = -frac;
    highp float param_1 = fc_norm.x;
    highp float param_2 = taps.x;
    highp float param_3 = 5.86999988555908203125;
    highp float param_4;
    highp float _515 = sinc_lowpass_kaiser(param, param_1, param_2, param_3, param_4);
    highp float window0 = param_4;
    highp float weight0 = _515;
    highp vec2 sample_coord = src_center * config.SourceSize.zw;
    bool _526 = sample_coord.x >= 0.0;
    bool _532;
    if (_526)
    {
        _532 = sample_coord.x <= 1.0;
    }
    else
    {
        _532 = _526;
    }
    highp vec3 color0;
    if (_532)
    {
        color0 = texture(Source, sample_coord).xyz;
    }
    else
    {
        bvec3 _546 = bvec3(config.UPSAMPLER_INPUT > 0.5);
        color0 = vec3(_546.x ? vec3(0.0, 0.5, 0.5).x : vec3(0.0).x, _546.y ? vec3(0.0, 0.5, 0.5).y : vec3(0.0).y, _546.z ? vec3(0.0, 0.5, 0.5).z : vec3(0.0).z);
    }
    if (config.UPSAMPLER_INPUT < 0.5)
    {
        highp vec3 param_5 = color0;
        color0 = to_linear(param_5);
    }
    sum += (color0 * weight0);
    weight_sum += weight0;
    highp float param_10;
    highp float param_15;
    highp vec3 color;
    highp vec3 color_1;
    for (int dx = 1; dx <= 16; dx++)
    {
        if (dx > max_tap_half_x)
        {
            break;
        }
        highp float fx_pos = float(dx) - frac;
        highp float fx_neg = float(-dx) - frac;
        highp float param_6 = fx_pos;
        highp float param_7 = fc_norm.x;
        highp float param_8 = taps.x;
        highp float param_9 = 5.86999988555908203125;
        highp float _602 = sinc_lowpass_kaiser(param_6, param_7, param_8, param_9, param_10);
        highp float window_pos = param_10;
        highp float weight_pos = _602;
        highp float param_11 = fx_neg;
        highp float param_12 = fc_norm.x;
        highp float param_13 = taps.x;
        highp float param_14 = 5.86999988555908203125;
        highp float _616 = sinc_lowpass_kaiser(param_11, param_12, param_13, param_14, param_15);
        highp float window_neg = param_15;
        highp float weight_neg = _616;
        if ((window_pos < 0.0039215688593685626983642578125) && (window_neg < 0.0039215688593685626983642578125))
        {
            break;
        }
        if (window_pos >= 0.0039215688593685626983642578125)
        {
            highp vec2 sample_pos = src_center + vec2(float(dx), 0.0);
            highp vec2 sample_coord_1 = sample_pos * config.SourceSize.zw;
            bool _645 = sample_coord_1.x >= 0.0;
            bool _651;
            if (_645)
            {
                _651 = sample_coord_1.x <= 1.0;
            }
            else
            {
                _651 = _645;
            }
            if (_651)
            {
                color = texture(Source, sample_coord_1).xyz;
            }
            else
            {
                bvec3 _663 = bvec3(config.UPSAMPLER_INPUT > 0.5);
                color = vec3(_663.x ? vec3(0.0, 0.5, 0.5).x : vec3(0.0).x, _663.y ? vec3(0.0, 0.5, 0.5).y : vec3(0.0).y, _663.z ? vec3(0.0, 0.5, 0.5).z : vec3(0.0).z);
            }
            if (config.UPSAMPLER_INPUT < 0.5)
            {
                highp vec3 param_16 = color;
                color = to_linear(param_16);
            }
            sum += (color * weight_pos);
            weight_sum += weight_pos;
        }
        if (window_neg >= 0.0039215688593685626983642578125)
        {
            highp vec2 sample_pos_1 = src_center + vec2(float(-dx), 0.0);
            highp vec2 sample_coord_2 = sample_pos_1 * config.SourceSize.zw;
            bool _700 = sample_coord_2.x >= 0.0;
            bool _706;
            if (_700)
            {
                _706 = sample_coord_2.x <= 1.0;
            }
            else
            {
                _706 = _700;
            }
            if (_706)
            {
                color_1 = texture(Source, sample_coord_2).xyz;
            }
            else
            {
                bvec3 _718 = bvec3(config.UPSAMPLER_INPUT > 0.5);
                color_1 = vec3(_718.x ? vec3(0.0, 0.5, 0.5).x : vec3(0.0).x, _718.y ? vec3(0.0, 0.5, 0.5).y : vec3(0.0).y, _718.z ? vec3(0.0, 0.5, 0.5).z : vec3(0.0).z);
            }
            if (config.UPSAMPLER_INPUT < 0.5)
            {
                highp vec3 param_17 = color_1;
                color_1 = to_linear(param_17);
            }
            sum += (color_1 * weight_neg);
            weight_sum += weight_neg;
        }
    }
    highp vec3 result = sum / vec3(max(weight_sum, 1.1920928955078125e-07));
    if (config.UPSAMPLER_INPUT < 0.5)
    {
        highp vec3 param_18 = result;
        result = to_gamma(param_18);
    }
    int bits = int(config.WORKING_BITS + 0.5);
    if (bits == 6)
    {
        highp vec3 param_19 = result;
        result = quantize_6bit(param_19);
    }
    else
    {
        if (bits == 8)
        {
            highp vec3 param_20 = result;
            result = quantize_8bit(param_20);
        }
        else
        {
            if (bits == 10)
            {
                highp vec3 param_21 = result;
                result = quantize_10bit(param_21);
            }
            else
            {
                highp vec3 param_22 = result;
                int param_23 = bits;
                result = quantize(param_22, param_23);
            }
        }
    }
    FragColor = vec4(result, 1.0);
}

