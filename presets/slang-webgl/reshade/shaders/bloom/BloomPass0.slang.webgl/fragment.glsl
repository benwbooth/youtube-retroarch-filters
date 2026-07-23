#version 300 es
precision highp float;
precision highp int;

const vec2 _126[4] = vec2[](vec2(1.0), vec2(1.0), vec2(-1.0, 1.0), vec2(-1.0));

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

uniform highp sampler2D Original;
uniform highp sampler2D Source;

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
    highp vec4 tempbloom = vec4(0.0);
    highp vec2 bloomuv = vec2(0.0);
    for (int i = 0; i < 4; i++)
    {
        bloomuv = (_126[i] * params.SourceSize.zw) * 2.0;
        bloomuv += vTexCoord;
        tempbloom = textureLod(Original, bloomuv, 0.0);
        tempbloom.w = max(0.0, dot(tempbloom.xyz, vec3(0.333000004291534423828125)) - global.fAnamFlareThreshold);
        highp vec4 _168 = tempbloom;
        highp vec3 _175 = max(vec3(0.0), _168.xyz - vec3(global.fBloomThreshold));
        tempbloom.x = _175.x;
        tempbloom.y = _175.y;
        tempbloom.z = _175.z;
        bloom += tempbloom;
    }
    bloom *= 0.25;
    FragColor = bloom;
}

