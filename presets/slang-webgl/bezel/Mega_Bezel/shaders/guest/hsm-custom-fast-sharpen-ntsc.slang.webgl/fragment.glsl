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
    highp vec4 DerezedPassSize;
    highp float SHARPEN_ON;
    highp float CSHARPEN;
    highp float CCONTR;
    highp float CDETAILS;
    highp float DEBLUR;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D PrePass0;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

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
    if (params.SHARPEN_ON < 0.5)
    {
        FragColor = texture(Source, vTexCoord);
        return;
    }
    highp vec2 g01 = vec2((-0.5) * params.DerezedPassSize.z, 0.0);
    highp vec2 g21 = vec2(0.5 * params.DerezedPassSize.z, 0.0);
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
    highp vec3 dif = pow((mx1 - mn1) + vec3(9.9999997473787516355514526367188e-05), vec3(0.75));
    highp vec3 sharpen = mix(vec3(params.CSHARPEN * params.CDETAILS), vec3(params.CSHARPEN), dif);
    highp vec3 res = clamp(mix(c11, b11, -sharpen), mn1, mx1);
    if (params.DEBLUR > 1.125)
    {
        c01 = texture(PrePass0, vTexCoord + (g01 * 2.0)).xyz;
        c21 = texture(PrePass0, vTexCoord + (g21 * 2.0)).xyz;
        c11 = texture(PrePass0, vTexCoord).xyz;
        mn1 = sqrt(min(min(c01, c21), c11) * mn);
        mx1 = sqrt(max(max(c01, c21), c11) * mx);
        highp vec3 dif1 = max(res - mn1, vec3(0.0)) + vec3(9.9999997473787516355514526367188e-06);
        dif1 = pow(dif1, vec3(params.DEBLUR));
        highp vec3 dif2 = max(mx1 - res, vec3(0.0)) + vec3(9.9999997473787516355514526367188e-06);
        dif2 = pow(dif2, vec3(params.DEBLUR));
        highp vec3 ratio = dif1 / (dif1 + dif2);
        sharpen = min(mix(mn1, mx1, ratio), pow(res, mix(vec3(0.75), vec3(1.10000002384185791015625), res)));
        highp vec3 param = res;
        res = rgb2yiq(param);
        res.x = dot(sharpen, vec3(0.29890000820159912109375, 0.58700001239776611328125, 0.114000000059604644775390625));
        highp vec3 param_1 = res;
        res = max(yiq2rgb(param_1), vec3(0.0));
    }
    FragColor = vec4(res, 1.0);
}

