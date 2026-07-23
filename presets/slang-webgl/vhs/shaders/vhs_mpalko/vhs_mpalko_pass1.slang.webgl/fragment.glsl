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

highp vec4 cubic(highp float v)
{
    highp vec4 n = vec4(1.0, 2.0, 3.0, 4.0) - vec4(v);
    highp vec4 s = (n * n) * n;
    highp float x = s.x;
    highp float y = s.y - (4.0 * s.x);
    highp float z = (s.z - (4.0 * s.y)) + (6.0 * s.x);
    highp float w = ((6.0 - x) - y) - z;
    return vec4(x, y, z, w) * 0.16666667163372039794921875;
}

highp vec4 textureBicubic(highp sampler2D tex, inout highp vec2 texCoords)
{
    highp vec2 texSize = vec2(textureSize(tex, 0));
    highp vec2 invTexSize = vec2(1.0) / texSize;
    texCoords = (texCoords * texSize) - vec2(0.5);
    highp vec2 fxy = fract(texCoords);
    texCoords -= fxy;
    highp float param = fxy.x;
    highp vec4 xcubic = cubic(param);
    highp float param_1 = fxy.y;
    highp vec4 ycubic = cubic(param_1);
    highp vec4 c = texCoords.xxyy + vec4(-0.5, 1.5, -0.5, 1.5);
    highp vec4 s = vec4(xcubic.xz + xcubic.yw, ycubic.xz + ycubic.yw);
    highp vec4 offset = c + (vec4(xcubic.yw, ycubic.yw) / s);
    offset *= invTexSize.xxyy;
    highp vec4 sample0 = texture(tex, offset.xz);
    highp vec4 sample1 = texture(tex, offset.yz);
    highp vec4 sample2 = texture(tex, offset.xw);
    highp vec4 sample3 = texture(tex, offset.yw);
    highp float sx = s.x / (s.x + s.y);
    highp float sy = s.z / (s.z + s.w);
    return mix(mix(sample3, sample2, vec4(sx)), mix(sample1, sample0, vec4(sx)), vec4(sy));
}

void mainImage(out highp vec4 fragColor, highp vec2 fragCoord)
{
    highp vec2 uv = fragCoord / iResolution;
    highp vec2 resLuminance = min(vec2(335.0, 576.0), iResolution);
    highp vec2 resChroma = min(vec2(40.0, 240.0), iResolution);
    highp vec2 uvLuminance = uv * (resLuminance / iResolution);
    highp vec2 uvChroma = uv * (resChroma / iResolution);
    highp vec2 param = uvLuminance;
    highp vec4 _299 = textureBicubic(Source, param);
    highp float luminance = _299.x;
    highp vec2 param_1 = uvChroma;
    highp vec4 _304 = textureBicubic(Source, param_1);
    highp vec2 chroma = _304.yz;
    highp vec3 result = vec3(luminance, chroma) * yiq2rgb;
    fragColor = vec4(result, 1.0);
}

void main()
{
    rgb2yiq = mat3(vec3(0.2989999949932098388671875, 0.596000015735626220703125, 0.2109999954700469970703125), vec3(0.58700001239776611328125, -0.273999989032745361328125, -0.5230000019073486328125), vec3(0.114000000059604644775390625, -0.3219999969005584716796875, 0.3120000064373016357421875));
    yiq2rgb = mat3(vec3(1.0), vec3(0.95599997043609619140625, -0.272000014781951904296875, -1.10599994659423828125), vec3(0.620999991893768310546875, -0.647000014781951904296875, 1.70299994945526123046875));
    iGlobalTime = float(params.FrameCount) * 0.02500000037252902984619140625;
    iTime = float(params.FrameCount) * 0.02500000037252902984619140625;
    iResolution = params.OutputSize.xy;
    highp vec2 param_1 = params.OutputSize.xy * vTexCoord;
    highp vec4 param;
    mainImage(param, param_1);
    FragColor = param;
}

