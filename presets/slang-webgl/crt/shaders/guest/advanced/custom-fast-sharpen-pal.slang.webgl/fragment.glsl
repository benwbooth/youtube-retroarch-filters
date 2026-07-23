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
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D PrePass0;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float get_luma(highp vec3 c)
{
    return dot(c, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
}

highp vec3 rgb2yuv(highp vec3 rgb)
{
    return rgb * mat3(vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(-0.14712999761104583740234375, -0.2888599932193756103515625, 0.43599998950958251953125), vec3(0.6150000095367431640625, -0.51498997211456298828125, -0.100010000169277191162109375));
}

highp vec3 yuv2rgb(highp vec3 yuv)
{
    return yuv * mat3(vec3(1.0, 0.0, 1.13982999324798583984375), vec3(1.0, -0.3946500122547149658203125, -0.5806000232696533203125), vec3(1.0, 2.0321099758148193359375, 0.0));
}

void main()
{
    highp vec2 g01 = vec2(-0.001562500023283064365386962890625, 0.0);
    highp vec2 g21 = vec2(0.001562500023283064365386962890625, 0.0);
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
        highp float DEB = params.NDEBLUR;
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
        res = rgb2yuv(param_10);
        v11 = res.x;
        res.x = lsharpen;
        res.x = clamp(((1.0 + params.DESHARP) * res.x) - (params.DESHARP * v11), ln1 * (1.0 - contrast), lx1 * (1.0 + contrast));
        highp vec3 param_11 = res;
        res = max(yuv2rgb(param_11), vec3(0.0));
    }
    FragColor = vec4(res, 1.0);
}

