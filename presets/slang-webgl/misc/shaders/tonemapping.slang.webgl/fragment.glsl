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
    highp float MAP1;
    highp float MAP2;
    highp float SPLIT_LINE;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float gamma;

highp vec3 linearToneMapping(inout highp vec3 color)
{
    highp float exposure = 1.0;
    color = clamp(color * exposure, vec3(0.0), vec3(1.0));
    color = pow(color, vec3(1.0 / gamma));
    return color;
}

highp vec3 simpleReinhardToneMapping(inout highp vec3 color)
{
    highp float exposure = 1.5;
    color *= (vec3(exposure) / (vec3(1.0) + (color / vec3(exposure))));
    color = pow(color, vec3(1.0 / gamma));
    return color;
}

highp vec3 lumaBasedReinhardToneMapping(inout highp vec3 color)
{
    highp float luma = dot(color, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
    highp float toneMappedLuma = luma / (1.0 + luma);
    color *= (toneMappedLuma / luma);
    color = pow(color, vec3(1.0 / gamma));
    return color;
}

highp vec3 whitePreservingLumaBasedReinhardToneMapping(inout highp vec3 color)
{
    highp float white = 2.0;
    highp float luma = dot(color, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
    highp float toneMappedLuma = (luma * (1.0 + (luma / (white * white)))) / (1.0 + luma);
    color *= (toneMappedLuma / luma);
    color = pow(color, vec3(1.0 / gamma));
    return color;
}

highp vec3 RomBinDaHouseToneMapping(inout highp vec3 color)
{
    color = exp(vec3(-1.0) / ((color * 2.7200000286102294921875) + vec3(0.1500000059604644775390625)));
    color = pow(color, vec3(1.0 / gamma));
    return color;
}

highp vec3 filmicToneMapping(inout highp vec3 color)
{
    color = max(vec3(0.0), color - vec3(0.0040000001899898052215576171875));
    color = (color * ((color * 6.19999980926513671875) + vec3(0.5))) / ((color * ((color * 6.19999980926513671875) + vec3(1.7000000476837158203125))) + vec3(0.0599999986588954925537109375));
    return color;
}

highp vec3 Uncharted2ToneMapping(inout highp vec3 color)
{
    highp float A = 0.1500000059604644775390625;
    highp float B = 0.5;
    highp float C = 0.100000001490116119384765625;
    highp float D = 0.20000000298023223876953125;
    highp float E = 0.0199999995529651641845703125;
    highp float F = 0.300000011920928955078125;
    highp float W = 11.19999980926513671875;
    highp float exposure = 2.0;
    color *= exposure;
    color = (((color * ((color * A) + vec3(C * B))) + vec3(D * E)) / ((color * ((color * A) + vec3(B))) + vec3(D * F))) - vec3(E / F);
    highp float white = (((W * ((A * W) + (C * B))) + (D * E)) / ((W * ((A * W) + B)) + (D * F))) - (E / F);
    color /= vec3(white);
    color = pow(color, vec3(1.0 / gamma));
    return color;
}

void main()
{
    gamma = 2.2000000476837158203125;
    highp vec3 color = texture(Source, vTexCoord).xyz;
    highp vec4 mapped = vec4(color, 1.0);
    if (params.MAP1 == 0.0)
    {
        highp vec3 param = color;
        highp vec3 _301 = linearToneMapping(param);
        mapped = vec4(_301, 1.0);
    }
    if (params.MAP1 == 1.0)
    {
        highp vec3 param_1 = color;
        highp vec3 _313 = simpleReinhardToneMapping(param_1);
        mapped = vec4(_313, 1.0);
    }
    if (params.MAP1 == 2.0)
    {
        highp vec3 param_2 = color;
        highp vec3 _325 = lumaBasedReinhardToneMapping(param_2);
        mapped = vec4(_325, 1.0);
    }
    if (params.MAP1 == 3.0)
    {
        highp vec3 param_3 = color;
        highp vec3 _338 = whitePreservingLumaBasedReinhardToneMapping(param_3);
        mapped = vec4(_338, 1.0);
    }
    if (params.MAP1 == 4.0)
    {
        highp vec3 param_4 = color;
        highp vec3 _351 = RomBinDaHouseToneMapping(param_4);
        mapped = vec4(_351, 1.0);
    }
    if (params.MAP1 == 5.0)
    {
        highp vec3 param_5 = color;
        highp vec3 _364 = filmicToneMapping(param_5);
        mapped = vec4(_364, 1.0);
    }
    if (params.MAP1 == 6.0)
    {
        highp vec3 param_6 = color;
        highp vec3 _377 = Uncharted2ToneMapping(param_6);
        mapped = vec4(_377, 1.0);
    }
    if (params.MAP1 == 7.0)
    {
        mapped = vec4(color, 1.0);
    }
    highp vec4 right;
    if (params.MAP2 == 0.0)
    {
        highp vec3 param_7 = color;
        highp vec3 _402 = linearToneMapping(param_7);
        right = vec4(_402, 1.0);
    }
    if (params.MAP2 == 1.0)
    {
        highp vec3 param_8 = color;
        highp vec3 _414 = simpleReinhardToneMapping(param_8);
        right = vec4(_414, 1.0);
    }
    if (params.MAP2 == 2.0)
    {
        highp vec3 param_9 = color;
        highp vec3 _426 = lumaBasedReinhardToneMapping(param_9);
        right = vec4(_426, 1.0);
    }
    if (params.MAP2 == 3.0)
    {
        highp vec3 param_10 = color;
        highp vec3 _438 = whitePreservingLumaBasedReinhardToneMapping(param_10);
        right = vec4(_438, 1.0);
    }
    if (params.MAP2 == 4.0)
    {
        highp vec3 param_11 = color;
        highp vec3 _450 = RomBinDaHouseToneMapping(param_11);
        right = vec4(_450, 1.0);
    }
    if (params.MAP2 == 5.0)
    {
        highp vec3 param_12 = color;
        highp vec3 _462 = filmicToneMapping(param_12);
        right = vec4(_462, 1.0);
    }
    if (params.MAP2 == 6.0)
    {
        highp vec3 param_13 = color;
        highp vec3 _474 = Uncharted2ToneMapping(param_13);
        right = vec4(_474, 1.0);
    }
    if (params.MAP2 == 7.0)
    {
        right = vec4(color, 1.0);
    }
    bvec4 _500 = bvec4(vTexCoord.x < params.SPLIT_LINE);
    mapped = vec4(_500.x ? mapped.x : right.x, _500.y ? mapped.y : right.y, _500.z ? mapped.z : right.z, _500.w ? mapped.w : right.w);
    FragColor = mapped;
}

