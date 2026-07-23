#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp float screenLinesNum;
    highp float VHS_Bleed_toggle;
    highp float VHS_BleedMode_select;
    highp float bleedAmount;
    highp float VHS_FishEye_toggle;
    highp float VHS_FishEye_Hyperspace_toggle;
    highp float fisheyeBend;
    highp float cutoffX;
    highp float cutoffY;
    highp float cutoffFadeX;
    highp float cutoffFadeY;
    highp float VHS_Vignette_toggle;
    highp float vignetteAmount;
    highp float vignetteSpeed;
    highp float noiseLinesLum;
    highp float noiseQuantizeX;
    highp float VHS_FilmGrain_toggle;
    highp float filmGrainAmount;
    highp float VHS_YIQNoise_toggle;
    highp float signalNoiseType_select;
    highp float signalNoiseAmount;
    highp float signalNoisePower;
    highp float VHS_LineNoise_toggle;
    highp float lineNoiseAmount;
    highp float lineNoiseSpeed;
    highp float VHS_TapeNoise_toggle;
    highp float tapeNoiseTH;
    highp float tapeNoiseAmount;
    highp float tapeNoiseSpeed;
    highp float VHS_ScanLines_toggle;
    highp float scanLineWidth;
    highp float VHS_LinesFloat_toggle;
    highp float linesFloatSpeed;
    highp float VHS_Stretch_toggle;
    highp float VHS_Jitter_H_toggle;
    highp float jitterHAmount;
    highp float VHSJitter_V_toggle;
    highp float jitterVAmount;
    highp float jitterVSpeed;
    highp float VHS_Twitch_H_toggle;
    highp float twitchHFreq;
    highp float VHS_Twitch_V_toggle;
    highp float twitchVFreq;
    highp float VHS_SignalTweak_toggle;
    highp float signalAdjustY;
    highp float signalAdjustI;
    highp float signalAdjustQ;
    highp float signalShiftY;
    highp float signalShiftI;
    highp float signalShiftQ;
    highp float gammaCorection;
    highp float VHS_Feedback_toggle;
    highp float feedbackAmount;
    highp float feedbackFade;
    highp float feedbackThresh;
    highp float feedbackColor_R;
    highp float feedbackColor_G;
    highp float feedbackColor_B;
    highp float feedbackDebug_toggle;
    highp float noiseLinesNum;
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

in highp vec2 txcoord;
layout(location = 0) out highp vec4 FragColor;
bool VHS_Bleed;
int VHS_BleedMode;
bool VHS_FishEye;
bool VHS_FishEye_Hyperspace;
bool VHS_Vignette;
bool VHS_FilmGrain;
highp float filmGrainAmount;
bool VHS_YIQNoise;
int signalNoiseType;
bool VHS_LineNoise;
bool VHS_TapeNoise;
bool VHS_ScanLines;
bool VHS_LinesFloat;
bool VHS_Stretch;
bool VHS_Jitter_H;
bool VHS_Jitter_V;
bool VHS_Twitch_H;
bool VHS_Twitch_V;
bool VHS_SignalTweak;
bool VHS_Feedback;
highp vec3 feedbackColor;
bool feedbackDebug;

highp float hash(highp float n)
{
    return fract(sin(n) * 43758.546875);
}

highp float niq(highp vec3 x)
{
    highp vec3 p = floor(x);
    highp vec3 f = fract(x);
    f = (f * f) * (vec3(3.0) - (f * 2.0));
    highp float n = (p.x + (p.y * 57.0)) + (113.0 * p.z);
    highp float param = n + 0.0;
    highp float param_1 = n + 1.0;
    highp float param_2 = n + 57.0;
    highp float param_3 = n + 58.0;
    highp float param_4 = n + 113.0;
    highp float param_5 = n + 114.0;
    highp float param_6 = n + 170.0;
    highp float param_7 = n + 171.0;
    return mix(mix(mix(hash(param), hash(param_1), f.x), mix(hash(param_2), hash(param_3), f.x), f.y), mix(mix(hash(param_4), hash(param_5), f.x), mix(hash(param_6), hash(param_7), f.x), f.y), f.z);
}

highp float tapeNoiseLines(highp vec2 p, highp float t)
{
    highp float y = p.y * vec2(params.OutputSize.x, params.OutputSize.y).y;
    highp float s = t * 2.0;
    highp vec3 param = vec3((y * 0.00999999977648258209228515625) + s, 1.0, 1.0);
    highp vec3 param_1 = vec3(((y * 0.010999999940395355224609375) + 1000.0) + s, 1.0, 1.0);
    highp vec3 param_2 = vec3(((y * 0.5099999904632568359375) + 421.0) + s, 1.0, 1.0);
    return ((niq(param) + 0.0) * (niq(param_1) + 0.0)) * (niq(param_2) + 0.0);
}

highp float hash12(highp vec2 p)
{
    highp vec3 p3 = fract(p.xyx * vec3(443.897491455078125, 397.29730224609375, 491.187103271484375));
    p3 += vec3(dot(p3, p3.yzx + vec3(19.1900005340576171875)));
    return fract((p3.x * p3.z) * p3.y);
}

