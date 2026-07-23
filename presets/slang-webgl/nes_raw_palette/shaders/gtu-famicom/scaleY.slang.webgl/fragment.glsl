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
    highp float noScanlines;
    highp float tvVerticalResolution;
    highp float blackLevel;
    highp float contrast;
    highp float gamma;
    highp float cropOverscan_y;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float normalGaussIntegral(highp float x)
{
    highp float a1 = 0.4361836016178131103515625;
    highp float a2 = -0.12016759812831878662109375;
    highp float a3 = 0.937297999858856201171875;
    highp float p = 0.3326700031757354736328125;
    highp float t = 1.0 / (1.0 + (p * abs(x)));
    return (0.5 - ((exp(((-x) * x) * 0.5) / 2.5066282749176025390625) * (t * (a1 + (t * (a2 + (a3 * t))))))) * sign(x);
}

highp vec3 scanlines(highp float x, inout highp vec3 c)
{
    highp float temp = 2.5066282749176025390625 * (params.tvVerticalResolution * params.SourceSize.w);
    highp float rrr = 0.5 * (params.SourceSize.y * params.OutputSize.w);
    highp float x1 = (x + rrr) * temp;
    highp float x2 = (x - rrr) * temp;
    highp float param = x1;
    highp float param_1 = x2;
    c.x *= (normalGaussIntegral(param) - normalGaussIntegral(param_1));
    highp float param_2 = x1;
    highp float param_3 = x2;
    c.y *= (normalGaussIntegral(param_2) - normalGaussIntegral(param_3));
    highp float param_4 = x1;
    highp float param_5 = x2;
    c.z *= (normalGaussIntegral(param_4) - normalGaussIntegral(param_5));
    c *= (params.OutputSize.y * params.SourceSize.w);
    return c;
}

void main()
{
    highp vec2 offset = fract((vTexCoord * params.SourceSize.xy) - vec2(0.5));
    highp vec3 tempColor = vec3(0.0);
    highp float range = ceil(0.5 + (params.SourceSize.y / params.tvVerticalResolution));
    range = min(range, 255.0);
    highp float i;
    if (params.noScanlines > 0.0)
    {
        i = 1.0 - range;
        for (; i < (range + 1.0); i += 1.0)
        {
            highp float _313 = ((((3.1415927410125732421875 * (params.tvVerticalResolution * params.SourceSize.w)) * min(abs(offset.y - i) + 0.5, 1.0 / (params.tvVerticalResolution * params.SourceSize.w))) + sin((3.1415927410125732421875 * (params.tvVerticalResolution * params.SourceSize.w)) * min(abs(offset.y - i) + 0.5, 1.0 / (params.tvVerticalResolution * params.SourceSize.w)))) - ((3.1415927410125732421875 * (params.tvVerticalResolution * params.SourceSize.w)) * min(max(abs(offset.y - i) - 0.5, (-1.0) / (params.tvVerticalResolution * params.SourceSize.w)), 1.0 / (params.tvVerticalResolution * params.SourceSize.w)))) - sin((3.1415927410125732421875 * (params.tvVerticalResolution * params.SourceSize.w)) * min(max(abs(offset.y - i) - 0.5, (-1.0) / (params.tvVerticalResolution * params.SourceSize.w)), 1.0 / (params.tvVerticalResolution * params.SourceSize.w)));
            tempColor += (texture(Source, vec2(vTexCoord.x, vTexCoord.y - ((offset.y - i) * params.SourceSize.w))).xyz * (_313 / 6.283185482025146484375));
        }
    }
    else
    {
        i = 1.0 - range;
        for (; i < (range + 1.0); i += 1.0)
        {
            highp float param = offset.y - i;
            highp vec3 param_1 = texture(Source, vec2(vTexCoord.x, vTexCoord.y - ((offset.y - i) * params.SourceSize.w))).xyz;
            highp vec3 _355 = scanlines(param, param_1);
            tempColor += _355;
        }
    }
    tempColor -= vec3(params.blackLevel);
    tempColor *= (vec3(params.contrast) / vec3(1.0 - params.blackLevel));
    tempColor = pow(tempColor, vec3(params.gamma));
    FragColor = vec4(tempColor, 1.0);
}

