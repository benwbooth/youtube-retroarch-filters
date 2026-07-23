#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
};

uniform UBO global;

struct Push
{
    highp float RSUBPIX_R;
    highp float RSUBPIX_G;
    highp float RSUBPIX_B;
    highp float GSUBPIX_R;
    highp float GSUBPIX_G;
    highp float GSUBPIX_B;
    highp float BSUBPIX_R;
    highp float BSUBPIX_G;
    highp float BSUBPIX_B;
    highp float gain;
    highp float gamma;
    highp float blacklevel;
    highp float ambient;
    highp float BGR;
    highp float video_scale;
    highp float PAR;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp vec2 middle;
highp vec2 screen_scale;
highp vec2 screen_ratio;
highp float coeffs_x[7];
highp float coeffs_y[7];

highp float intsmear_func(highp float z, highp float coeffs[7])
{
    highp float z2 = z * z;
    highp float zn = z;
    highp float ret = 0.0;
    for (int i = 0; i < 7; i++)
    {
        ret += (zn * coeffs[i]);
        zn *= z2;
    }
    return ret;
}

highp float intsmear(highp float x, highp float dx, highp float d, highp float coeffs[7])
{
    highp float zl = clamp((x - (dx * 0.5)) / d, -1.0, 1.0);
    highp float zh = clamp((x + (dx * 0.5)) / d, -1.0, 1.0);
    highp float param = zh;
    highp float param_1[7] = coeffs;
    highp float param_2 = zl;
    highp float param_3[7] = coeffs;
    return (d * (intsmear_func(param, param_1) - intsmear_func(param_2, param_3))) / dx;
}

void main()
{
    middle = vec2(0.5);
    screen_scale = vec2(params.PAR, 1.0) * params.video_scale;
    screen_ratio = (global.OutputSize.xy * global.SourceSize.zw) / screen_scale;
    coeffs_x = float[](1.0, -0.666666686534881591796875, -0.20000000298023223876953125, 0.571428596973419189453125, -0.111111111938953399658203125, -0.181818187236785888671875, 0.076923079788684844970703125);
    coeffs_y = float[](1.0, 0.0, -0.800000011920928955078125, 0.2857142984867095947265625, 0.4444444477558135986328125, -0.36363637447357177734375, 0.076923079788684844970703125);
    bool _154 = abs(vTexCoord.x - 0.5) < 0.5;
    bool _163;
    if (_154)
    {
        _163 = abs(vTexCoord.y - 0.5) < 0.5;
    }
    else
    {
        _163 = _154;
    }
    if (_163)
    {
        highp vec2 texelSize = global.SourceSize.zw;
        highp vec2 range = global.SourceSize.zw / screen_scale;
        highp vec3 cred = pow(vec3(params.RSUBPIX_R, params.RSUBPIX_G, params.RSUBPIX_B), vec3(2.2000000476837158203125));
        highp vec3 cgreen = pow(vec3(params.GSUBPIX_R, params.GSUBPIX_G, params.GSUBPIX_B), vec3(2.2000000476837158203125));
        highp vec3 cblue = pow(vec3(params.BSUBPIX_R, params.BSUBPIX_G, params.BSUBPIX_B), vec3(2.2000000476837158203125));
        ivec2 tli = ivec2(floor((vTexCoord / texelSize) - vec2(0.4999000132083892822265625)));
        highp float subpix = (((vTexCoord.x / texelSize.x) - 0.4999000132083892822265625) - float(tli.x)) * 3.0;
        highp float rsubpix = (range.x / texelSize.x) * 3.0;
        highp float param = subpix + 1.0;
        highp float param_1 = rsubpix;
        highp float param_2 = 1.5;
        highp float param_3[7] = coeffs_x;
        highp float param_4 = subpix;
        highp float param_5 = rsubpix;
        highp float param_6 = 1.5;
        highp float param_7[7] = coeffs_x;
        highp float param_8 = subpix - 1.0;
        highp float param_9 = rsubpix;
        highp float param_10 = 1.5;
        highp float param_11[7] = coeffs_x;
        highp vec3 lcol = vec3(intsmear(param, param_1, param_2, param_3), intsmear(param_4, param_5, param_6, param_7), intsmear(param_8, param_9, param_10, param_11));
        highp float param_12 = subpix - 2.0;
        highp float param_13 = rsubpix;
        highp float param_14 = 1.5;
        highp float param_15[7] = coeffs_x;
        highp float param_16 = subpix - 3.0;
        highp float param_17 = rsubpix;
        highp float param_18 = 1.5;
        highp float param_19[7] = coeffs_x;
        highp float param_20 = subpix - 4.0;
        highp float param_21 = rsubpix;
        highp float param_22 = 1.5;
        highp float param_23[7] = coeffs_x;
        highp vec3 rcol = vec3(intsmear(param_12, param_13, param_14, param_15), intsmear(param_16, param_17, param_18, param_19), intsmear(param_20, param_21, param_22, param_23));
        if (params.BGR > 0.5)
        {
            lcol = lcol.zyx;
            rcol = rcol.zyx;
        }
        subpix = ((vTexCoord.y / texelSize.y) - 0.4999000132083892822265625) - float(tli.y);
        rsubpix = range.y / texelSize.y;
        highp float param_24 = subpix;
        highp float param_25 = rsubpix;
        highp float param_26 = 0.62999999523162841796875;
        highp float param_27[7] = coeffs_y;
        highp float tcol = intsmear(param_24, param_25, param_26, param_27);
        highp float param_28 = subpix - 1.0;
        highp float param_29 = rsubpix;
        highp float param_30 = 0.62999999523162841796875;
        highp float param_31[7] = coeffs_y;
        highp float bcol = intsmear(param_28, param_29, param_30, param_31);
        highp vec3 topLeftColor = ((pow((vec3(params.gain) * texelFetchOffset(Source, tli, 0, ivec2(0)).xyz) + vec3(params.blacklevel), vec3(params.gamma)) + vec3(params.ambient)) * lcol) * vec3(tcol);
        highp vec3 bottomRightColor = ((pow((vec3(params.gain) * texelFetchOffset(Source, tli, 0, ivec2(1)).xyz) + vec3(params.blacklevel), vec3(params.gamma)) + vec3(params.ambient)) * rcol) * vec3(bcol);
        highp vec3 bottomLeftColor = ((pow((vec3(params.gain) * texelFetchOffset(Source, tli, 0, ivec2(0, 1)).xyz) + vec3(params.blacklevel), vec3(params.gamma)) + vec3(params.ambient)) * lcol) * vec3(bcol);
        highp vec3 topRightColor = ((pow((vec3(params.gain) * texelFetchOffset(Source, tli, 0, ivec2(1, 0)).xyz) + vec3(params.blacklevel), vec3(params.gamma)) + vec3(params.ambient)) * rcol) * vec3(tcol);
        highp vec3 averageColor = ((topLeftColor + bottomRightColor) + bottomLeftColor) + topRightColor;
        averageColor = mat3(vec3(cred), vec3(cgreen), vec3(cblue)) * averageColor;
        FragColor = vec4(pow(averageColor, vec3(0.4545454680919647216796875)), 0.0);
    }
    else
    {
        FragColor = vec4(0.0);
    }
}

