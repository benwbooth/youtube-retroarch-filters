#version 300 es
precision highp float;
precision highp int;

const vec3 _360[19] = vec3[](vec3(0.89999997615814208984375, 0.00999999977648258209228515625, 4.0), vec3(0.699999988079071044921875, 0.25, 25.0), vec3(0.300000011920928955078125, 0.25, 15.0), vec3(1.0, 1.0, 5.0), vec3(-0.1500000059604644775390625, 20.0, 1.0), vec3(-0.300000011920928955078125, 20.0, 1.0), vec3(6.0), vec3(7.0), vec3(8.0), vec3(9.0), vec3(0.23999999463558197021484375, 1.0, 10.0), vec3(0.319999992847442626953125, 1.0, 10.0), vec3(0.4000000059604644775390625, 1.0, 10.0), vec3(0.5, -0.5, 2.0), vec3(2.0, 2.0, -5.0), vec3(-5.0, 0.20000000298023223876953125, 0.20000000298023223876953125), vec3(20.0, 0.5, 0.0), vec3(0.4000000059604644775390625, 1.0, 10.0), vec3(9.9999997473787516355514526367188e-06, 10.0, 20.0));
const vec3 _437[19] = vec3[](vec3(1.5, 1.5, 0.0), vec3(0.0, 1.5, 0.0), vec3(0.0, 0.0, 1.5), vec3(0.20000000298023223876953125, 0.25, 0.0), vec3(0.1500000059604644775390625, 0.0, 0.0), vec3(0.0, 0.0, 0.1500000059604644775390625), vec3(1.39999997615814208984375, 0.0, 0.0), vec3(1.0, 1.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 0.0, 1.39999997615814208984375), vec3(1.0, 0.300000011920928955078125, 0.0), vec3(1.0, 1.0, 0.0), vec3(0.0, 2.0, 4.0), vec3(0.20000000298023223876953125, 0.100000001490116119384765625, 0.0), vec3(0.0, 0.0, 1.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 1.0, 0.0), vec3(0.0, 0.0, 0.20000000298023223876953125), vec3(0.01200000010430812835693359375, 0.3129999935626983642578125, 0.587999999523162841796875));
const float _670[5] = float[](0.2270270287990570068359375, 0.1945945918560028076171875, 0.12162162363529205322265625, 0.0540540553629398345947265625, 0.01621621660888195037841796875);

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

highp vec3 GetDnB(highp sampler2D tex, highp vec2 coords)
{
    highp vec3 color = vec3(max(0.0, dot(textureLod(tex, coords, 4.0).xyz, vec3(0.333000004291534423828125)) - global.fChapFlareThreshold) * global.fChapFlareIntensity);
    return color;
}

highp vec3 GetDistortedTex(highp sampler2D tex, highp vec2 sample_center, highp vec2 sample_vector, highp vec3 distortion)
{
    highp vec2 final_vector = sample_center + (sample_vector * min(min(distortion.x, distortion.y), distortion.z));
    bool _171 = final_vector.x > 1.0;
    bool _178;
    if (!_171)
    {
        _178 = final_vector.y > 1.0;
    }
    else
    {
        _178 = _171;
    }
    bool _186;
    if (!_178)
    {
        _186 = final_vector.x < (-1.0);
    }
    else
    {
        _186 = _178;
    }
    bool _193;
    if (!_186)
    {
        _193 = final_vector.y < (-1.0);
    }
    else
    {
        _193 = _186;
    }
    if (_193)
    {
        return vec3(0.0);
    }
    else
    {
        highp vec2 param = sample_center + (sample_vector * distortion.x);
        highp vec2 param_1 = sample_center + (sample_vector * distortion.y);
        highp vec2 param_2 = sample_center + (sample_vector * distortion.z);
        return vec3(GetDnB(tex, param).x, GetDnB(tex, param_1).y, GetDnB(tex, param_2).z);
    }
}

highp vec3 GetBrightPass(highp vec2 coords)
{
    highp vec3 c = texture(Original, coords).xyz;
    highp vec3 bC = max(c - vec3(global.fFlareLuminance), vec3(0.0));
    highp float bright = dot(bC, vec3(1.0));
    bright = smoothstep(0.0, 0.5, bright);
    highp vec3 result = mix(vec3(0.0), c, vec3(bright));
    return result;
}

