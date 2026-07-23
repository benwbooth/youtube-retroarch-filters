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
    highp float ApplyBloom;
    highp float fExposure;
    highp float iDebug;
    highp float fDirt_Intensity;
};

uniform Push params;

uniform highp sampler2D PreBloomPass;
uniform highp sampler2D tMagicBloom_1;
uniform highp sampler2D tMagicBloom_2;
uniform highp sampler2D tMagicBloom_3;
uniform highp sampler2D tMagicBloom_4;
uniform highp sampler2D tMagicBloom_5;
uniform highp sampler2D tMagicBloom_6;
uniform highp sampler2D tMagicBloom_7;
uniform highp sampler2D tMagicBloom_8;
uniform highp sampler2D tMagicBloom_Adapt;
uniform highp sampler2D tMagicBloom_Dirt;
uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
highp float iAdaptResolution;
int sigma;
highp float double_pi;
highp float lowest_mip;
highp vec3 luma_value;

highp vec3 tonemap(inout highp vec3 col, highp float exposure)
{
    col *= exposure;
    col = (((col * ((col * 0.1500000059604644775390625) + vec3(0.0500000007450580596923828125))) + vec3(0.0040000001899898052215576171875)) / ((col * ((col * 0.1500000059604644775390625) + vec3(0.5))) + vec3(0.0599999986588954925537109375))) - vec3(0.066666670143604278564453125);
    col *= 1.37906420230865478515625;
    return col;
}

highp vec3 blend_screen(highp vec3 a, highp vec3 b)
{
    return vec3(1.0) - ((vec3(1.0) - a) * (vec3(1.0) - b));
}

highp vec4 PS_Blend(highp vec2 uv)
{
    highp vec3 col = texture(PreBloomPass, uv).xyz;
    highp vec3 bloom = (((((((vec3(0.0) + texture(tMagicBloom_1, uv).xyz) + texture(tMagicBloom_2, uv).xyz) + texture(tMagicBloom_3, uv).xyz) + texture(tMagicBloom_4, uv).xyz) + texture(tMagicBloom_5, uv).xyz) + texture(tMagicBloom_6, uv).xyz) + texture(tMagicBloom_7, uv).xyz) + texture(tMagicBloom_8, uv).xyz;
    bloom /= vec3(8.0);
    highp float exposure = params.fExposure / max(texture(tMagicBloom_Adapt, vec2(0.0)).x, 9.9999997473787516355514526367188e-06);
    highp vec3 param = bloom;
    highp float param_1 = exposure;
    highp vec3 _178 = tonemap(param, param_1);
    bloom = _178;
    highp vec3 dirt = texture(tMagicBloom_Dirt, uv).xyz;
    dirt *= params.fDirt_Intensity;
    highp vec3 param_2 = bloom;
    highp vec3 param_3 = dirt * bloom;
    bloom = blend_screen(param_2, param_3);
    highp vec3 col_max = max(col, bloom);
    highp vec3 param_4 = col;
    highp vec3 param_5 = bloom;
    col = blend_screen(param_4, param_5);
    bvec3 _214 = bvec3(params.iDebug == 1.0);
    col = vec3(_214.x ? bloom.x : col.x, _214.y ? bloom.y : col.y, _214.z ? bloom.z : col.z);
    return vec4(col, 1.0);
}

void main()
{
    iAdaptResolution = 256.0;
    sigma = 2;
    double_pi = 6.283185482025146484375;
    lowest_mip = log2(iAdaptResolution) + 1.0;
    luma_value = vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875);
    if (params.ApplyBloom < 1.0)
    {
        FragColor = texture(PreBloomPass, vTexCoord);
        return;
    }
    highp vec2 param = vTexCoord;
    FragColor = PS_Blend(param);
}

