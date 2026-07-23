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
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    highp vec4 FrameHSize;
    uint FrameCount;
    highp float OriginalFPS;
    highp float WORKING_BITS;
    highp float DIGITAL_Y_FILTER_DECIMATION;
    highp float DIGITAL_Cb_FILTER_DECIMATION;
    highp float DIGITAL_Cr_FILTER_DECIMATION;
    highp float SC_FREQ_MODE;
    highp float SC_FREQ;
    highp float PIXEL_CLOCK_MODE;
    highp float PIXEL_CLOCK;
    highp float H_FREQ_MODE;
    highp float H_FREQ;
    highp float V_FREQ_MODE;
    highp float V_FREQ;
    highp float SHORTEN_ODD_FIELD_TIME;
    highp float H_BLANK_FUZZ;
};

uniform Push config;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
in highp float sigma_y;
in highp float sigma_cb;
in highp float sigma_cr;

highp float sq(highp float x)
{
    return x * x;
}

highp float gaussian(highp float x, highp float sigma)
{
    if (sigma <= 0.0)
    {
        return float((x >= (-0.5)) && (x < 0.5));
    }
    highp float s = max(sigma, 1.1920928955078125e-07);
    return exp((-sq(x)) / (2.0 * sq(s)));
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
    bool _197 = config.DIGITAL_Cb_FILTER_DECIMATION <= 1.0;
    bool _204;
    if (_197)
    {
        _204 = config.DIGITAL_Cr_FILTER_DECIMATION <= 1.0;
    }
    else
    {
        _204 = _197;
    }
    bool _211;
    if (_204)
    {
        _211 = config.DIGITAL_Y_FILTER_DECIMATION <= 1.0;
    }
    else
    {
        _211 = _204;
    }
    if (_211)
    {
        FragColor = texture(Source, vTexCoord);
        return;
    }
    highp vec2 UV = vTexCoord * config.OutputSize.xy;
    highp float baseIndex = floor(UV.x);
    highp float baseCenter = baseIndex + 0.5;
    highp float Ax = UV.x - baseCenter;
    highp vec2 Tex = vec2(baseCenter * config.OutputSize.z, (floor(UV.y) + 0.5) * config.OutputSize.w);
    highp vec2 dx_vec = vec2(config.OutputSize.z, 0.0);
    highp vec3 pixel0 = texture(Source, Tex).xyz;
    highp float luma_filtered = 0.0;
    highp float cb_filtered = 0.0;
    highp float cr_filtered = 0.0;
    highp float weight_sum_y = 0.0;
    highp float weight_sum_cb = 0.0;
    highp float weight_sum_cr = 0.0;
    bool filter_y = config.DIGITAL_Y_FILTER_DECIMATION > 1.0;
    bool filter_cb = config.DIGITAL_Cb_FILTER_DECIMATION > 1.0;
    bool filter_cr = config.DIGITAL_Cr_FILTER_DECIMATION > 1.0;
    if (filter_y)
    {
        highp float param = Ax;
        highp float param_1 = sigma_y;
        highp float g_y0 = gaussian(param, param_1);
        luma_filtered += (g_y0 * pixel0.x);
        weight_sum_y += g_y0;
    }
    else
    {
        luma_filtered = pixel0.x;
    }
    highp float param_2 = Ax;
    highp float param_3 = sigma_cb;
    highp float g_cb0 = gaussian(param_2, param_3);
    highp float param_4 = Ax;
    highp float param_5 = sigma_cr;
    highp float g_cr0 = gaussian(param_4, param_5);
    cb_filtered += (g_cb0 * pixel0.y);
    cr_filtered += (g_cr0 * pixel0.z);
    weight_sum_cb += g_cb0;
    weight_sum_cr += g_cr0;
    highp vec4 _473;
    highp vec4 _492;
    for (int n = 1; n <= 16; n++)
    {
        highp float nf = float(n);
        highp float param_6 = nf - Ax;
        highp float param_7 = sigma_y;
        highp float g_y_r = gaussian(param_6, param_7);
        highp float param_8 = nf + Ax;
        highp float param_9 = sigma_y;
        highp float g_y_l = gaussian(param_8, param_9);
        highp float param_10 = nf - Ax;
        highp float param_11 = sigma_cb;
        highp float g_cb_r = gaussian(param_10, param_11);
        highp float param_12 = nf + Ax;
        highp float param_13 = sigma_cb;
        highp float g_cb_l = gaussian(param_12, param_13);
        highp float param_14 = nf - Ax;
        highp float param_15 = sigma_cr;
        highp float g_cr_r = gaussian(param_14, param_15);
        highp float param_16 = nf + Ax;
        highp float param_17 = sigma_cr;
        highp float g_cr_l = gaussian(param_16, param_17);
        bool _407 = !filter_y;
        bool _417;
        if (!_407)
        {
            _417 = (g_y_r < 0.0039215688593685626983642578125) && (g_y_l < 0.0039215688593685626983642578125);
        }
        else
        {
            _417 = _407;
        }
        bool y_done = _417;
        bool _420 = !filter_cb;
        bool _429;
        if (!_420)
        {
            _429 = (g_cb_r < 0.0039215688593685626983642578125) && (g_cb_l < 0.0039215688593685626983642578125);
        }
        else
        {
            _429 = _420;
        }
        bool cb_done = _429;
        bool _432 = !filter_cr;
        bool _441;
        if (!_432)
        {
            _441 = (g_cr_r < 0.0039215688593685626983642578125) && (g_cr_l < 0.0039215688593685626983642578125);
        }
        else
        {
            _441 = _432;
        }
        bool cr_done = _441;
        if ((y_done && cb_done) && cr_done)
        {
            break;
        }
        highp vec2 tex_right = Tex + (dx_vec * nf);
        highp vec2 tex_left = Tex - (dx_vec * nf);
        bool _466 = tex_right.x >= 0.0;
        bool _472;
        if (_466)
        {
            _472 = tex_right.x <= 1.0;
        }
        else
        {
            _472 = _466;
        }
        if (_472)
        {
            _473 = texture(Source, tex_right);
        }
        else
        {
            _473 = vec4(0.0, 0.5, 0.5, 1.0);
        }
        highp vec4 sample_right = _473;
        bool _485 = tex_left.x >= 0.0;
        bool _491;
        if (_485)
        {
            _491 = tex_left.x <= 1.0;
        }
        else
        {
            _491 = _485;
        }
        if (_491)
        {
            _492 = texture(Source, tex_left);
        }
        else
        {
            _492 = vec4(0.0, 0.5, 0.5, 1.0);
        }
        highp vec4 sample_left = _492;
        if (!y_done)
        {
            luma_filtered += ((g_y_r * sample_right.x) + (g_y_l * sample_left.x));
            weight_sum_y += (g_y_r + g_y_l);
        }
        if (!cb_done)
        {
            cb_filtered += ((g_cb_r * sample_right.y) + (g_cb_l * sample_left.y));
            weight_sum_cb += (g_cb_r + g_cb_l);
        }
        if (!cr_done)
        {
            cr_filtered += ((g_cr_r * sample_right.z) + (g_cr_l * sample_left.z));
            weight_sum_cr += (g_cr_r + g_cr_l);
        }
    }
    if (filter_y && (weight_sum_y > 0.0))
    {
        luma_filtered /= weight_sum_y;
    }
    if (filter_cb && (weight_sum_cb > 0.0))
    {
        cb_filtered /= weight_sum_cb;
    }
    else
    {
        if (!filter_cb)
        {
            cb_filtered = pixel0.y;
        }
    }
    if (filter_cr && (weight_sum_cr > 0.0))
    {
        cr_filtered /= weight_sum_cr;
    }
    else
    {
        if (!filter_cr)
        {
            cr_filtered = pixel0.z;
        }
    }
    int bits = int(config.WORKING_BITS + 0.5);
    highp vec3 ycbcr = vec3(luma_filtered, cb_filtered, cr_filtered);
    if (bits == 6)
    {
        highp vec3 param_18 = ycbcr;
        ycbcr = quantize_6bit(param_18);
    }
    else
    {
        if (bits == 8)
        {
            highp vec3 param_19 = ycbcr;
            ycbcr = quantize_8bit(param_19);
        }
        else
        {
            if (bits == 10)
            {
                highp vec3 param_20 = ycbcr;
                ycbcr = quantize_10bit(param_20);
            }
            else
            {
                highp vec3 param_21 = ycbcr;
                int param_22 = bits;
                ycbcr = quantize(param_21, param_22);
            }
        }
    }
    FragColor = vec4(luma_filtered, cb_filtered, cr_filtered, 1.0);
}

