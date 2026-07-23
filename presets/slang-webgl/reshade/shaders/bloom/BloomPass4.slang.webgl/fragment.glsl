#version 300 es
precision highp float;
precision highp int;

const float _151[11] = float[](0.0826070010662078857421875, 0.080977000296115875244140625, 0.076275996863842010498046875, 0.06904099881649017333984375, 0.0600490011274814605712890625, 0.050186999142169952392578125, 0.0403059981763362884521484375, 0.0311050005257129669189453125, 0.02306599915027618408203125, 0.0164359994232654571533203125, 0.01125399954617023468017578125);

struct UBO
{
    highp mat4 MVP;
    highp float iBloomMixmode;
    highp float fBloomThreshold;
    highp float fBloomAmount;
    highp float fBloomSaturation;
    highp float fBloomTint_r;
    highp float fBloomTint_g;
    highp float fBloomTint_b;
    highp float bLensdirtEnable_toggle;
    highp float iLensdirtMixmode;
    highp float fLensdirtIntensity;
    highp float fLensdirtSaturation;
    highp float fLensdirtTint_r;
    highp float fLensdirtTint_g;
    highp float fLensdirtTint_b;
    highp float bAnamFlareEnable_toggle;
    highp float fAnamFlareThreshold;
    highp float fAnamFlareWideness;
    highp float fAnamFlareAmount;
    highp float fAnamFlareCurve;
    highp float fAnamFlareColor_r;
    highp float fAnamFlareColor_g;
    highp float fAnamFlareColor_b;
    highp float bLenzEnable_toggle;
    highp float fLenzIntensity;
    highp float fLenzThreshold;
    highp float bChapFlareEnable_toggle;
    highp float fChapFlareThreshold;
    highp float iChapFlareCount;
    highp float fChapFlareDispersal;
    highp float fChapFlareSize;
    highp float fChapFlareCA_r;
    highp float fChapFlareCA_g;
    highp float fChapFlareCA_b;
    highp float fChapFlareIntensity;
    highp float bGodrayEnable_toggle;
    highp float fGodrayDecay;
    highp float fGodrayExposure;
    highp float fGodrayWeight;
    highp float fGodrayDensity;
    highp float fGodrayThreshold;
    highp float iGodraySamples;
    highp float fFlareLuminance;
    highp float fFlareBlur;
    highp float fFlareIntensity;
    highp float fFlareTint_r;
    highp float fFlareTint_g;
    highp float fFlareTint_b;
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

uniform highp sampler2D SamplerBloom4;
uniform highp sampler2D Source;
uniform highp sampler2D Original;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp vec3 fFlareTint;
highp vec3 fAnamFlareColor;
highp vec3 fLensdirtTint;
highp vec3 fBloomTint;
highp vec3 fChapFlareCA;
bool bGodrayEnable;
bool bChapFlareEnable;
bool bLenzEnable;
bool bAnamFlareEnable;
bool bLensdirtEnable;

highp vec4 GaussBlur22(highp vec2 coord, highp sampler2D tex, highp float mult, highp float lodlevel, bool isBlurVert)
{
    highp vec4 sum = vec4(0.0);
    bvec2 _123 = bvec2(isBlurVert);
    highp vec2 axis = vec2(_123.x ? vec2(0.0, 1.0).x : vec2(1.0, 0.0).x, _123.y ? vec2(0.0, 1.0).y : vec2(1.0, 0.0).y);
    for (int i = -10; i < 11; i++)
    {
        highp float currweight = _151[abs(i)];
        sum += (textureLod(tex, coord + (((axis * float(i)) * params.SourceSize.zw) * mult), lodlevel) * currweight);
    }
    return sum;
}

void main()
{
    fFlareTint = vec3(global.fFlareTint_r, global.fFlareTint_g, global.fFlareTint_b);
    fAnamFlareColor = vec3(global.fAnamFlareColor_r, global.fAnamFlareColor_g, global.fAnamFlareColor_b);
    fLensdirtTint = vec3(global.fLensdirtTint_r, global.fLensdirtTint_g, global.fLensdirtTint_b);
    fBloomTint = vec3(global.fBloomTint_r, global.fBloomTint_g, global.fBloomTint_b);
    fChapFlareCA = vec3(global.fChapFlareCA_r, global.fChapFlareCA_g, global.fChapFlareCA_b);
    bGodrayEnable = global.bGodrayEnable_toggle != 0.0;
    bChapFlareEnable = global.bChapFlareEnable_toggle != 0.0;
    bLenzEnable = global.bLenzEnable_toggle != 0.0;
    bAnamFlareEnable = global.bAnamFlareEnable_toggle != 0.0;
    bLensdirtEnable = global.bLensdirtEnable_toggle != 0.0;
    highp vec4 bloom = vec4(0.0);
    highp vec2 param = vTexCoord;
    highp float param_1 = 16.0;
    highp float param_2 = 0.0;
    bool param_3 = true;
    highp vec3 _202 = GaussBlur22(param, SamplerBloom4, param_1, param_2, param_3).xyz * 2.5;
    bloom.x = _202.x;
    bloom.y = _202.y;
    bloom.z = _202.z;
    highp vec2 param_4 = vTexCoord;
    highp float param_5 = 32.0 * global.fAnamFlareWideness;
    highp float param_6 = 0.0;
    bool param_7 = false;
    bloom.w = GaussBlur22(param_4, SamplerBloom4, param_5, param_6, param_7).w * 2.5;
    FragColor = bloom;
}

