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
    highp float CubicMode;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void select_bc(highp float mode, inout highp float B, out highp float C)
{
    if (mode < 0.5)
    {
        B = 0.3782157599925994873046875;
    }
    else
    {
        if (mode < 1.5)
        {
            B = 0.3333333432674407958984375;
        }
        else
        {
            B = 0.26201450824737548828125;
        }
    }
    C = 0.5 * (1.0 - B);
}

highp float cubic_bc_weight(highp float x, highp float B, highp float C)
{
    highp float ax = abs(x);
    highp float ax2 = ax * ax;
    highp float ax3 = ax2 * ax;
    if (ax < 1.0)
    {
        return (((((12.0 - (9.0 * B)) - (6.0 * C)) * ax3) + ((((-18.0) + (12.0 * B)) + (6.0 * C)) * ax2)) + (6.0 - (2.0 * B))) / 6.0;
    }
    else
    {
        if (ax < 2.0)
        {
            return ((((((-B) - (6.0 * C)) * ax3) + (((6.0 * B) + (30.0 * C)) * ax2)) + ((((-12.0) * B) - (48.0 * C)) * ax)) + ((8.0 * B) + (24.0 * C))) / 6.0;
        }
    }
    return 0.0;
}

highp vec3 sample_texel_center(highp vec2 center_px)
{
    return texture(Source, center_px * params.SourceSize.zw).xyz;
}

void main()
{
    highp float param = params.CubicMode;
    highp float param_1;
    highp float param_2;
    select_bc(param, param_1, param_2);
    highp float B = param_1;
    highp float C = param_2;
    highp vec2 pos = vTexCoord * params.SourceSize.xy;
    highp vec2 c = floor(pos - vec2(0.5)) + vec2(0.5);
    highp vec3 accum = vec3(0.0);
    highp float wsum = 0.0;
    for (int j = -1; j <= 2; j++)
    {
        for (int i = -1; i <= 2; i++)
        {
            highp vec2 sample_center = c + vec2(float(i), float(j));
            highp vec2 delta = pos - sample_center;
            highp float r = length(delta);
            if (r >= 2.0)
            {
                continue;
            }
            highp float param_3 = r;
            highp float param_4 = B;
            highp float param_5 = C;
            highp float w = cubic_bc_weight(param_3, param_4, param_5);
            if (w == 0.0)
            {
                continue;
            }
            highp vec2 param_6 = sample_center;
            accum += (sample_texel_center(param_6) * w);
            wsum += w;
        }
    }
    if (wsum > 0.0)
    {
        accum /= vec3(wsum);
    }
    FragColor = vec4(accum, 1.0);
}

