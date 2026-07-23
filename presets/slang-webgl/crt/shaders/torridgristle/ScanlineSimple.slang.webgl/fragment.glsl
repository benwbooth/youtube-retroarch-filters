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
    highp float ScanlineSize;
    highp float YIQAmount;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 Picture = texture(Source, vTexCoord).xyz;
    highp float HSBrightness = max(max(Picture.x, Picture.y), max(Picture.y, Picture.z));
    highp float YIQLuminance = ((0.2989999949932098388671875 * Picture.x) + (0.58700001239776611328125 * Picture.y)) + (0.114000000059604644775390625 * Picture.z);
    highp float HSBYIQHybrid = mix(HSBrightness, YIQLuminance, HSBrightness);
    highp float Scanline = mod(vTexCoord.y * params.OutputSize.y, params.ScanlineSize) / params.ScanlineSize;
    Scanline = 1.0 - (abs(Scanline - 0.5) * 2.0);
    Scanline = 1.0 - pow(1.0 - Scanline, 2.0);
    Scanline = clamp(sqrt(Scanline) - (1.0 - HSBYIQHybrid), 0.0, 1.0);
    Scanline /= HSBYIQHybrid;
    highp vec3 YIQApplication = Picture * mat3(vec3(0.2989999949932098388671875, 0.595715999603271484375, 0.211456000804901123046875), vec3(0.58700001239776611328125, -0.2744530141353607177734375, -0.52259099483489990234375), vec3(0.114000000059604644775390625, -0.3212629854679107666015625, 0.311134994029998779296875));
    YIQApplication.x *= Scanline;
    YIQApplication *= mat3(vec3(1.0), vec3(0.9563000202178955078125, -0.2721000015735626220703125, -1.10699999332427978515625), vec3(0.620999991893768310546875, -0.64740002155303955078125, 1.70459997653961181640625));
    FragColor = vec4(mix(Picture * Scanline, YIQApplication * mix(Scanline, 1.0, 0.75), vec3(params.YIQAmount)), 1.0);
}

