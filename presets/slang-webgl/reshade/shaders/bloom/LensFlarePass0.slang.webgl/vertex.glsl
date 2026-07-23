#version 300 es

struct UBO
{
    mat4 MVP;
    float iBloomMixmode;
    float fBloomThreshold;
    float fBloomAmount;
    float fBloomSaturation;
    float fBloomTint_r;
    float fBloomTint_g;
    float fBloomTint_b;
    float bLensdirtEnable_toggle;
    float iLensdirtMixmode;
    float fLensdirtIntensity;
    float fLensdirtSaturation;
    float fLensdirtTint_r;
    float fLensdirtTint_g;
    float fLensdirtTint_b;
    float bAnamFlareEnable_toggle;
    float fAnamFlareThreshold;
    float fAnamFlareWideness;
    float fAnamFlareAmount;
    float fAnamFlareCurve;
    float fAnamFlareColor_r;
    float fAnamFlareColor_g;
    float fAnamFlareColor_b;
    float bLenzEnable_toggle;
    float fLenzIntensity;
    float fLenzThreshold;
    float bChapFlareEnable_toggle;
    float fChapFlareThreshold;
    float iChapFlareCount;
    float fChapFlareDispersal;
    float fChapFlareSize;
    float fChapFlareCA_r;
    float fChapFlareCA_g;
    float fChapFlareCA_b;
    float fChapFlareIntensity;
    float bGodrayEnable_toggle;
    float fGodrayDecay;
    float fGodrayExposure;
    float fGodrayWeight;
    float fGodrayDensity;
    float fGodrayThreshold;
    float iGodraySamples;
    float fFlareLuminance;
    float fFlareBlur;
    float fFlareIntensity;
    float fFlareTint_r;
    float fFlareTint_g;
    float fFlareTint_b;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
vec3 fFlareTint;
vec3 fAnamFlareColor;
vec3 fLensdirtTint;
vec3 fBloomTint;
vec3 fChapFlareCA;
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
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

