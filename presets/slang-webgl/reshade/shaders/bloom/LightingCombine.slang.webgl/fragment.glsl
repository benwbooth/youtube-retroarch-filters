#version 300 es
precision highp float;
precision highp int;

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
uniform highp sampler2D SamplerBloom3;
uniform highp sampler2D SamplerBloom5;
uniform highp sampler2D Dirt;
uniform highp sampler2D LensFlare1;
uniform highp sampler2D Sprite;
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
    highp vec4 color = vec4(0.0);
    color = texture(Original, vTexCoord);
    highp vec3 colorbloom = vec3(0.0);
    colorbloom += (texture(SamplerBloom3, vTexCoord).xyz * 1.0);
    colorbloom += (texture(SamplerBloom5, vTexCoord).xyz * 9.0);
    colorbloom *= 0.100000001490116119384765625;
    colorbloom = clamp(colorbloom, vec3(0.0), vec3(1.0));
    highp float colorbloomgray = dot(colorbloom, vec3(0.333000004291534423828125));
    colorbloom = mix(vec3(colorbloomgray), colorbloom, vec3(global.fBloomSaturation));
    colorbloom *= fBloomTint;
    if (global.iBloomMixmode == 0.0)
    {
        highp vec4 _164 = color;
        highp vec3 _166 = _164.xyz + colorbloom;
        color.x = _166.x;
        color.y = _166.y;
        color.z = _166.z;
    }
    else
    {
        if (global.iBloomMixmode == 1.0)
        {
            highp vec4 _183 = color;
            highp vec3 _192 = vec3(1.0) - ((vec3(1.0) - _183.xyz) * (vec3(1.0) - colorbloom));
            color.x = _192.x;
            color.y = _192.y;
            color.z = _192.z;
        }
        else
        {
            if (global.iBloomMixmode == 2.0)
            {
                highp vec4 _206 = color;
                highp vec4 _208 = color;
                highp vec3 _228 = max(vec3(0.0), max(_206.xyz, mix(_208.xyz, vec3(1.0) - ((vec3(1.0) - clamp(colorbloom, vec3(0.0), vec3(1.0))) * (vec3(1.0) - clamp(colorbloom, vec3(0.0), vec3(1.0)))), vec3(1.0))));
                color.x = _228.x;
                color.y = _228.y;
                color.z = _228.z;
            }
            else
            {
                if (global.iBloomMixmode == 3.0)
                {
                    highp vec4 _242 = color;
                    highp vec3 _245 = max(_242.xyz, colorbloom);
                    color.x = _245.x;
                    color.y = _245.y;
                    color.z = _245.z;
                }
            }
        }
    }
    if (bAnamFlareEnable)
    {
        highp vec3 anamflare = fAnamFlareColor * (texture(SamplerBloom5, vTexCoord).w * 2.0);
        anamflare = max(anamflare, vec3(0.0));
        highp vec4 _274 = color;
        highp vec3 _276 = _274.xyz + pow(anamflare, vec3(1.0 / global.fAnamFlareCurve));
        color.x = _276.x;
        color.y = _276.y;
        color.z = _276.z;
    }
    if (bLensdirtEnable)
    {
        highp float lensdirtmult = dot(texture(SamplerBloom5, vTexCoord).xyz, vec3(0.333000004291534423828125));
        highp vec3 dirttex = texture(Dirt, vTexCoord).xyz;
        highp vec3 lensdirt = (dirttex * lensdirtmult) * global.fLensdirtIntensity;
        lensdirt = mix(vec3(dot(lensdirt, vec3(0.333000004291534423828125))), lensdirt, vec3(global.fLensdirtSaturation));
        if (global.iLensdirtMixmode == 0.0)
        {
            highp vec4 _322 = color;
            highp vec3 _324 = _322.xyz + lensdirt;
            color.x = _324.x;
            color.y = _324.y;
            color.z = _324.z;
        }
        else
        {
            if (global.iLensdirtMixmode == 1.0)
            {
                highp vec4 _337 = color;
                highp vec3 _346 = vec3(1.0) - ((vec3(1.0) - _337.xyz) * (vec3(1.0) - lensdirt));
                color.x = _346.x;
                color.y = _346.y;
                color.z = _346.z;
            }
            else
            {
                if (global.iLensdirtMixmode == 2.0)
                {
                    highp vec4 _359 = color;
                    highp vec4 _361 = color;
                    highp vec3 _381 = max(vec3(0.0), max(_359.xyz, mix(_361.xyz, vec3(1.0) - ((vec3(1.0) - clamp(lensdirt, vec3(0.0), vec3(1.0))) * (vec3(1.0) - clamp(lensdirt, vec3(0.0), vec3(1.0)))), vec3(1.0))));
                    color.x = _381.x;
                    color.y = _381.y;
                    color.z = _381.z;
                }
                else
                {
                    if (global.iLensdirtMixmode == 3.0)
                    {
                        highp vec4 _394 = color;
                        highp vec3 _397 = max(_394.xyz, lensdirt);
                        color.x = _397.x;
                        color.y = _397.y;
                        color.z = _397.z;
                    }
                }
            }
        }
    }
    if (((bAnamFlareEnable || bLenzEnable) || bGodrayEnable) || bChapFlareEnable)
    {
        highp vec3 lensflareSample = texture(LensFlare1, vTexCoord).xyz;
        highp vec3 lensflareMask = texture(Sprite, vTexCoord + (vec2(0.5) * params.SourceSize.zw)).xyz;
        lensflareMask += texture(Sprite, vTexCoord + (vec2(-0.5, 0.5) * params.SourceSize.zw)).xyz;
        lensflareMask += texture(Sprite, vTexCoord + (vec2(0.5, -0.5) * params.SourceSize.zw)).xyz;
        lensflareMask += texture(Sprite, vTexCoord + (vec2(-0.5) * params.SourceSize.zw)).xyz;
        highp vec4 _479 = color;
        highp vec3 _481 = _479.xyz + ((lensflareMask * 0.25) * lensflareSample);
        color.x = _481.x;
        color.y = _481.y;
        color.z = _481.z;
    }
    FragColor = color;
}

