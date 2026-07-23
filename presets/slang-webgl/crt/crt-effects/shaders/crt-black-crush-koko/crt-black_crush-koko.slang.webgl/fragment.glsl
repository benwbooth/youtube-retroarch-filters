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
    uint FrameCount;
    highp float ADPT_BLK_RANGE;
};

uniform Push params;

uniform highp sampler2D black_crush_avglum_pass;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 scale_to_range(highp vec3 x, highp float dmin, highp float dmax)
{
    return (x * (dmax - dmin)) + vec3(dmin);
}

highp vec3 adaptive_black(highp vec3 c, highp float lum_in, highp float range, bool dark_crush)
{
    if (dark_crush)
    {
        highp vec3 param = c;
        highp float param_1 = (-lum_in) * range;
        highp float param_2 = 1.0;
        return clamp(scale_to_range(param, param_1, param_2), vec3(0.0), vec3(1.0));
    }
    else
    {
        return pow(c, vec3(1.0 + ((lum_in * 2.0) * range)));
    }
}

void main()
{
    highp float lum = textureLod(black_crush_avglum_pass, vec2(0.5), 20.0).w;
    highp vec3 c = texture(black_crush_avglum_pass, vTexCoord).xyz;
    highp vec3 param = c;
    highp float param_1 = lum;
    highp float param_2 = abs(params.ADPT_BLK_RANGE);
    bool param_3 = params.ADPT_BLK_RANGE > 0.0;
    c = adaptive_black(param, param_1, param_2, param_3);
    FragColor.x = c.x;
    FragColor.y = c.y;
    FragColor.z = c.z;
}

