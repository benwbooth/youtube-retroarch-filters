#version 300 es
precision highp float;
precision highp int;

struct TimebaseConfig
{
    highp float field;
    highp float field_phase;
    highp float h_freq_hz;
    highp float sc_freq_hz;
    highp float pixel_time;
    highp float pixel_time_px;
    highp float h_pixels;
    highp float v_lines_per_field;
    highp float v_lines_per_frame;
    highp float is_interlaced;
};

struct UBO
{
    highp mat4 MVP;
    highp float DISPLAY_BIAS_R;
    highp float DISPLAY_BIAS_G;
    highp float DISPLAY_BIAS_B;
    highp float DISPLAY_GAIN_R;
    highp float DISPLAY_GAIN_G;
    highp float DISPLAY_GAIN_B;
    highp float SYS_CUTOFF_ATTEN_R;
    highp float SYS_CUTOFF_ATTEN_G;
    highp float SYS_CUTOFF_ATTEN_B;
    highp float DISPLAY_CUTOFF_ATTEN_R;
    highp float DISPLAY_CUTOFF_ATTEN_G;
    highp float DISPLAY_CUTOFF_ATTEN_B;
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
    highp float SYS_BANDWIDTH_R;
    highp float SYS_BANDWIDTH_G;
    highp float SYS_BANDWIDTH_B;
    highp float DISPLAY_BANDLIMIT_R;
    highp float DISPLAY_BANDLIMIT_G;
    highp float DISPLAY_BANDLIMIT_B;
    highp float USER_BLUE_ONLY;
};

uniform Push config;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec3 sigma;
in highp vec3 gain;
in highp vec3 bias;
layout(location = 0) out highp vec4 FragColor;
in highp float tb_field;
in highp float tb_field_phase;
in highp float tb_h_freq_hz;
in highp float tb_sc_freq_hz;
in highp float tb_pixel_time;
in highp float tb_pixel_time_px;
in highp float tb_h_pixels;
in highp float tb_v_lines_per_field;
in highp float tb_v_lines_per_frame;
in highp float tb_is_interlaced;

highp vec3 gaussian3(highp float x, highp vec3 sigma_1)
{
    highp float inSpan = float((x >= (-0.5)) && (x < 0.5));
    highp vec3 impulseMask = vec3(float(sigma_1.x <= 0.0), float(sigma_1.y <= 0.0), float(sigma_1.z <= 0.0));
    highp vec3 impulseVal = impulseMask * inSpan;
    highp vec3 s = max(sigma_1, vec3(1.1920928955078125e-07));
    highp vec3 k = vec3(-0.5) / (s * s);
    highp vec3 gaussVal = exp((k * x) * x);
    return impulseVal + ((vec3(1.0) - impulseMask) * gaussVal);
}

highp vec3 bandlimit_convolve_gaussian_x(highp vec2 vTexCoord_1, highp vec4 OutputSize, highp sampler2D Source_1, highp vec3 sigma_1)
{
    highp vec2 UV = vTexCoord_1 * OutputSize.xy;
    highp float baseIndex = floor(UV.x + 0.5);
    highp float baseCenter = baseIndex + 0.5;
    highp float Ax = UV.x - baseCenter;
    highp float baseX = baseCenter * OutputSize.z;
    highp float baseY = (floor(UV.y) + 0.5) * OutputSize.w;
    highp vec2 Tex = vec2(baseX, baseY);
    highp vec3 color = vec3(0.0);
    highp vec3 wsum = vec3(0.0);
    highp vec2 dx = vec2(OutputSize.z, 0.0);
    highp vec3 pixel = texture(Source_1, Tex).xyz;
    highp float param = Ax;
    highp vec3 param_1 = sigma_1;
    highp vec3 w0 = gaussian3(param, param_1);
    color = w0 * pixel;
    wsum = w0;
    for (int n = 1; n <= 8; n++)
    {
        highp float nf = float(n);
        highp float param_2 = nf - Ax;
        highp vec3 param_3 = sigma_1;
        highp vec3 wr = gaussian3(param_2, param_3);
        highp float param_4 = nf + Ax;
        highp vec3 param_5 = sigma_1;
        highp vec3 wl = gaussian3(param_4, param_5);
        bool _184 = all(lessThan(wr, vec3(0.0039215688593685626983642578125)));
        bool _190;
        if (_184)
        {
            _190 = all(lessThan(wl, vec3(0.0039215688593685626983642578125)));
        }
        else
        {
            _190 = _184;
        }
        if (_190)
        {
            break;
        }
        highp vec3 pr = texture(Source_1, Tex + (dx * nf)).xyz;
        highp vec3 pl = texture(Source_1, Tex - (dx * nf)).xyz;
        color += ((wr * pr) + (wl * pl));
        wsum += (wr + wl);
    }
    return color / wsum;
}

void main()
{
    highp vec2 param = vTexCoord;
    highp vec4 param_1 = config.OutputSize;
    highp vec3 param_2 = sigma;
    highp vec3 color = bandlimit_convolve_gaussian_x(param, param_1, Source, param_2);
    color = gain * (color + bias);
    color.x *= (1.0 - config.USER_BLUE_ONLY);
    color.y *= (1.0 - config.USER_BLUE_ONLY);
    FragColor = vec4(color, 1.0);
}

