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
    highp float OriginalFPS;
    uint FrameCount;
    highp float WORKING_BITS;
    highp float SC_FREQ_MODE;
    highp float SC_FREQ;
    highp float PIXEL_CLOCK_MODE;
    highp float PIXEL_CLOCK;
    highp float H_FREQ_MODE;
    highp float H_FREQ;
    highp float V_FREQ_MODE;
    highp float V_FREQ;
    highp float H_BLANK_FUZZ;
    highp float SHORTEN_ODD_FIELD_TIME;
    highp float PAL;
};

uniform Push config;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp float cycles_per_pixel;
in highp float cycles_per_line;
in highp float field_phase_offset;
layout(location = 0) out highp vec4 FragColor;

highp vec3 unlimit_ycbcr(highp vec3 ycbcr, int bits)
{
    highp float y = ycbcr.x;
    highp float cb = ycbcr.y;
    highp float cr = ycbcr.z;
    if (bits <= 8)
    {
        y = ((y * 255.0) - 16.0) / 219.0;
        cb = ((cb * 255.0) - 128.0) / 112.0;
        cr = ((cr * 255.0) - 128.0) / 112.0;
    }
    else
    {
        y = ((y * 1023.0) - 64.0) / 876.0;
        cb = ((cb * 1023.0) - 512.0) / 448.0;
        cr = ((cr * 1023.0) - 512.0) / 448.0;
    }
    return vec3(y, cb, cr);
}

highp float normalize_phase(highp float phase)
{
    return mod(phase + 3.1415927410125732421875, 6.283185482025146484375) - 3.1415927410125732421875;
}

highp float compute_carrier_phase_discrete(highp float base_cycles, highp float cycles_per_pixel_1, highp float cycles_per_line_1, highp float pixel_x, highp float line, highp float field_phase)
{
    highp float fractional_cycles = fract((base_cycles + (pixel_x * cycles_per_pixel_1)) + (line * cycles_per_line_1));
    highp float phase = (6.283185482025146484375 * fractional_cycles) + field_phase;
    highp float param = phase;
    return normalize_phase(param);
}

highp vec2 sincos_phase_raw(highp float phase)
{
    return vec2(sin(phase), cos(phase));
}

highp float quantize_6bit(highp float value)
{
    return round(value * 63.0) / 63.0;
}

highp float quantize_8bit(highp float value)
{
    return round(value * 255.0) / 255.0;
}

highp float quantize_10bit(highp float value)
{
    return round(value * 1023.0) / 1023.0;
}

highp float quantize(highp float value, int bits)
{
    highp float levels = pow(2.0, float(bits)) - 1.0;
    return round(value * levels) / levels;
}

void main()
{
    highp vec2 UV = vTexCoord * config.OutputSize.xy;
    highp float pixel_x = floor(UV.x) + 0.5;
    highp float line = floor(UV.y);
    highp vec3 ycbcr = texture(Source, vTexCoord).xyz;
    highp vec3 param = ycbcr;
    int param_1 = int(config.WORKING_BITS);
    ycbcr = unlimit_ycbcr(param, param_1);
    highp float param_2 = 0.0;
    highp float param_3 = cycles_per_pixel;
    highp float param_4 = cycles_per_line;
    highp float param_5 = pixel_x;
    highp float param_6 = line;
    highp float param_7 = field_phase_offset;
    highp float phase = compute_carrier_phase_discrete(param_2, param_3, param_4, param_5, param_6, param_7);
    highp float param_8 = phase;
    highp vec2 carrier = sincos_phase_raw(param_8);
    highp float pal_sign = 1.0 - ((2.0 * floor(mod(line, 2.0))) * config.PAL);
    highp float chroma = (ycbcr.y * carrier.x) + ((pal_sign * ycbcr.z) * carrier.y);
    chroma = (chroma * 0.707106769084930419921875) + 0.5;
    int bits = int(config.WORKING_BITS + 0.5);
    highp float luma = ycbcr.x;
    if (bits == 6)
    {
        highp float param_9 = luma;
        luma = quantize_6bit(param_9);
        highp float param_10 = chroma;
        chroma = quantize_6bit(param_10);
    }
    else
    {
        if (bits == 8)
        {
            highp float param_11 = luma;
            luma = quantize_8bit(param_11);
            highp float param_12 = chroma;
            chroma = quantize_8bit(param_12);
        }
        else
        {
            if (bits == 10)
            {
                highp float param_13 = luma;
                luma = quantize_10bit(param_13);
                highp float param_14 = chroma;
                chroma = quantize_10bit(param_14);
            }
            else
            {
                highp float param_15 = luma;
                int param_16 = bits;
                luma = quantize(param_15, param_16);
                highp float param_17 = chroma;
                int param_18 = bits;
                chroma = quantize(param_17, param_18);
            }
        }
    }
    FragColor = vec4(luma, chroma, 0.0, 1.0);
}

