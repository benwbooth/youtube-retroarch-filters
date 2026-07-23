#version 300 es
precision highp float;
precision highp int;

const int _85[64] = int[](0, 32, 8, 40, 2, 34, 10, 42, 48, 16, 56, 24, 50, 18, 58, 26, 12, 44, 4, 36, 14, 46, 6, 38, 60, 28, 52, 20, 62, 30, 54, 22, 3, 35, 11, 43, 1, 33, 9, 41, 51, 19, 59, 27, 49, 17, 57, 25, 15, 47, 7, 39, 13, 45, 5, 37, 63, 31, 55, 23, 61, 29, 53, 21);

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
    highp float animate;
    highp float dither_size;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float find_closest(int x, int y, highp float c0)
{
    highp float limit = 0.0;
    if (x < 8)
    {
        limit = float(_85[(x * 8) + y] + 1) / 64.0;
    }
    if (c0 < limit)
    {
        return 0.0;
    }
    return 1.0;
}

void main()
{
    highp float Scale = (3.0 + (mod(2.0 * float(params.FrameCount), 32.0) * params.animate)) + params.dither_size;
    highp vec4 lum = vec4(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625, 0.0);
    highp float grayscale = dot(texture(Source, vTexCoord), lum);
    highp vec3 rgb = texture(Source, vTexCoord).xyz;
    highp vec2 xy = (vTexCoord * params.OutputSize.xy) * Scale;
    int x = int(mod(xy.x, 8.0));
    int y = int(mod(xy.y, 8.0));
    int param = x;
    int param_1 = y;
    highp float param_2 = rgb.x;
    highp vec3 finalRGB;
    finalRGB.x = find_closest(param, param_1, param_2);
    int param_3 = x;
    int param_4 = y;
    highp float param_5 = rgb.y;
    finalRGB.y = find_closest(param_3, param_4, param_5);
    int param_6 = x;
    int param_7 = y;
    highp float param_8 = rgb.z;
    finalRGB.z = find_closest(param_6, param_7, param_8);
    int param_9 = x;
    int param_10 = y;
    highp float param_11 = grayscale;
    highp float final = find_closest(param_9, param_10, param_11);
    FragColor = vec4(finalRGB, 1.0);
}