highp float tapeNoise(inout highp float nl, highp vec2 p, highp float t)
{
    highp vec2 param = fract(p + (vec2(0.2339999973773956298828125, 0.637000024318695068359375) * t));
    highp float nm = hash12(param);
    nm = pow(nm, 4.0) + 0.300000011920928955078125;
    nl *= nm;
    if (nl < global.tapeNoiseTH)
    {
        nl = 0.0;
    }
    else
    {
        nl = 1.0;
    }
    return nl;
}

highp float fmod(highp float a, highp float b)
{
    highp float c = fract(abs(a / b)) * abs(b);
    if (a < 0.0)
    {
        return -c;
    }
    else
    {
        return c;
    }
}

highp float rnd_rd(highp vec2 co)
{
    highp float param = dot(co, vec2(12.98980045318603515625, 78.233001708984375));
    highp float param_1 = 3.1400001049041748046875;
    return fract(sin(fmod(param, param_1)) * 43758.546875);
}

highp float rndln(highp vec2 p, highp float t)
{
    highp vec2 param = ((vec2(1.0, 2.0 * cos(t)) * t) * 8.0) + (p * 1.0);
    highp float sample_ln = rnd_rd(param);
    sample_ln *= sample_ln;
    return sample_ln;
}

highp float lineNoise(highp vec2 p, highp float t)
{
    highp vec2 param = (p * vec2(0.5, 1.0)) + vec2(1.0, 3.0);
    highp float param_1 = t;
    highp float n = rndln(param, param_1) * 20.0;
    highp float freq = abs(sin(t));
    highp float param_2 = ((p.y * 4.0) + (t / 2.0)) + sin(t + sin(t * 0.62999999523162841796875));
    highp float param_3 = freq;
    highp float c = n * smoothstep(fmod(param_2, param_3), 0.0, 0.949999988079071044921875);
    return c;
}

highp float filmGrain(highp vec2 uv, highp float t, highp float c)
{
    highp vec2 param = uv + vec2(0.070000000298023223876953125 * fract(t));
    return pow(hash12(param), 3.0);
}

void main()
{
    VHS_Bleed = global.VHS_Bleed_toggle != 0.0;
    VHS_BleedMode = int(global.VHS_BleedMode_select);
    VHS_FishEye = global.VHS_FishEye_toggle != 0.0;
    VHS_FishEye_Hyperspace = global.VHS_FishEye_Hyperspace_toggle != 0.0;
    VHS_Vignette = global.VHS_Vignette_toggle != 0.0;
    VHS_FilmGrain = global.VHS_FilmGrain_toggle != 0.0;
    filmGrainAmount = global.filmGrainAmount * 0.100000001490116119384765625;
    VHS_YIQNoise = global.VHS_YIQNoise_toggle != 0.0;
    signalNoiseType = int(global.signalNoiseType_select);
    VHS_LineNoise = global.VHS_LineNoise_toggle != 0.0;
    VHS_TapeNoise = global.VHS_TapeNoise_toggle != 0.0;
    VHS_ScanLines = global.VHS_ScanLines_toggle != 0.0;
    VHS_LinesFloat = global.VHS_LinesFloat_toggle != 0.0;
    VHS_Stretch = global.VHS_Stretch_toggle != 0.0;
    VHS_Jitter_H = global.VHS_Jitter_H_toggle != 0.0;
    VHS_Jitter_V = global.VHSJitter_V_toggle != 0.0;
    VHS_Twitch_H = global.VHS_Twitch_H_toggle != 0.0;
    VHS_Twitch_V = global.VHS_Twitch_V_toggle != 0.0;
    VHS_SignalTweak = global.VHS_SignalTweak_toggle != 0.0;
    VHS_Feedback = global.VHS_Feedback_toggle != 0.0;
    feedbackColor = vec3(global.feedbackColor_R, global.feedbackColor_G, global.feedbackColor_B);
    feedbackDebug = global.feedbackDebug_toggle != 0.0;
    highp float t = float(params.FrameCount) * 0.02500000037252902984619140625;
    highp vec2 p = txcoord;
    p.y = 1.0 - p.y;
    highp vec2 p_ = p * vec2(params.OutputSize.x, params.OutputSize.y);
    highp float ns = 0.0;
    highp float nt = 0.0;
    highp float nl = 0.0;
    highp float ntail = 0.0;
    if (VHS_TapeNoise)
    {
        highp vec2 param = p;
        highp float param_1 = t * global.tapeNoiseSpeed;
        nl = tapeNoiseLines(param, param_1) * 1.0;
        highp float param_2 = nl;
        highp vec2 param_3 = p;
        highp float param_4 = t * global.tapeNoiseSpeed;
        highp float _557 = tapeNoise(param_2, param_3, param_4);
        nt = _557 * 1.0;
        highp vec2 param_5 = p + vec2(0.00999999977648258209228515625, 0.0199999995529651641845703125);
        ntail = hash12(param_5);
    }
    if (VHS_LineNoise)
    {
        highp vec2 param_6 = p_;
        highp float param_7 = t * global.lineNoiseSpeed;
        ns += (lineNoise(param_6, param_7) * global.lineNoiseAmount);
    }
    if (VHS_FilmGrain)
    {
        highp vec2 param_8 = (p_ - (vec2(params.OutputSize.x, params.OutputSize.y) * 0.5)) * 0.5;
        highp float param_9 = t;
        highp float param_10 = 1.0;
        ns += (filmGrain(param_8, param_9, param_10) * filmGrainAmount);
    }
    FragColor = vec4(nt, nl, ns, ntail);
}

