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
    uint FrameCount;
    uint CurrentSubFrame;
    uint TotalSubFrames;
    highp float WORKING_BITS;
    highp float DAC_BITS;
    highp float DITHER;
    highp float ENCODER_SETUP;
    highp float VIDEO_MODE;
    highp float SYS_BIAS_Y;
    highp float SYS_BIAS_U;
    highp float SYS_BIAS_V;
    highp float SYS_GAIN_Y;
    highp float SYS_GAIN_U;
    highp float SYS_GAIN_V;
    highp float DEBUG_DITHER;
};

uniform Push config;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec3 gain;
in highp vec3 bias;
layout(location = 0) out highp vec4 FragColor;

uint hash_u32(inout uint x)
{
    x ^= (x >> uint(17));
    x *= 3982152891u;
    x ^= (x >> uint(11));
    x *= 2890668881u;
    x ^= (x >> uint(15));
    x *= 830770091u;
    x ^= (x >> uint(14));
    return x;
}

highp float tpdf_noise(highp vec2 coord, uint frame)
{
    uvec2 p = uvec2(ivec2(floor(coord)));
    uint param = frame ^ 1831565813u;
    uint _120 = hash_u32(param);
    uint t = _120;
    uint param_1 = (((p.x * 2654435769u) ^ (p.y * 2246822507u)) ^ t) ^ 2769414579u;
    uint _138 = hash_u32(param_1);
    uint h1 = _138;
    uint param_2 = (((p.x * 3266489909u) ^ (p.y * 668265263u)) ^ t) ^ 374761393u;
    uint _154 = hash_u32(param_2);
    uint h2 = _154;
    highp float u1 = float(h1) * 2.3283064365386962890625e-10;
    highp float u2 = float(h2) * 2.3283064365386962890625e-10;
    return 0.5 * (u1 - u2);
}

highp float apply_dither(highp float value, int working_bits, int output_bits, highp vec2 coord, uint frame)
{
    if (working_bits <= output_bits)
    {
        return value;
    }
    highp float dither_amount;
    if (output_bits == 6)
    {
        dither_amount = 0.01587301678955554962158203125;
    }
    else
    {
        if (output_bits == 8)
        {
            dither_amount = 0.0039215688593685626983642578125;
        }
        else
        {
            if (output_bits == 10)
            {
                dither_amount = 0.000977517105638980865478515625;
            }
            else
            {
                dither_amount = 1.0 / (pow(2.0, float(output_bits)) - 1.0);
            }
        }
    }
    highp vec2 param = coord;
    uint param_1 = frame;
    highp float dither = tpdf_noise(param, param_1) * dither_amount;
    return value + dither;
}