highp vec3 GetAnamorphicSample(int axis, inout highp vec2 coords, highp float blur)
{
    coords = (coords * 2.0) - vec2(1.0);
    coords.x /= (-blur);
    coords = (coords * 0.5) + vec2(0.5);
    highp vec2 param = coords;
    return GetBrightPass(param);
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
    highp vec4 lens = vec4(0.0);
    if (bLenzEnable)
    {
        highp vec2 lfcoord = vec2(0.0);
        highp vec3 lenstemp = vec3(0.0);
        highp vec2 distfact = vTexCoord - vec2(0.5);
        distfact.x *= (params.SourceSize.x / params.SourceSize.y);
        for (int i = 0; i < 19; i++)
        {
            lfcoord = distfact * _360[i].x;
            lfcoord *= pow(2.0 * length(distfact), _360[i].y * 3.5);
            lfcoord *= _360[i].z;
            lfcoord = vec2(0.5) - lfcoord;
            highp vec2 tempfact = (lfcoord - vec2(0.5)) * 2.0;
            highp float templensmult = clamp(1.0 - dot(tempfact, tempfact), 0.0, 1.0);
            highp vec3 lenstemp1 = vec3(dot(textureLod(Original, lfcoord, 1.0).xyz, vec3(0.333000004291534423828125)));
            lenstemp1 = max(vec3(0.0), lenstemp1 - vec3(global.fLenzThreshold));
            lenstemp1 *= (_437[i] * templensmult);
            lenstemp += lenstemp1;
        }
        highp vec4 _457 = lens;
        highp vec3 _459 = _457.xyz + (lenstemp * global.fLenzIntensity);
        lens.x = _459.x;
        lens.y = _459.y;
        lens.z = _459.z;
    }
    if (bChapFlareEnable)
    {
        highp vec2 sample_vector = (vec2(0.5) - vTexCoord) * global.fChapFlareDispersal;
        highp vec2 halo_vector = normalize(sample_vector) * global.fChapFlareSize;
        highp vec2 param = vTexCoord + halo_vector;
        highp vec2 param_1 = halo_vector;
        highp vec3 param_2 = fChapFlareCA * 2.5;
        highp vec3 chaplens = GetDistortedTex(Original, param, param_1, param_2);
        for (int j = 0; j < int(global.iChapFlareCount); j++)
        {
            highp vec2 foffset = sample_vector * float(j);
            highp vec2 param_3 = vTexCoord + foffset;
            highp vec2 param_4 = foffset;
            highp vec3 param_5 = fChapFlareCA;
            chaplens += GetDistortedTex(Original, param_3, param_4, param_5);
        }
        chaplens *= (1.0 / global.iChapFlareCount);
        highp vec4 _532 = lens;
        highp vec3 _534 = _532.xyz + chaplens;
        lens.x = _534.x;
        lens.y = _534.y;
        lens.z = _534.z;
    }
    if (bGodrayEnable)
    {
        highp vec2 texcoord2 = vTexCoord;
        highp vec2 deltaTexCoord = texcoord2 - vec2(0.5);
        deltaTexCoord *= ((1.0 / global.iGodraySamples) * global.fGodrayDensity);
        highp float illuminationDecay = 1.0;
        for (int g = 0; g < int(global.iGodraySamples); g++)
        {
            texcoord2 -= deltaTexCoord;
            highp vec4 sample2 = textureLod(Original, texcoord2, 0.0);
            sample2.w = clamp(dot(sample2.xyz, vec3(0.33329999446868896484375)) - global.fGodrayThreshold, 0.0, 1.0);
            sample2.x *= 1.0;
            sample2.y *= 0.949999988079071044921875;
            sample2.z *= 0.85000002384185791015625;
            sample2 *= (illuminationDecay * global.fGodrayWeight);
            highp vec4 _616 = lens;
            highp vec3 _618 = _616.xyz + (sample2.xyz * sample2.w);
            lens.x = _618.x;
            lens.y = _618.y;
            lens.z = _618.z;
            illuminationDecay *= global.fGodrayDecay;
        }
    }
    if (bAnamFlareEnable)
    {
        highp vec3 anamFlare = vec3(0.0);
        for (int z = -4; z < 5; z++)
        {
            int param_6 = 0;
            highp vec2 param_7 = vTexCoord + vec2(0.0, (float(z) * params.SourceSize.w) * 2.0);
            highp float param_8 = global.fFlareBlur;
            highp vec3 _660 = GetAnamorphicSample(param_6, param_7, param_8);
            anamFlare += ((_660 * fFlareTint) * _670[abs(z)]);
        }
        highp vec4 _687 = lens;
        highp vec3 _689 = _687.xyz + (anamFlare * global.fFlareIntensity);
        lens.x = _689.x;
        lens.y = _689.y;
        lens.z = _689.z;
    }
    FragColor = lens;
}

