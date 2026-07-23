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
    int FrameDirection;
};

uniform Push params;

uniform highp sampler2D Original;
uniform highp sampler2D tape;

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

highp float onOff(highp float a, highp float b, highp float c, highp float t)
{
    return step(c, sin(t + (a * cos(t * b))));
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

highp vec2 twitchVertical(highp float freq, inout highp vec2 uv, highp float t)
{
    highp float param = freq;
    highp float param_1 = 3.0;
    highp float param_2 = 0.89999997615814208984375;
    highp float param_3 = t;
    highp float vShift = 0.4000000059604644775390625 * onOff(param, param_1, param_2, param_3);
    vShift *= ((sin(t) * sin(t * 20.0)) + (0.5 + ((0.100000001490116119384765625 * sin(t * 200.0)) * cos(t))));
    highp float param_4 = uv.y + vShift;
    highp float param_5 = 1.0;
    uv.y = fmod(param_4, param_5);
    return uv;
}

highp vec2 twitchHorizonal(highp float freq, inout highp vec2 uv, highp float t)
{
    highp float param = freq;
    highp float param_1 = 4.0;
    highp float param_2 = 0.300000011920928955078125;
    highp float param_3 = t;
    highp float param_4 = t / 4.0;
    highp float param_5 = 1.0;
    highp float param_6 = t / 4.0;
    highp float param_7 = 1.0;
    uv.x += ((((sin((uv.y * 10.0) + t) / 250.0) * onOff(param, param_1, param_2, param_3)) * (1.0 + cos(t * 80.0))) * (1.0 / (1.0 + ((20.0 * (uv.y - fmod(param_4, param_5))) * (uv.y - fmod(param_6, param_7))))));
    return uv;
}

highp float gcos(highp vec2 uv, highp float s, highp float p)
{
    return (cos((((uv.y * 3.1415927410125732421875) * 2.0) * s) + p) + 1.0) * 0.5;
}

highp vec2 stretch(inout highp vec2 uv, highp float t, highp float mw, highp float wcs, highp float lfs, highp float lfp)
{
    highp float SLN = global.screenLinesNum;
    highp float tt = t * wcs;
    highp float param = tt;
    highp float param_1 = 0.5;
    highp float t2 = tt - fmod(param, param_1);
    highp vec2 param_2 = uv;
    highp float param_3 = 2.0 * (1.0 - fract(t2));
    highp float param_4 = 3.1415927410125732421875 - t2;
    highp vec2 param_5 = uv;
    highp float param_6 = fract(t2);
    highp float param_7 = t2;
    highp float w = gcos(param_2, param_3, param_4) * clamp(gcos(param_5, param_6, param_7), 0.5, 1.0);
    w = floor(w * mw) / mw;
    w *= mw;
    highp float ln = (1.0 - fract((t * lfs) + lfp)) * global.screenLinesNum;
    ln -= fract(ln);
    highp float oy = 1.0 / SLN;
    highp float param_8 = ln;
    highp float param_9 = w;
    highp float sh2 = 1.0 - (fmod(param_8, param_9) / w);
    highp float slb = SLN / w;
    bool _453 = uv.y < (oy * ln);
    bool _464;
    if (_453)
    {
        _464 = uv.y > (oy * (ln - w));
    }
    else
    {
        _464 = _453;
    }
    if (_464)
    {
        uv.y = (floor((uv.y * slb) + sh2) / slb) - ((sh2 - 1.0) / slb);
    }
    return uv;
}

highp float rnd_rd(highp vec2 co)
{
    highp float param = dot(co, vec2(12.98980045318603515625, 78.233001708984375));
    highp float param_1 = 3.1400001049041748046875;
    return fract(sin(fmod(param, param_1)) * 43758.546875);
}

highp vec3 rgb2yiq(highp vec3 c)
{
    return vec3(((0.29890000820159912109375 * c.x) + (0.595899999141693115234375 * c.y)) + (0.21150000393390655517578125 * c.z), ((0.58700001239776611328125 * c.x) - (0.2743999958038330078125 * c.y)) - (0.52289998531341552734375 * c.z), ((0.114000000059604644775390625 * c.x) - (0.3215999901294708251953125 * c.y)) + (0.311399996280670166015625 * c.z));
}

highp vec3 yiqDist(highp vec2 uv, inout highp float m, highp float t)
{
    m *= 9.9999997473787516355514526367188e-05;
    highp vec3 offsetX = vec3(uv.x, uv.x, uv.x);
    highp vec2 param = vec2(t * 0.02999999932944774627685546875, uv.y * 0.4199999868869781494140625);
    highp vec2 param_1 = vec2(t * 0.20000000298023223876953125, uv.y);
    offsetX.x += ((rnd_rd(param) * 0.001000000047497451305389404296875) + (sin(rnd_rd(param_1)) * m));
    highp vec2 param_2 = vec2(t * 0.0040000001899898052215576171875, uv.y * 0.00200000009499490261077880859375);
    offsetX.y += ((rnd_rd(param_2) * 0.0040000001899898052215576171875) + (sin(t * 9.0) * m));
    highp vec3 signal = vec3(0.0);
    highp vec3 param_3 = texture(Original, vec2(offsetX.x, uv.y)).xyz;
    signal.x = rgb2yiq(param_3).x;
    highp vec3 param_4 = texture(Original, vec2(offsetX.y, uv.y)).xyz;
    signal.y = rgb2yiq(param_4).y;
    highp vec3 param_5 = texture(Original, vec2(offsetX.z, uv.y)).xyz;
    signal.z = rgb2yiq(param_5).z;
    return signal;
}

highp vec2 hash22(highp vec2 p)
{
    highp vec3 p3 = fract(p.xyx * vec3(443.897491455078125, 397.29730224609375, 491.187103271484375));
    p3 += vec3(dot(p3.zxy, p3.yzx + vec3(19.1900005340576171875)));
    return fract(vec2((p3.x + p3.y) * p3.z, (p3.x + p3.z) * p3.y));
}

highp vec2 n4rand_bw(highp vec2 p, inout highp float t, inout highp float c)
{
    t = fract(t);
    highp vec2 param = p + vec2(0.070000000298023223876953125 * t);
    highp vec2 nrnd0 = hash22(param);
    c = 1.0 / (10.0 * c);
    return pow(nrnd0, vec2(c));
}

highp float bms(highp float c1, highp float c2)
{
    return 1.0 - ((1.0 - c1) * (1.0 - c2));
}

highp vec3 yiq2rgb(highp vec3 c)
{
    return vec3(((1.0 * c.x) + (1.0 * c.y)) + (1.0 * c.z), ((0.95599997043609619140625 * c.x) - (0.272000014781951904296875 * c.y)) - (1.10599994659423828125 * c.z), ((0.620999991893768310546875 * c.x) - (0.64740002155303955078125 * c.y)) + (1.70459997653961181640625 * c.z));
}

highp float scanLines(highp vec2 p, highp float t)
{
    highp float t_sl = 0.0;
    if (VHS_LinesFloat)
    {
        t_sl = t * global.linesFloatSpeed;
    }
    highp float scans = 0.5 * (cos((((p.y * (global.screenLinesNum * 0.5)) + t_sl) * 2.0) * 3.1415927410125732421875) + 1.0);
    scans = pow(scans, global.scanLineWidth);
    return 1.0 - scans;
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
    highp float t = float(params.FrameCount) * 0.0074999998323619365692138671875;
    highp vec2 p = txcoord;
    highp float SLN = global.screenLinesNum;
    highp float SLN_Noise = global.noiseLinesNum;
    highp float ONE_X = 0.0;
    highp float ONE_Y = 0.0;
    SLN = global.screenLinesNum;
    SLN_Noise = global.noiseLinesNum;
    if (SLN == 0.0)
    {
        SLN = vec2(params.OutputSize.x, params.OutputSize.y).y;
    }
    if ((SLN_Noise == 0.0) || (SLN_Noise > SLN))
    {
        SLN_Noise = SLN;
    }
    ONE_X = 1.0 / vec2(params.OutputSize.x, params.OutputSize.y).x;
    ONE_Y = 1.0 / vec2(params.OutputSize.x, params.OutputSize.y).y;
    if (VHS_Twitch_V)
    {
        highp float param = 0.5 * global.twitchVFreq;
        highp vec2 param_1 = p;
        highp float param_2 = t;
        highp vec2 _860 = twitchVertical(param, param_1, param_2);
        p = _860;
    }
    if (VHS_Twitch_H)
    {
        highp float param_3 = 0.100000001490116119384765625 * global.twitchHFreq;
        highp vec2 param_4 = p;
        highp float param_5 = t;
        highp vec2 _873 = twitchHorizonal(param_3, param_4, param_5);
        p = _873;
    }
    if (VHS_LinesFloat)
    {
        highp float sh = fract((-t) * global.linesFloatSpeed);
        p.y = ((-floor(((-p.y) * SLN) + sh)) / SLN) + (sh / SLN);
    }
    else
    {
        p.y = (-floor((-p.y) * SLN)) / SLN;
    }
    if (VHS_Stretch)
    {
        highp vec2 param_6 = p;
        highp float param_7 = t;
        highp float param_8 = 15.0;
        highp float param_9 = 1.0;
        highp float param_10 = 0.5;
        highp float param_11 = 0.0;
        highp vec2 _923 = stretch(param_6, param_7, param_8, param_9, param_10, param_11);
        p = _923;
        highp vec2 param_12 = p;
        highp float param_13 = t;
        highp float param_14 = 8.0;
        highp float param_15 = 1.2000000476837158203125;
        highp float param_16 = 0.449999988079071044921875;
        highp float param_17 = 0.5;
        highp vec2 _935 = stretch(param_12, param_13, param_14, param_15, param_16, param_17);
        p = _935;
        highp vec2 param_18 = p;
        highp float param_19 = t;
        highp float param_20 = 11.0;
        highp float param_21 = 0.5;
        highp float param_22 = -0.3499999940395355224609375;
        highp float param_23 = 0.25;
        highp vec2 _947 = stretch(param_18, param_19, param_20, param_21, param_22, param_23);
        p = _947;
    }
    if (VHS_Jitter_H)
    {
        highp float param_24 = p.y * SLN;
        highp float param_25 = 2.0;
        if (fmod(param_24, param_25) < 1.0)
        {
            p.x += ((ONE_X * sin(t * 130.0)) * global.jitterHAmount);
        }
    }
    highp vec3 col = vec3(0.0);
    highp vec3 signal = vec3(0.0);
    highp vec2 pn = p;
    if (SLN != SLN_Noise)
    {
        if (VHS_LineNoise)
        {
            highp float sh_1 = fract(t);
            pn.y = (floor((pn.y * SLN_Noise) + sh_1) / SLN_Noise) - (sh_1 / SLN_Noise);
        }
        else
        {
            pn.y = floor(pn.y * SLN_Noise) / SLN_Noise;
        }
    }
    highp float ScreenLinesNumX = (SLN_Noise * vec2(params.OutputSize.x, params.OutputSize.y).x) / vec2(params.OutputSize.x, params.OutputSize.y).y;
    highp float SLN_X = (global.noiseQuantizeX * (vec2(params.OutputSize.x, params.OutputSize.y).x - ScreenLinesNumX)) + ScreenLinesNumX;
    pn.x = floor(pn.x * SLN_X) / SLN_X;
    highp vec2 pn_ = pn * vec2(params.OutputSize.x, params.OutputSize.y);
    highp float ONEXN = 1.0 / SLN_X;
    highp float distShift = 0.0;
    if (VHS_TapeNoise)
    {
        distShift = 0.0;
        for (int ii = 0; ii < 20; ii++)
        {
            highp float tnl = textureLod(tape, vec2(0.0, pn.y - (ONEXN * float(ii))), 0.0).y;
            tnl -= (0.1500000059604644775390625 * float(params.FrameDirection));
            if (tnl > 0.2700000107288360595703125)
            {
                highp float sh_2 = sin(3.1415927410125732421875 * (float(ii) / 20.0));
                p.x -= ((float(int(sh_2)) * 4.0) * ONEXN);
                distShift += sh_2;
            }
        }
    }
    if (VHS_Jitter_V)
    {
        highp vec2 param_26 = p;
        highp float param_27 = global.jitterVAmount;
        highp float param_28 = t * global.jitterVSpeed;
        highp vec3 _1140 = yiqDist(param_26, param_27, param_28);
        signal = _1140;
    }
    else
    {
        col = texture(Original, p).xyz;
        highp vec3 param_29 = col;
        signal = rgb2yiq(param_29);
    }
    if (VHS_LineNoise || VHS_FilmGrain)
    {
        signal.x += texture(tape, pn).z;
    }
    if (VHS_YIQNoise)
    {
        if (signalNoiseType == 0)
        {
            highp vec2 param_30 = pn_;
            highp float param_31 = t;
            highp float param_32 = 1.0 - global.signalNoisePower;
            highp vec2 _1179 = n4rand_bw(param_30, param_31, param_32);
            highp vec2 _noise = _1179;
            signal.y += ((((_noise.x * 2.0) - 1.0) * global.signalNoiseAmount) * signal.x);
            signal.z += ((((_noise.y * 2.0) - 1.0) * global.signalNoiseAmount) * signal.x);
        }
        else
        {
            if (signalNoiseType == 1)
            {
                highp vec2 param_33 = pn_;
                highp float param_34 = t;
                highp float param_35 = 1.0 - global.signalNoisePower;
                highp vec2 _1223 = n4rand_bw(param_33, param_34, param_35);
                highp vec2 _noise_1 = _1223;
                signal.y += (((_noise_1.x * 2.0) - 1.0) * global.signalNoiseAmount);
                signal.z += (((_noise_1.y * 2.0) - 1.0) * global.signalNoiseAmount);
            }
            else
            {
                highp vec2 param_36 = pn_;
                highp float param_37 = t;
                highp float param_38 = 1.0 - global.signalNoisePower;
                highp vec2 _1256 = n4rand_bw(param_36, param_37, param_38);
                highp vec2 _noise_2 = _1256 * global.signalNoiseAmount;
                signal.y *= _noise_2.x;
                signal.z *= _noise_2.y;
                signal.x += (((_noise_2.x * 2.0) - 1.0) * 0.0500000007450580596923828125);
            }
        }
    }
    if (VHS_TapeNoise)
    {
        highp float tn = texture(tape, pn).x;
        highp float param_39 = signal.x;
        highp float param_40 = tn * global.tapeNoiseAmount;
        signal.x = bms(param_39, param_40);
        for (int j = 0; j < 10; j++)
        {
            highp float jj = float(j);
            highp vec2 d = vec2(pn.x - (ONEXN * jj), pn.y);
            tn = textureLod(tape, d, 0.0).x;
            highp float fadediff = 0.0;
            fadediff = texture(tape, d).w;
            if (tn > 0.800000011920928955078125)
            {
                highp float nsx = 0.0;
                highp float newlength = 10.0 * (1.0 - fadediff);
                if (jj <= newlength)
                {
                    nsx = 1.0 - (jj / newlength);
                }
                highp float param_41 = signal.x;
                highp float param_42 = nsx * global.tapeNoiseAmount;
                signal.x = bms(param_41, param_42);
            }
        }
        if (distShift > 0.4000000059604644775390625)
        {
            highp float tnl_1 = texture(tape, pn).y;
            signal.y *= (1.0 / distShift);
            signal.z *= (1.0 / distShift);
        }
    }
    highp vec3 param_43 = signal;
    col = yiq2rgb(param_43);
    if (VHS_ScanLines)
    {
        highp vec2 param_44 = txcoord;
        highp float param_45 = t;
        col *= scanLines(param_44, param_45);
    }
    if (VHS_FishEye)
    {
        p = txcoord;
        highp vec2 hco = vec2(ONE_X * global.cutoffX, ONE_Y * global.cutoffY) * 0.25;
        highp vec2 sco = vec2(ONE_X * global.cutoffFadeX, ONE_Y * global.cutoffFadeY) * 0.25;
        bool _1432 = p.x <= (0.0 + hco.x);
        bool _1442;
        if (!_1432)
        {
            _1442 = p.x >= (1.0 - hco.x);
        }
        else
        {
            _1442 = _1432;
        }
        bool _1452;
        if (!_1442)
        {
            _1452 = p.y <= (0.0 + hco.y);
        }
        else
        {
            _1452 = _1442;
        }
        bool _1462;
        if (!_1452)
        {
            _1462 = p.y >= (1.0 - hco.y);
        }
        else
        {
            _1462 = _1452;
        }
        if (_1462)
        {
            col = vec3(0.0);
        }
        else
        {
            bool _1471 = p.x > (0.0 + hco.x);
            bool _1483;
            if (_1471)
            {
                _1483 = p.x < (0.0 + (sco.x + hco.x));
            }
            else
            {
                _1483 = _1471;
            }
            bool _1505;
            if (!_1483)
            {
                bool _1495 = p.x > (1.0 - (sco.x + hco.x));
                bool _1504;
                if (_1495)
                {
                    _1504 = p.x < (1.0 - hco.x);
                }
                else
                {
                    _1504 = _1495;
                }
                _1505 = _1504;
            }
            else
            {
                _1505 = _1483;
            }
            highp float far;
            if (_1505)
            {
                if (p.x < 0.5)
                {
                    far = ((0.0 - hco.x) + p.x) / sco.x;
                }
                else
                {
                    far = ((1.0 - hco.x) - p.x) / sco.x;
                }
                col *= vec3(far);
            }
            bool _1542 = p.y > (0.0 + hco.y);
            bool _1554;
            if (_1542)
            {
                _1554 = p.y < (0.0 + (sco.y + hco.y));
            }
            else
            {
                _1554 = _1542;
            }
            bool _1576;
            if (!_1554)
            {
                bool _1566 = p.y > (1.0 - (sco.y + hco.y));
                bool _1575;
                if (_1566)
                {
                    _1575 = p.y < (1.0 - hco.y);
                }
                else
                {
                    _1575 = _1566;
                }
                _1576 = _1575;
            }
            else
            {
                _1576 = _1554;
            }
            if (_1576)
            {
                if (p.y < 0.5)
                {
                    far = ((0.0 - hco.y) + p.y) / sco.y;
                }
                else
                {
                    far = ((1.0 - hco.y) - p.y) / sco.y;
                }
                col *= vec3(far);
            }
        }
    }
    FragColor = vec4(col, 1.0);
}

