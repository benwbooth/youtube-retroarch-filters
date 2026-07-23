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
    highp float CSHARPEN;
    highp float CCONTR;
    highp float CDETAILS;
    highp float NDEBLUR;
    highp float DEDGE;
    highp float DESHARP;
    highp float DSMART;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D PrePass0;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float resmult;

highp float get_luma(highp vec3 c)
{
    return dot(c, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
}

highp vec3 rgb2yiq(highp vec3 col)
{
    return col * mat3(vec3(0.29890000820159912109375, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(0.595899999141693115234375, -0.2743999958038330078125, -0.3215999901294708251953125), vec3(0.21150000393390655517578125, -0.52289998531341552734375, 0.311399996280670166015625));
}

highp vec3 yiq2rgb(highp vec3 yiq)
{
    return yiq * mat3(vec3(1.0, 0.95599997043609619140625, 0.620999991893768310546875), vec3(1.0, -0.272000014781951904296875, -0.64740002155303955078125), vec3(1.0, -1.10599994659423828125, 1.70459997653961181640625));
}

void main()
{
    resmult = round(params.OriginalSize.x / 300.0);
    highp vec2 g01 = vec2(((-0.5) * resmult) * params.OriginalSize.z, 0.0);
    highp vec2 g21 = vec2((0.5 * resmult) * params.OriginalSize.z, 0.0);
    highp vec3 c01 = texture(Source, vTexCoord + g01).xyz;
    highp vec3 c21 = texture(Source, vTexCoord + g21).xyz;
    highp vec3 c11 = texture(Source, vTexCoord).xyz;
    highp vec3 b11 = (c01 + c21) * 0.5;
    highp float contrast = max(max(c11.x, c11.y), c11.z);
    contrast = mix(2.0 * params.CCONTR, params.CCONTR, contrast);
    highp vec3 mn = min(min(c01, c21), c11);
    highp vec3 mn1 = min(mn, c11 * (1.0 - contrast));
    highp vec3 mx = max(max(c01, c21), c11);
    highp vec3 mx1 = max(mx, c11 * (1.0 + contrast));
    highp vec3 dif = pow((mx1 - mn1) + vec3(9.9999997473787516355514526367188e-06), vec3(0.75));
    highp vec3 sharpen = mix(vec3(params.CSHARPEN * params.CDETAILS), vec3(params.CSHARPEN), dif);
    highp vec3 res = clamp(mix(c11, b11, -sharpen), mn1, mx1);
    if (params.NDEBLUR > 1.125)
    {
        highp vec2 tex0 = (floor(params.OriginalSize.xy * vTexCoord) + vec2(0.5)) * params.OriginalSize.zw;
        highp vec3 param = texture(PrePass0, vTexCoord + (g01 * 2.0)).xyz;
        highp float l01 = get_luma(param);
        highp vec3 param_1 = texture(PrePass0, vTexCoord + (g21 * 2.0)).xyz;
        highp float l21 = get_luma(param_1);
        highp vec3 param_2 = texture(PrePass0, tex0).xyz;
        highp float l11 = get_luma(param_2);
        highp float dth = texture(Source, vTexCoord).w;
        highp float DEB = max(mix(0.375 * params.NDEBLUR, params.NDEBLUR, max(1.0 - params.DSMART, dth)), 1.0);
        highp float v11 = min(min(l01, l21), l11);
        l11 = max(max(l01, l21), l11);
        highp vec3 param_3 = c01;
        highp vec3 param_4 = c21;
        highp vec3 param_5 = c11;
        highp float lmin = min(min(get_luma(param_3), get_luma(param_4)), get_luma(param_5));
        highp vec3 param_6 = c01;
        highp vec3 param_7 = c21;
        highp vec3 param_8 = c11;
        highp float lmax = max(max(get_luma(param_6), get_luma(param_7)), get_luma(param_8));
        highp float ln1 = min(mix(v11, lmin, lmin), lmin);
        highp float lx1 = max(mix(lmax, l11, lmax), lmax);
        highp vec3 param_9 = res;
        highp float r11 = get_luma(param_9);
        highp float dif1 = max(r11 - ln1, 0.0) + 9.9999997473787516355514526367188e-06;
        dif1 = pow(dif1, DEB);
        highp float dif2 = max(lx1 - r11, 0.0) + 9.9999997473787516355514526367188e-06;
        dif2 = pow(dif2, DEB);
        highp float ratio = dif1 / (dif1 + dif2);
        highp float lsharpen = mix(ln1, lx1, ratio);
        lsharpen = min(lsharpen, max(params.DEDGE * lsharpen, r11));
        highp vec3 param_10 = res;
        res = rgb2yiq(param_10);
        v11 = res.x;
        res.x = lsharpen;
        res.x = clamp(((1.0 + params.DESHARP) * res.x) - (params.DESHARP * v11), ln1 * (1.0 - contrast), lx1 * (1.0 + contrast));
        highp vec3 param_11 = res;
        res = max(yiq2rgb(param_11), vec3(0.0));
    }
    FragColor = vec4(res, 1.0);
}

