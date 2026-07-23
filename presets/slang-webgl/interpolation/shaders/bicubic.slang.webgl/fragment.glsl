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
    highp float B;
    highp float C;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float weight(highp float x)
{
    highp float ax = abs(x);
    if (ax < 1.0)
    {
        return ((pow(x, 2.0) * ((((12.0 - (9.0 * params.B)) - (6.0 * params.C)) * ax) + (((-18.0) + (12.0 * params.B)) + (6.0 * params.C)))) + (6.0 - (2.0 * params.B))) / 6.0;
    }
    else
    {
        if ((ax >= 1.0) && (ax < 2.0))
        {
            return (((pow(x, 2.0) * ((((-params.B) - (6.0 * params.C)) * ax) + ((6.0 * params.B) + (30.0 * params.C)))) + ((((-12.0) * params.B) - (48.0 * params.C)) * ax)) + ((8.0 * params.B) + (24.0 * params.C))) / 6.0;
        }
        else
        {
            return 0.0;
        }
    }
}

highp vec4 weight4(highp float x)
{
    highp float param = x - 2.0;
    highp float param_1 = x - 1.0;
    highp float param_2 = x;
    highp float param_3 = x + 1.0;
    return vec4(weight(param), weight(param_1), weight(param_2), weight(param_3));
}

highp vec3 pixel(highp float xpos, highp float ypos, highp sampler2D tex)
{
    return texture(tex, vec2(xpos, ypos)).xyz;
}

highp vec3 line_run(highp float ypos, highp vec4 xpos, highp vec4 linetaps, highp sampler2D tex)
{
    highp float param = xpos.x;
    highp float param_1 = ypos;
    highp float param_2 = xpos.y;
    highp float param_3 = ypos;
    highp float param_4 = xpos.z;
    highp float param_5 = ypos;
    highp float param_6 = xpos.w;
    highp float param_7 = ypos;
    return (((pixel(param, param_1, tex) * linetaps.x) + (pixel(param_2, param_3, tex) * linetaps.y)) + (pixel(param_4, param_5, tex) * linetaps.z)) + (pixel(param_6, param_7, tex) * linetaps.w);
}

void main()
{
    highp vec2 stepxy = vec2(1.0 / params.SourceSize.x, 1.0 / params.SourceSize.y);
    highp vec2 pos = vTexCoord + (stepxy * 0.5);
    highp vec2 f = fract(pos / stepxy);
    highp float param = 1.0 - f.x;
    highp vec4 linetaps = weight4(param);
    highp float param_1 = 1.0 - f.y;
    highp vec4 columntaps = weight4(param_1);
    linetaps /= vec4(((linetaps.x + linetaps.y) + linetaps.z) + linetaps.w);
    columntaps /= vec4(((columntaps.x + columntaps.y) + columntaps.z) + columntaps.w);
    highp vec2 xystart = ((vec2(-1.5) - f) * stepxy) + pos;
    highp vec4 xpos = vec4(xystart.x, xystart.x + stepxy.x, xystart.x + (stepxy.x * 2.0), xystart.x + (stepxy.x * 3.0));
    highp float param_2 = xystart.y;
    highp vec4 param_3 = xpos;
    highp vec4 param_4 = linetaps;
    highp float param_5 = xystart.y + stepxy.y;
    highp vec4 param_6 = xpos;
    highp vec4 param_7 = linetaps;
    highp float param_8 = xystart.y + (stepxy.y * 2.0);
    highp vec4 param_9 = xpos;
    highp vec4 param_10 = linetaps;
    highp float param_11 = xystart.y + (stepxy.y * 3.0);
    highp vec4 param_12 = xpos;
    highp vec4 param_13 = linetaps;
    highp vec4 final = vec4((((line_run(param_2, param_3, param_4, Source) * columntaps.x) + (line_run(param_5, param_6, param_7, Source) * columntaps.y)) + (line_run(param_8, param_9, param_10, Source) * columntaps.z)) + (line_run(param_11, param_12, param_13, Source) * columntaps.w), 1.0);
    FragColor = final;
}

