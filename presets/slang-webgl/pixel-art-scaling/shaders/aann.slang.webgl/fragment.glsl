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
    highp float NOGAMMA;
    highp float MASKING;
    highp float BILINEAR;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 percent(highp float ssize, inout highp float tsize, highp float coord)
{
    if (params.BILINEAR == 1.0)
    {
        tsize = ssize;
    }
    highp float minfull = (((coord * tsize) - 0.5) / tsize) * ssize;
    highp float maxfull = (((coord * tsize) + 0.5) / tsize) * ssize;
    highp float realfull = floor(maxfull);
    if (minfull > realfull)
    {
        return vec3(1.0, (realfull + 0.5) / ssize, (realfull + 0.5) / ssize);
    }
    return vec3((maxfull - realfull) / (maxfull - minfull), (realfull - 0.5) / ssize, (realfull + 0.5) / ssize);
}

highp vec3 srgb2linear(highp vec3 srgb)
{
    highp float _42;
    if (srgb.x > 0.0404482372105121612548828125)
    {
        _42 = pow((srgb.x * 0.94786727428436279296875) + 0.0521326996386051177978515625, 2.400000095367431640625);
    }
    else
    {
        _42 = srgb.x * 0.077399380505084991455078125;
    }
    highp float _63;
    if (srgb.y > 0.0404482372105121612548828125)
    {
        _63 = pow((srgb.y * 0.94786727428436279296875) + 0.0521326996386051177978515625, 2.400000095367431640625);
    }
    else
    {
        _63 = srgb.y * 0.077399380505084991455078125;
    }
    highp float _80;
    if (srgb.z > 0.0404482372105121612548828125)
    {
        _80 = pow((srgb.z * 0.94786727428436279296875) + 0.0521326996386051177978515625, 2.400000095367431640625);
    }
    else
    {
        _80 = srgb.z * 0.077399380505084991455078125;
    }
    return vec3(_42, _63, _80);
}

highp vec3 rgb2vry(highp vec3 rgb)
{
    if (params.NOGAMMA == 1.0)
    {
        return rgb;
    }
    highp vec3 param = rgb;
    highp vec3 linear = srgb2linear(param);
    highp vec3 vry = vec3(pow(((linear.x * 0.2125999927520751953125) + (linear.y * 0.715200006961822509765625)) + (linear.z * 0.072200000286102294921875), 0.3333333432674407958984375), linear.x - linear.y, ((linear.x + linear.y) * 0.5) - linear.z);
    return vry;
}

highp vec3 vry_interp(highp vec3 first, highp vec3 second, highp float frac)
{
    if (params.NOGAMMA == 1.0)
    {
        return (first * (1.0 - frac)) + (second * frac);
    }
    highp float new_luma = (first.x * (1.0 - frac)) + (second.x * frac);
    highp float linear_span = pow(second.x, 3.0) - pow(first.x, 3.0);
    if (linear_span == 0.0)
    {
        linear_span = 1.0;
    }
    highp float luma_fraction = (pow(new_luma, 3.0) - pow(first.x, 3.0)) / linear_span;
    return vec3(new_luma, (first.y * (1.0 - luma_fraction)) + (second.y * luma_fraction), (first.z * (1.0 - luma_fraction)) + (second.z * luma_fraction));
}

highp vec3 linear2srgb(highp vec3 linear)
{
    highp float _100;
    if (linear.x > 0.00313066854141652584075927734375)
    {
        _100 = (pow(linear.x, 0.4166666567325592041015625) * 1.05499994754791259765625) - 0.054999999701976776123046875;
    }
    else
    {
        _100 = linear.x * 12.9200000762939453125;
    }
    highp float _120;
    if (linear.y > 0.00313066854141652584075927734375)
    {
        _120 = (pow(linear.y, 0.4166666567325592041015625) * 1.05499994754791259765625) - 0.054999999701976776123046875;
    }
    else
    {
        _120 = linear.y * 12.9200000762939453125;
    }
    highp float _136;
    if (linear.z > 0.00313066854141652584075927734375)
    {
        _136 = (pow(linear.z, 0.4166666567325592041015625) * 1.05499994754791259765625) - 0.054999999701976776123046875;
    }
    else
    {
        _136 = linear.z * 12.9200000762939453125;
    }
    return vec3(_100, _120, _136);
}

highp vec3 vry2rgb(highp vec3 vry)
{
    if (params.NOGAMMA == 1.0)
    {
        return vry;
    }
    highp float t = pow(vry.x, 3.0);
    highp vec3 rgb = vec3((t + (vry.y * 0.75129997730255126953125)) + (vry.z * 0.072200000286102294921875), (t - (vry.y * 0.2486999928951263427734375)) + (vry.z * 0.072200000286102294921875), (t + (vry.y * 0.2513000071048736572265625)) - (vry.z * 0.927799999713897705078125));
    highp vec3 param = rgb;
    return linear2srgb(param);
}

void main()
{
    highp vec2 viewportSize = global.OutputSize.xy;
    highp vec2 gameCoord = vTexCoord;
    if (params.MASKING == 1.0)
    {
        highp float hscale = viewportSize.x / global.SourceSize.x;
        highp float vscale = viewportSize.y / global.SourceSize.y;
        viewportSize.x += (hscale * 16.0);
        viewportSize.y += (vscale * 16.0);
        gameCoord.x = (8.0 + (gameCoord.x * global.SourceSize.x)) / (global.SourceSize.x + 16.0);
        gameCoord.y = (8.0 + (gameCoord.y * global.SourceSize.y)) / (global.SourceSize.y + 16.0);
    }
    highp float param = global.SourceSize.x;
    highp float param_1 = viewportSize.x;
    highp float param_2 = gameCoord.x;
    highp vec3 _470 = percent(param, param_1, param_2);
    highp vec3 xstuff = _470;
    highp float param_3 = global.SourceSize.y;
    highp float param_4 = viewportSize.y;
    highp float param_5 = gameCoord.y;
    highp vec3 _481 = percent(param_3, param_4, param_5);
    highp vec3 ystuff = _481;
    highp float xkeep = xstuff.x;
    highp float ykeep = ystuff.x;
    highp vec3 param_6 = texture(Source, vec2(xstuff.y, ystuff.y)).xyz;
    highp vec3 a = rgb2vry(param_6);
    highp vec3 param_7 = texture(Source, vec2(xstuff.z, ystuff.y)).xyz;
    highp vec3 b = rgb2vry(param_7);
    highp vec3 param_8 = texture(Source, vec2(xstuff.y, ystuff.z)).xyz;
    highp vec3 c = rgb2vry(param_8);
    highp vec3 param_9 = texture(Source, vec2(xstuff.z, ystuff.z)).xyz;
    highp vec3 d = rgb2vry(param_9);
    highp vec3 param_10 = a;
    highp vec3 param_11 = b;
    highp float param_12 = xkeep;
    highp vec3 x1 = vry_interp(param_10, param_11, param_12);
    highp vec3 param_13 = c;
    highp vec3 param_14 = d;
    highp float param_15 = xkeep;
    highp vec3 x2 = vry_interp(param_13, param_14, param_15);
    highp vec3 param_16 = x1;
    highp vec3 param_17 = x2;
    highp float param_18 = ykeep;
    highp vec3 result = vry_interp(param_16, param_17, param_18);
    highp vec3 param_19 = result;
    FragColor = vec4(vry2rgb(param_19), 1.0);
}

