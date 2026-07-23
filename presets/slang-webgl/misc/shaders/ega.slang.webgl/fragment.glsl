#version 300 es
precision highp float;
precision highp int;

const vec3 _86[19] = vec3[](vec3(0.0), vec3(1.0), vec3(0.3333333432674407958984375, 1.0, 1.0), vec3(1.0, 0.3333333432674407958984375, 1.0), vec3(0.0, 0.0, 0.666666686534881591796875), vec3(0.0, 0.666666686534881591796875, 0.0), vec3(0.0, 0.666666686534881591796875, 0.0), vec3(0.0, 0.666666686534881591796875, 0.0), vec3(0.0, 0.666666686534881591796875, 0.0), vec3(0.0, 0.666666686534881591796875, 0.666666686534881591796875), vec3(0.666666686534881591796875, 0.0, 0.0), vec3(0.666666686534881591796875, 0.0, 0.666666686534881591796875), vec3(0.666666686534881591796875, 0.3333333432674407958984375, 0.0), vec3(0.666666686534881591796875), vec3(0.3333333432674407958984375), vec3(0.3333333432674407958984375, 0.3333333432674407958984375, 1.0), vec3(0.3333333432674407958984375, 1.0, 0.3333333432674407958984375), vec3(1.0, 0.3333333432674407958984375, 0.3333333432674407958984375), vec3(1.0, 1.0, 0.3333333432674407958984375));
const vec3 _121[4] = vec3[](vec3(0.0), vec3(0.3333333432674407958984375, 1.0, 1.0), vec3(1.0, 0.3333333432674407958984375, 1.0), vec3(1.0));
const vec3 _137[2] = vec3[](vec3(0.0), vec3(0.3333333432674407958984375, 0.666666686534881591796875, 0.3333333432674407958984375));
const int _237[16] = int[](1, 9, 3, 11, 13, 5, 15, 7, 4, 12, 2, 10, 16, 8, 14, 6);
vec3 _144;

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
    highp float palette;
    highp float color_enhance;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float modu(highp float x, highp float y)
{
    return x - (y * floor(x / y));
}

highp vec3 nearest_rgbi(highp vec3 original)
{
    highp float min_dst = 2.0;
    int idx = 0;
    int set;
    if (params.palette == 2.0)
    {
        set = 19;
    }
    else
    {
        if (params.palette == 1.0)
        {
            set = 4;
        }
        else
        {
            if (params.palette == 1.0)
            {
                set = 2;
            }
        }
    }
    for (int i = 0; i < set; i++)
    {
        highp float dst = distance(original, _86[i]);
        if (dst < min_dst)
        {
            min_dst = dst;
            idx = i;
        }
    }
    if (params.palette == 2.0)
    {
        return _86[idx];
    }
    else
    {
        if (params.palette == 1.0)
        {
            return _121[idx];
        }
        else
        {
            if (params.palette == 0.0)
            {
                return _137[idx];
            }
        }
    }
}

void main()
{
    highp vec3 color = texture(Source, vTexCoord).xyz;
    highp vec2 tex = vTexCoord;
    highp vec2 res;
    res.x = params.SourceSize.x;
    if (params.SourceSize.y < 900.0)
    {
        res.y = params.SourceSize.y;
    }
    else
    {
        res.y = params.SourceSize.y / 2.0;
    }
    highp vec2 ditheu = tex * res;
    highp float param = ditheu.x;
    highp float param_1 = 4.0;
    highp float param_2 = ditheu.y;
    highp float param_3 = 4.0;
    int ditdex = (int(modu(param, param_1)) * 4) + int(modu(param_2, param_3));
    int ohyes;
    for (int i = ditdex; i < (ditdex + 16); i++)
    {
        ohyes = (_237[i - 15] * 2) - 21;
    }
    ohyes -= 6;
    color *= 255.0;
    color += vec3(float(ohyes));
    color /= vec3(255.0);
    highp vec3 param_4 = color * params.color_enhance;
    highp vec3 final = nearest_rgbi(param_4);
    FragColor = vec4(final, 1.0);
}

