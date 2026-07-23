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

uniform highp sampler2D second;
uniform highp sampler2D third;

in highp vec2 texcoord;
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

highp vec2 fishEye(inout highp vec2 uv, highp float size, highp float bend)
{
    if (!VHS_FishEye_Hyperspace)
    {
        uv -= vec2(0.5);
        uv *= (size * ((1.0 / size) + ((((bend * uv.x) * uv.x) * uv.y) * uv.y)));
        uv += vec2(0.5);
    }
    if (VHS_FishEye_Hyperspace)
    {
        highp float prop = vec2(params.OutputSize.x, params.OutputSize.y).x / vec2(params.OutputSize.x, params.OutputSize.y).y;
        highp vec2 m = vec2(0.5, 0.5 / prop);
        highp vec2 d = ((uv * vec2(params.OutputSize.x, params.OutputSize.y)) / vec2(vec2(params.OutputSize.x, params.OutputSize.y).x)) - m;
        highp float r = sqrt(dot(d, d));
        highp float power = (6.283184051513671875 / (2.0 * sqrt(dot(m, m)))) * ((bend / 50.0) - 0.5);
        highp float bind;
        if (power > 0.0)
        {
            bind = sqrt(dot(m, m));
        }
        else
        {
            if (prop < 1.0)
            {
                bind = m.x;
            }
            else
            {
                bind = m.x;
            }
        }
        if (power > 0.0)
        {
            uv = m + (((normalize(d) * tan(r * power)) * bind) / vec2(tan(bind * power)));
        }
        else
        {
            if (power < 0.0)
            {
                uv = m + (((normalize(d) * atan((r * (-power)) * 10.0)) * bind) / vec2(atan(((-power) * bind) * 10.0)));
            }
            else
            {
                uv = (uv * vec2(params.OutputSize.x, params.OutputSize.y)) / vec2(vec2(params.OutputSize.x, params.OutputSize.y).x);
            }
        }
        uv.y *= prop;
    }
    return uv;
}

highp vec3 bm_screen(highp vec3 a, highp vec3 b)
{
    return vec3(1.0) - ((vec3(1.0) - a) * (vec3(1.0) - b));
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
    highp vec2 p = texcoord;
    if (VHS_FishEye)
    {
        highp vec2 param = p;
        highp float param_1 = 1.2000000476837158203125;
        highp float param_2 = global.fisheyeBend;
        highp vec2 _366 = fishEye(param, param_1, param_2);
        p = _366;
    }
    highp vec3 col = texture(second, texcoord).xyz;
    highp vec3 fbb = texture(third, p).xyz;
    if (VHS_Feedback)
    {
        highp vec3 param_3 = col;
        highp vec3 param_4 = fbb * 1.0;
        col = bm_screen(param_3, param_4);
        if (feedbackDebug)
        {
            col = fbb;
        }
    }
    FragColor = vec4(col, 1.0);
}

