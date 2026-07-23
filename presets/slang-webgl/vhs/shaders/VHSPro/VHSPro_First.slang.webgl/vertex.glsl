#version 300 es

struct UBO
{
    mat4 MVP;
    float screenLinesNum;
    float VHS_Bleed_toggle;
    float VHS_BleedMode_select;
    float bleedAmount;
    float VHS_FishEye_toggle;
    float VHS_FishEye_Hyperspace_toggle;
    float fisheyeBend;
    float cutoffX;
    float cutoffY;
    float cutoffFadeX;
    float cutoffFadeY;
    float VHS_Vignette_toggle;
    float vignetteAmount;
    float vignetteSpeed;
    float noiseLinesLum;
    float noiseQuantizeX;
    float VHS_FilmGrain_toggle;
    float filmGrainAmount;
    float VHS_YIQNoise_toggle;
    float signalNoiseType_select;
    float signalNoiseAmount;
    float signalNoisePower;
    float VHS_LineNoise_toggle;
    float lineNoiseAmount;
    float lineNoiseSpeed;
    float VHS_TapeNoise_toggle;
    float tapeNoiseTH;
    float tapeNoiseAmount;
    float tapeNoiseSpeed;
    float VHS_ScanLines_toggle;
    float scanLineWidth;
    float VHS_LinesFloat_toggle;
    float linesFloatSpeed;
    float VHS_Stretch_toggle;
    float VHS_Jitter_H_toggle;
    float jitterHAmount;
    float VHSJitter_V_toggle;
    float jitterVAmount;
    float jitterVSpeed;
    float VHS_Twitch_H_toggle;
    float twitchHFreq;
    float VHS_Twitch_V_toggle;
    float twitchVFreq;
    float VHS_SignalTweak_toggle;
    float signalAdjustY;
    float signalAdjustI;
    float signalAdjustQ;
    float signalShiftY;
    float signalShiftI;
    float signalShiftQ;
    float gammaCorection;
    float VHS_Feedback_toggle;
    float feedbackAmount;
    float feedbackFade;
    float feedbackThresh;
    float feedbackColor_R;
    float feedbackColor_G;
    float feedbackColor_B;
    float feedbackDebug_toggle;
    float noiseLinesNum;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    int FrameDirection;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 txcoord;
layout(location = 1) in vec2 TexCoord;
bool VHS_Bleed;
int VHS_BleedMode;
bool VHS_FishEye;
bool VHS_FishEye_Hyperspace;
bool VHS_Vignette;
bool VHS_FilmGrain;
float filmGrainAmount;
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
vec3 feedbackColor;
bool feedbackDebug;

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
    gl_Position = global.MVP * Position;
    txcoord = TexCoord;
}