highp vec3 apply_dither(highp vec3 value, int working_bits, int output_bits, highp vec2 coord, uint frame)
{
    highp float param = value.x;
    int param_1 = working_bits;
    int param_2 = output_bits;
    highp vec2 param_3 = coord + vec2(0.0);
    uint param_4 = frame;
    highp float param_5 = value.y;
    int param_6 = working_bits;
    int param_7 = output_bits;
    highp vec2 param_8 = coord + vec2(1.0, 0.0);
    uint param_9 = frame;
    highp float param_10 = value.z;
    int param_11 = working_bits;
    int param_12 = output_bits;
    highp vec2 param_13 = coord + vec2(2.0, 0.0);
    uint param_14 = frame;
    return vec3(apply_dither(param, param_1, param_2, param_3, param_4), apply_dither(param_5, param_6, param_7, param_8, param_9), apply_dither(param_10, param_11, param_12, param_13, param_14));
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

void main()
{
    highp vec3 color = texture(Source, vTexCoord).xyz;
    int bits = int(config.DAC_BITS + 0.5);
    int working_bits = int(config.WORKING_BITS + 0.5);
    if (config.VIDEO_MODE > 1.5)
    {
        highp vec3 ycbcr = color;
        if (config.DITHER > 0.5)
        {
            highp vec2 screen_coord = vTexCoord * config.OutputSize.xy;
            uint frame;
            if (config.TotalSubFrames > 1u)
            {
                frame = (config.FrameCount << uint(4)) + ((config.CurrentSubFrame << uint(4)) / config.TotalSubFrames);
            }
            else
            {
                frame = config.FrameCount;
            }
            highp vec3 param = ycbcr;
            int param_1 = working_bits;
            int param_2 = bits;
            highp vec2 param_3 = screen_coord;
            uint param_4 = frame;
            ycbcr = apply_dither(param, param_1, param_2, param_3, param_4);
        }
        if (bits == 6)
        {
            highp vec3 param_5 = ycbcr;
            ycbcr = quantize_6bit(param_5);
        }
        else
        {
            if (bits == 8)
            {
                highp vec3 param_6 = ycbcr;
                ycbcr = quantize_8bit(param_6);
            }
            else
            {
                if (bits == 10)
                {
                    highp vec3 param_7 = ycbcr;
                    ycbcr = quantize_10bit(param_7);
                }
                else
                {
                    highp vec3 param_8 = ycbcr;
                    int param_9 = bits;
                    ycbcr = quantize(param_8, param_9);
                }
            }
        }
        highp vec3 param_10 = ycbcr;
        int param_11 = bits;
        highp vec3 ypbpr = unlimit_ycbcr(param_10, param_11);
        ypbpr = gain * (ypbpr + bias);
        FragColor = vec4(ypbpr, 1.0);
        return;
    }
    highp float y = color.x;
    highp float c = color.y;
    if (config.DITHER > 0.5)
    {
        highp vec2 screen_coord_1 = vTexCoord * config.OutputSize.xy;
        uint frame_1;
        if (config.TotalSubFrames > 1u)
        {
            frame_1 = (config.FrameCount << uint(4)) + ((config.CurrentSubFrame << uint(4)) / config.TotalSubFrames);
        }
        else
        {
            frame_1 = config.FrameCount;
        }
        highp float param_12 = y;
        int param_13 = working_bits;
        int param_14 = bits;
        highp vec2 param_15 = screen_coord_1;
        uint param_16 = frame_1;
        y = apply_dither(param_12, param_13, param_14, param_15, param_16);
        highp float param_17 = c;
        int param_18 = working_bits;
        int param_19 = bits;
        highp vec2 param_20 = screen_coord_1 + vec2(0.5);
        uint param_21 = frame_1;
        c = apply_dither(param_17, param_18, param_19, param_20, param_21);
    }
    if (bits == 6)
    {
        highp float param_22 = y;
        y = quantize_6bit(param_22);
        highp float param_23 = c;
        c = quantize_6bit(param_23);
    }
    else
    {
        if (bits == 8)
        {
            highp float param_24 = y;
            y = quantize_8bit(param_24);
            highp float param_25 = c;
            c = quantize_8bit(param_25);
        }
        else
        {
            if (bits == 10)
            {
                highp float param_26 = y;
                y = quantize_10bit(param_26);
                highp float param_27 = c;
                c = quantize_10bit(param_27);
            }
            else
            {
                highp float param_28 = y;
                int param_29 = bits;
                y = quantize(param_28, param_29);
                highp float param_30 = c;
                int param_31 = bits;
                c = quantize(param_30, param_31);
            }
        }
    }
    c = (c - 0.5) / 0.707106769084930419921875;
    if (config.ENCODER_SETUP > 0.5)
    {
        y = 0.925000011920928955078125 * (y + 0.07500000298023223876953125);
    }
    y = gain.x * (y + bias.x);
    c = gain.y * (c + bias.y);
    if (config.VIDEO_MODE < 0.5)
    {
        y += c;
        c = 0.0;
    }
    FragColor = vec4(y, c, 0.0, 1.0);
}

