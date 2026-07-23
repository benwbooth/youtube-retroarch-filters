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
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
highp mat3 rgb2yiq;
highp mat3 yiq2rgb;
highp float iGlobalTime;
highp float iTime;
highp vec2 iResolution;
int iFrame;

highp vec3 downsampleVideo(highp vec2 uv, highp vec2 pixelSize, ivec2 samples)
{
    highp vec2 uvStart = uv - (pixelSize / vec2(2.0));
    highp vec2 uvEnd = uv + pixelSize;
    highp vec3 result = vec3(0.0);
    for (int i_u = 0; i_u < samples.x; i_u++)
    {
        highp float u = mix(uvStart.x, uvEnd.x, float(i_u) / float(samples.x));
        for (int i_v = 0; i_v < samples.y; i_v++)
        {
            highp float v = mix(uvStart.y, uvEnd.y, float(i_v) / float(samples.y));
            result += texture(Source, vec2(u, v)).xyz;
        }
    }
    return (result / vec3(float(samples.x * samples.y))) * rgb2yiq;
}

highp vec3 downsampleVideo(highp vec2 fragCoord, highp vec2 downsampledRes)
{
    bool _188 = fragCoord.x > downsampledRes.x;
    bool _197;
    if (!_188)
    {
        _197 = fragCoord.y > downsampledRes.y;
    }
    else
    {
        _197 = _188;
    }
    if (_197)
    {
        return vec3(0.0);
    }
    highp vec2 uv = fragCoord / downsampledRes;
    highp vec2 pixelSize = vec2(1.0) / downsampledRes;
    ivec2 samples = ivec2(8, 3);
    pixelSize *= vec2(1.2000000476837158203125);
    highp vec2 param = uv;
    highp vec2 param_1 = pixelSize;
    ivec2 param_2 = samples;
    return downsampleVideo(param, param_1, param_2);
}

void mainImage(out highp vec4 fragColor, highp vec2 fragCoord)
{
    highp vec2 resLuminance = min(vec2(335.0, 576.0), iResolution);
    highp vec2 resChroma = min(vec2(40.0, 240.0), iResolution);
    highp vec2 param = fragCoord;
    highp vec2 param_1 = resLuminance;
    highp float luminance = downsampleVideo(param, param_1).x;
    highp vec2 param_2 = fragCoord;
    highp vec2 param_3 = resChroma;
    highp vec2 chroma = downsampleVideo(param_2, param_3).yz;
    fragColor = vec4(luminance, chroma, 1.0);
}

void main()
{
    rgb2yiq = mat3(vec3(0.2989999949932098388671875, 0.596000015735626220703125, 0.2109999954700469970703125), vec3(0.58700001239776611328125, -0.273999989032745361328125, -0.5230000019073486328125), vec3(0.114000000059604644775390625, -0.3219999969005584716796875, 0.3120000064373016357421875));
    yiq2rgb = mat3(vec3(1.0), vec3(0.95599997043609619140625, -0.272000014781951904296875, -1.10599994659423828125), vec3(0.620999991893768310546875, -0.647000014781951904296875, 1.70299994945526123046875));
    iGlobalTime = float(params.FrameCount) * 0.02500000037252902984619140625;
    iTime = float(params.FrameCount) * 0.02500000037252902984619140625;
    iResolution = params.OutputSize.xy;
    iFrame = int(params.FrameCount);
    highp vec2 param_1 = params.OutputSize.xy * vTexCoord;
    highp vec4 param;
    mainImage(param, param_1);
    FragColor = param;
}

