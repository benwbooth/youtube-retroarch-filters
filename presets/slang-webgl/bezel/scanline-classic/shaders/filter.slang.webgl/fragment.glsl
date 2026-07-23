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
    highp float V_FREQ_MODE;
    highp float V_FREQ;
    highp float SHORTEN_ODD_FIELD_TIME;
    highp float SC_FREQ_MODE;
    highp float SC_FREQ;
    highp float PIXEL_CLOCK_MODE;
    highp float PIXEL_CLOCK;
    highp float H_FREQ_MODE;
    highp float H_FREQ;
    highp float H_BLANK_FUZZ;
    highp float FILTER_BANDWIDTH;
    highp float FILTER_CUTOFF_ATTEN;
    highp float FILTER_DPD_AMOUNT_NS;
    highp float FILTER_DPD_CURVE;
    highp float FILTER_DPD_IN_MIN;
    highp float FILTER_DPD_IN_MAX;
};

uniform Push config;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp float sigma;
in highp float pixel_time_px;
layout(location = 0) out highp vec4 FragColor;

highp float sq(highp float x)
{
    return x * x;
}

highp float gaussian(highp float x, highp float sigma_1)
{
    if (sigma_1 <= 0.0)
    {
        return float((x >= (-0.5)) && (x < 0.5));
    }
    highp float s = max(sigma_1, 1.1920928955078125e-07);
    return exp((-sq(x)) / (2.0 * sq(s)));
}

highp float sample_r_linear_x(highp vec2 uv, highp vec4 outputSize, highp sampler2D source)
{
    highp float x = (uv.x * outputSize.x) - 0.5;
    highp float x0 = floor(x);
    highp float frac_x = x - x0;
    highp float x0c = clamp(x0, 0.0, outputSize.x - 1.0);
    highp float x1c = clamp(x0 + 1.0, 0.0, outputSize.x - 1.0);
    highp vec2 uv0 = vec2((x0c + 0.5) * outputSize.z, uv.y);
    highp vec2 uv1 = vec2((x1c + 0.5) * outputSize.z, uv.y);
    highp float s0 = texture(source, uv0).x;
    highp float s1 = texture(source, uv1).x;
    return mix(s0, s1, frac_x);
}

highp float dpd_sample_r(highp vec2 uv, highp vec4 outputSize, highp sampler2D source, highp float pixelTimePx)
{
    highp vec2 param = uv;
    highp vec4 param_1 = outputSize;
    highp float raw = sample_r_linear_x(param, param_1, source);
    highp float inSpan = max(config.FILTER_DPD_IN_MAX - config.FILTER_DPD_IN_MIN, 1.1920928955078125e-07);
    highp float normalized = clamp((raw - config.FILTER_DPD_IN_MIN) / inSpan, 0.0, 1.0);
    highp float nonlinear = pow(normalized, max(config.FILTER_DPD_CURVE, 0.00999999977648258209228515625));
    highp float delaySec = (config.FILTER_DPD_AMOUNT_NS * 9.999999717180685365747194737196e-10) * nonlinear;
    highp float delayPx = delaySec / max(pixelTimePx, 1.1920928955078125e-07);
    highp vec2 delayedUv = uv + vec2((-delayPx) * outputSize.z, 0.0);
    highp vec2 param_2 = delayedUv;
    highp vec4 param_3 = outputSize;
    return sample_r_linear_x(param_2, param_3, source);
}

highp float bandlimit_convolve_gaussian_x_r(highp vec2 uv, highp vec4 outputSize, highp sampler2D source, highp float sigmaR, highp float pixelTimePx)
{
    highp vec2 uvPx = uv * outputSize.xy;
    highp float baseIndex = floor(uvPx.x + 0.5);
    highp float baseCenter = baseIndex + 0.5;
    highp float offsetX = uvPx.x - baseCenter;
    highp float baseX = baseCenter * outputSize.z;
    highp float baseY = (floor(uvPx.y) + 0.5) * outputSize.w;
    highp vec2 tex = vec2(baseX, baseY);
    highp float param = offsetX;
    highp float param_1 = sigmaR;
    highp float w0 = gaussian(param, param_1);
    highp vec2 param_2 = tex;
    highp vec4 param_3 = outputSize;
    highp float param_4 = pixelTimePx;
    highp float color = w0 * dpd_sample_r(param_2, param_3, source, param_4);
    highp float wsum = w0;
    highp vec2 dx = vec2(outputSize.z, 0.0);
    for (int n = 1; n <= 8; n++)
    {
        highp float nf = float(n);
        highp float param_5 = nf - offsetX;
        highp float param_6 = sigmaR;
        highp float wr = gaussian(param_5, param_6);
        highp float param_7 = nf + offsetX;
        highp float param_8 = sigmaR;
        highp float wl = gaussian(param_7, param_8);
        if ((wr < 0.0039215688593685626983642578125) && (wl < 0.0039215688593685626983642578125))
        {
            break;
        }
        highp vec2 param_9 = tex + (dx * nf);
        highp vec4 param_10 = outputSize;
        highp float param_11 = pixelTimePx;
        highp float pr = dpd_sample_r(param_9, param_10, source, param_11);
        highp vec2 param_12 = tex - (dx * nf);
        highp vec4 param_13 = outputSize;
        highp float param_14 = pixelTimePx;
        highp float pl = dpd_sample_r(param_12, param_13, source, param_14);
        color += ((wr * pr) + (wl * pl));
        wsum += (wr + wl);
    }
    return color / wsum;
}

void main()
{
    highp vec2 param = vTexCoord;
    highp vec4 param_1 = config.OutputSize;
    highp float param_2 = sigma;
    highp float param_3 = pixel_time_px;
    highp float filteredR = bandlimit_convolve_gaussian_x_r(param, param_1, Source, param_2, param_3);
    FragColor = vec4(filteredR, 0.0, 0.0, 1.0);
}

