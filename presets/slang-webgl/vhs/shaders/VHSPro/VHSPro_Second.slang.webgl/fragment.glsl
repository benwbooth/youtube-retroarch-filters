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

uniform highp sampler2D Source;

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

highp vec3 rgb2yiq(highp vec3 c)
{
    return vec3(((0.29890000820159912109375 * c.x) + (0.595899999141693115234375 * c.y)) + (0.21150000393390655517578125 * c.z), ((0.58700001239776611328125 * c.x) - (0.2743999958038330078125 * c.y)) - (0.52289998531341552734375 * c.z), ((0.114000000059604644775390625 * c.x) - (0.3215999901294708251953125 * c.y)) + (0.311399996280670166015625 * c.z));
}

highp vec3 t2d(highp vec2 p)
{
    highp vec3 param = texture(Source, p).xyz;
    return rgb2yiq(param);
}

highp vec3 yiq2rgb(highp vec3 c)
{
    return vec3(((1.0 * c.x) + (1.0 * c.y)) + (1.0 * c.z), ((0.95599997043609619140625 * c.x) - (0.272000014781951904296875 * c.y)) - (1.10599994659423828125 * c.z), ((0.620999991893768310546875 * c.x) - (0.64740002155303955078125 * c.y)) + (1.70459997653961181640625 * c.z));
}

highp float vignette(highp vec2 uv, highp float t)
{
    highp float vigAmt = 2.5 + (0.100000001490116119384765625 * sin(t + (5.0 * cos(t * 5.0))));
    highp float c = (1.0 - ((vigAmt * (uv.y - 0.5)) * (uv.y - 0.5))) * (1.0 - ((vigAmt * (uv.x - 0.5)) * (uv.x - 0.5)));
    c = pow(abs(c), global.vignetteAmount);
    return c;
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
    highp float t = float(params.FrameCount) * 0.25;
    highp vec2 p = txcoord;
    highp float SLN = global.screenLinesNum;
    if (SLN == 0.0)
    {
        SLN = vec2(params.OutputSize.x, params.OutputSize.y).y;
    }
    highp float ONE_X = 1.0 / vec2(params.OutputSize.x, params.OutputSize.y).x;
    ONE_X *= global.bleedAmount;
    if (VHS_FishEye)
    {
        highp vec2 param = p;
        highp float param_1 = 1.2000000476837158203125;
        highp float param_2 = global.fisheyeBend;
        highp vec2 _543 = fishEye(param, param_1, param_2);
        p = _543;
    }
    int bleedLength = 21;
    if (((VHS_BleedMode == 0) || (VHS_BleedMode == 1)) || (VHS_BleedMode == 3))
    {
        bleedLength = 25;
    }
    if ((VHS_BleedMode == 2) || (VHS_BleedMode == 4))
    {
        bleedLength = 32;
    }
    highp float luma_filter[33] = float[](0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0);
    highp float chroma_filter[33] = float[](0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0);
    if ((VHS_BleedMode == 0) || (VHS_BleedMode == 3))
    {
        luma_filter[0] = -1.2020000212942250072956085205078e-05;
        luma_filter[1] = -2.2145999537315219640731811523438e-05;
        luma_filter[2] = -1.315499957854626700282096862793e-05;
        luma_filter[3] = -1.2020000212942250072956085205078e-05;
        luma_filter[4] = -4.9979000323219224810600280761719e-05;
        luma_filter[5] = -0.00011393999739084392786026000976562;
        luma_filter[6] = -0.0001221499987877905368804931640625;
        luma_filter[7] = -5.6120002227544318884611129760742e-06;
        luma_filter[8] = 0.00017051599570550024509429931640625;
        luma_filter[9] = 0.00023719899763818830251693725585938;
        luma_filter[10] = 0.0001696399995125830173492431640625;
        luma_filter[11] = 0.00028568800189532339572906494140625;
        luma_filter[12] = 0.00098457396961748600006103515625;
        luma_filter[13] = 0.00201868289150297641754150390625;
        luma_filter[14] = 0.0020022750832140445709228515625;
        luma_filter[15] = -0.000909882015548646450042724609375;
        luma_filter[16] = -0.007049080915749073028564453125;
        luma_filter[17] = -0.01322286017239093780517578125;
        luma_filter[18] = -0.012606930918991565704345703125;
        luma_filter[19] = 0.00246085994876921176910400390625;
        luma_filter[20] = 0.0358682237565517425537109375;
        luma_filter[21] = 0.084016449749469757080078125;
        luma_filter[22] = 0.13556349277496337890625;
        luma_filter[23] = 0.17526127398014068603515625;
        luma_filter[24] = 0.190176546573638916015625;
        chroma_filter[0] = -0.00011884699779329821467399597167969;
        chroma_filter[1] = -0.00027130599482916295528411865234375;
        chroma_filter[2] = -0.00050264201126992702484130859375;
        chroma_filter[3] = -0.0009308329899795353412628173828125;
        chroma_filter[4] = -0.001451013027690351009368896484375;
        chroma_filter[5] = -0.00206474401056766510009765625;
        chroma_filter[6] = -0.00270043197087943553924560546875;
        chroma_filter[7] = -0.0032412759028375148773193359375;
        chroma_filter[8] = -0.0035249479115009307861328125;
        chroma_filter[9] = -0.0033502839505672454833984375;
        chroma_filter[10] = -0.00249172910116612911224365234375;
        chroma_filter[11] = -0.0007211489719338715076446533203125;
        chroma_filter[12] = 0.002164659090340137481689453125;
        chroma_filter[13] = 0.00631363503634929656982421875;
        chroma_filter[14] = 0.011789103038609027862548828125;
        chroma_filter[15] = 0.01854565925896167755126953125;
        chroma_filter[16] = 0.02641439624130725860595703125;
        chroma_filter[17] = 0.0351007096469402313232421875;
        chroma_filter[18] = 0.044196568429470062255859375;
        chroma_filter[19] = 0.05320720374584197998046875;
        chroma_filter[20] = 0.061590276658535003662109375;
        chroma_filter[21] = 0.068803600966930389404296875;
        chroma_filter[22] = 0.074356190860271453857421875;
        chroma_filter[23] = 0.077856563031673431396484375;
        chroma_filter[24] = 0.079052396118640899658203125;
    }
    else
    {
        if (VHS_BleedMode == 1)
        {
            luma_filter[0] = -7.1069996920414268970489501953125e-05;
            luma_filter[1] = -3.2815998565638437867164611816406e-05;
            luma_filter[2] = 0.00012878399866167455911636352539062;
            luma_filter[3] = 0.00013471099373418837785720825195312;
            luma_filter[4] = -0.00022670500038657337427139282226562;
            luma_filter[5] = -0.00077798799611628055572509765625;
            luma_filter[6] = -0.00099780899472534656524658203125;
            luma_filter[7] = -0.000522802001796662807464599609375;
            luma_filter[8] = 0.00034469101228751242160797119140625;
            luma_filter[9] = 0.0007689300109632313251495361328125;
            luma_filter[10] = 0.00027559100999496877193450927734375;
            luma_filter[11] = -0.00037343401345424354076385498046875;
            luma_filter[12] = 0.0005227960064075887203216552734375;
            luma_filter[13] = 0.00381381693296134471893310546875;
            luma_filter[14] = 0.007502824999392032623291015625;
            luma_filter[15] = 0.006786000914871692657470703125;
            luma_filter[16] = -0.002636726014316082000732421875;
            luma_filter[17] = -0.01946118287742137908935546875;
            luma_filter[18] = -0.03379248082637786865234375;
            luma_filter[19] = -0.029921971261501312255859375;
            luma_filter[20] = 0.0050325519405305385589599609375;
            luma_filter[21] = 0.07122646272182464599609375;
            luma_filter[22] = 0.15175591409206390380859375;
            luma_filter[23] = 0.21816647052764892578125;
            luma_filter[24] = 0.2439024448394775390625;
            chroma_filter[0] = 0.001845562015660107135772705078125;
            chroma_filter[1] = 0.00238160602748394012451171875;
            chroma_filter[2] = 0.00304017704911530017852783203125;
            chroma_filter[3] = 0.003838975913822650909423828125;
            chroma_filter[4] = 0.00479534082114696502685546875;
            chroma_filter[5] = 0.0059253121726214885711669921875;
            chroma_filter[6] = 0.0072425338439643383026123046875;
            chroma_filter[7] = 0.008757042698562145233154296875;
            chroma_filter[8] = 0.01047398708760738372802734375;
            chroma_filter[9] = 0.012392365373671054840087890625;
            chroma_filter[10] = 0.01450387202203273773193359375;
            chroma_filter[11] = 0.01679195649921894073486328125;
            chroma_filter[12] = 0.01923119463026523590087890625;
            chroma_filter[13] = 0.021787069737911224365234375;
            chroma_filter[14] = 0.02441625110805034637451171875;
            chroma_filter[15] = 0.02706741355359554290771484375;
            chroma_filter[16] = 0.029682613909244537353515625;
            chroma_filter[17] = 0.0321992002427577972412109375;
            chroma_filter[18] = 0.0345521979033946990966796875;
            chroma_filter[19] = 0.0366770066320896148681640625;
            chroma_filter[20] = 0.0385123156011104583740234375;
            chroma_filter[21] = 0.0400030426681041717529296875;
            chroma_filter[22] = 0.0411030463874340057373046875;
            chroma_filter[23] = 0.0417775176465511322021484375;
            chroma_filter[24] = 0.0420047901570796966552734375;
        }
        else
        {
            if (VHS_BleedMode == 2)
            {
                luma_filter[0] = -0.0002058440004475414752960205078125;
                luma_filter[1] = -0.0001494530006311833858489990234375;
                luma_filter[2] = -5.16930012963712215423583984375e-05;
                luma_filter[3] = 0.0;
                luma_filter[4] = -6.6171000071335583925247192382812e-05;
                luma_filter[5] = -0.00024505800683982670307159423828125;
                luma_filter[6] = -0.00043292800546623766422271728515625;
                luma_filter[7] = -0.000472643994726240634918212890625;
                luma_filter[8] = -0.00025223600096069276332855224609375;
                luma_filter[9] = 0.00019892900309059768915176391601562;
                luma_filter[10] = 0.0006870580255053937435150146484375;
                luma_filter[11] = 0.0009441120200790464878082275390625;
                luma_filter[12] = 0.000803467002697288990020751953125;
                luma_filter[13] = 0.00036319901118986308574676513671875;
                luma_filter[14] = 1.3421999938145745545625686645508e-05;
                luma_filter[15] = 0.0002534019877202808856964111328125;
                luma_filter[16] = 0.00133946095593273639678955078125;
                luma_filter[17] = 0.00293297204189002513885498046875;
                luma_filter[18] = 0.0039834850467741489410400390625;
                luma_filter[19] = 0.00302668311633169651031494140625;
                luma_filter[20] = -0.001102056005038321018218994140625;
                luma_filter[21] = -0.0083730258047580718994140625;
                luma_filter[22] = -0.016897700726985931396484375;
                luma_filter[23] = -0.0229144804179668426513671875;
                luma_filter[24] = -0.02164234779775142669677734375;
                luma_filter[25] = -0.008863273076713085174560546875;
                luma_filter[26] = 0.01727195642888545989990234375;
                luma_filter[27] = 0.0549219213426113128662109375;
                luma_filter[28] = 0.09834258258342742919921875;
                luma_filter[29] = 0.139044284820556640625;
                luma_filter[30] = 0.168055832386016845703125;
                luma_filter[31] = 0.1785714328289031982421875;
                chroma_filter[0] = 0.001384761999361217021942138671875;
                chroma_filter[1] = 0.00167831196449697017669677734375;
                chroma_filter[2] = 0.00202171504497528076171875;
                chroma_filter[3] = 0.00242056208662688732147216796875;
                chroma_filter[4] = 0.00288045988418161869049072265625;
                chroma_filter[5] = 0.0034068790264427661895751953125;
                chroma_filter[6] = 0.0040049850940704345703125;
                chroma_filter[7] = 0.0046794451773166656494140625;
                chroma_filter[8] = 0.005434217862784862518310546875;
                chroma_filter[9] = 0.006272331811487674713134765625;
                chroma_filter[10] = 0.0071956538595259189605712890625;
                chroma_filter[11] = 0.0082046650350093841552734375;
                chroma_filter[12] = 0.009298237971961498260498046875;
                chroma_filter[13] = 0.010473449714481830596923828125;
                chroma_filter[14] = 0.01172541268169879913330078125;
                chroma_filter[15] = 0.0130471549928188323974609375;
                chroma_filter[16] = 0.014429547823965549468994140625;
                chroma_filter[17] = 0.0158613063395023345947265625;
                chroma_filter[18] = 0.017329037189483642578125;
                chroma_filter[19] = 0.01881738193333148956298828125;
                chroma_filter[20] = 0.02030921913683414459228515625;
                chroma_filter[21] = 0.021785952150821685791015625;
                chroma_filter[22] = 0.02322785742580890655517578125;
                chroma_filter[23] = 0.02461449988186359405517578125;
                chroma_filter[24] = 0.02592520229518413543701171875;
                chroma_filter[25] = 0.02713954634964466094970703125;
                chroma_filter[26] = 0.02823789231479167938232421875;
                chroma_filter[27] = 0.02920190989971160888671875;
                chroma_filter[28] = 0.0300150811672210693359375;
                chroma_filter[29] = 0.030663169920444488525390625;
                chroma_filter[30] = 0.03113464079797267913818359375;
                chroma_filter[31] = 0.0314209945499897003173828125;
                chroma_filter[32] = 0.0315170325338840484619140625;
            }
            else
            {
                if (VHS_BleedMode == 4)
                {
                    luma_filter[0] = -0.0001748439972288906574249267578125;
                    luma_filter[1] = -0.0002058440004475414752960205078125;
                    luma_filter[2] = -0.0001494530006311833858489990234375;
                    luma_filter[3] = -5.16930012963712215423583984375e-05;
                    luma_filter[4] = 0.0;
                    luma_filter[5] = -6.6171000071335583925247192382812e-05;
                    luma_filter[6] = -0.00024505800683982670307159423828125;
                    luma_filter[7] = -0.00043292800546623766422271728515625;
                    luma_filter[8] = -0.000472643994726240634918212890625;
                    luma_filter[9] = -0.00025223600096069276332855224609375;
                    luma_filter[10] = 0.00019892900309059768915176391601562;
                    luma_filter[11] = 0.0006870580255053937435150146484375;
                    luma_filter[12] = 0.0009441120200790464878082275390625;
                    luma_filter[13] = 0.000803467002697288990020751953125;
                    luma_filter[14] = 0.00036319901118986308574676513671875;
                    luma_filter[15] = 1.3421999938145745545625686645508e-05;
                    luma_filter[16] = 0.0002534019877202808856964111328125;
                    luma_filter[17] = 0.00133946095593273639678955078125;
                    luma_filter[18] = 0.00293297204189002513885498046875;
                    luma_filter[19] = 0.0039834850467741489410400390625;
                    luma_filter[20] = 0.00302668311633169651031494140625;
                    luma_filter[21] = -0.001102056005038321018218994140625;
                    luma_filter[22] = -0.0083730258047580718994140625;
                    luma_filter[23] = -0.016897700726985931396484375;
                    luma_filter[24] = -0.0229144804179668426513671875;
                    luma_filter[25] = -0.02164234779775142669677734375;
                    luma_filter[26] = -0.008863273076713085174560546875;
                    luma_filter[27] = 0.01727195642888545989990234375;
                    luma_filter[28] = 0.0549219213426113128662109375;
                    luma_filter[29] = 0.09834258258342742919921875;
                    luma_filter[30] = 0.139044284820556640625;
                    luma_filter[31] = 0.168055832386016845703125;
                    luma_filter[32] = 0.1785714328289031982421875;
                    chroma_filter[0] = 0.001384761999361217021942138671875;
                    chroma_filter[1] = 0.00167831196449697017669677734375;
                    chroma_filter[2] = 0.00202171504497528076171875;
                    chroma_filter[3] = 0.00242056208662688732147216796875;
                    chroma_filter[4] = 0.00288045988418161869049072265625;
                    chroma_filter[5] = 0.0034068790264427661895751953125;
                    chroma_filter[6] = 0.0040049850940704345703125;
                    chroma_filter[7] = 0.0046794451773166656494140625;
                    chroma_filter[8] = 0.005434217862784862518310546875;
                    chroma_filter[9] = 0.006272331811487674713134765625;
                    chroma_filter[10] = 0.0071956538595259189605712890625;
                    chroma_filter[11] = 0.0082046650350093841552734375;
                    chroma_filter[12] = 0.009298237971961498260498046875;
                    chroma_filter[13] = 0.010473449714481830596923828125;
                    chroma_filter[14] = 0.01172541268169879913330078125;
                    chroma_filter[15] = 0.0130471549928188323974609375;
                    chroma_filter[16] = 0.014429547823965549468994140625;
                    chroma_filter[17] = 0.0158613063395023345947265625;
                    chroma_filter[18] = 0.017329037189483642578125;
                    chroma_filter[19] = 0.01881738193333148956298828125;
                    chroma_filter[20] = 0.02030921913683414459228515625;
                    chroma_filter[21] = 0.021785952150821685791015625;
                    chroma_filter[22] = 0.02322785742580890655517578125;
                    chroma_filter[23] = 0.02461449988186359405517578125;
                    chroma_filter[24] = 0.02592520229518413543701171875;
                    chroma_filter[25] = 0.02713954634964466094970703125;
                    chroma_filter[26] = 0.02823789231479167938232421875;
                    chroma_filter[27] = 0.02920190989971160888671875;
                    chroma_filter[28] = 0.0300150811672210693359375;
                    chroma_filter[29] = 0.030663169920444488525390625;
                    chroma_filter[30] = 0.03113464079797267913818359375;
                    chroma_filter[31] = 0.0314209945499897003173828125;
                    chroma_filter[32] = 0.0315170325338840484619140625;
                }
            }
        }
    }
    highp vec3 signal = vec3(0.0);
    if (VHS_Bleed)
    {
        highp vec3 norm = vec3(0.0);
        highp vec3 adj = vec3(0.0);
        int taps = bleedLength - 4;
        for (int ii = 0; float(ii) < mod(float(taps), 1023.0); ii++)
        {
            highp float offset = float(ii);
            highp vec2 param_3 = (p - vec2(0.5 * vec2(params.OutputSize.z, params.OutputSize.w).x, 0.0)) + vec2((offset - float(taps)) * ONE_X, 0.0);
            highp vec3 sums = t2d(param_3);
            highp vec2 param_4 = (p - vec2(0.5 * vec2(params.OutputSize.z, params.OutputSize.w).x, 0.0)) + vec2((float(taps) - offset) * ONE_X, 0.0);
            adj = vec3(luma_filter[ii + 3], chroma_filter[ii], chroma_filter[ii]);
            signal += (sums * adj);
            norm += adj;
        }
        adj = vec3(luma_filter[taps], chroma_filter[taps], chroma_filter[taps]);
        highp vec2 param_5 = p - vec2(0.5 * vec2(params.OutputSize.z, params.OutputSize.w).x, 0.0);
        signal += (t2d(param_5) * adj);
        norm += adj;
        signal /= norm;
    }
    else
    {
        highp vec2 param_6 = p;
        signal = t2d(param_6);
    }
    if (VHS_SignalTweak)
    {
        signal.x += global.signalAdjustY;
        signal.y += global.signalAdjustI;
        signal.z += global.signalAdjustQ;
        signal.x *= global.signalShiftY;
        signal.y *= global.signalShiftI;
        signal.z *= global.signalShiftQ;
    }
    highp vec3 param_7 = signal;
    highp vec3 rgb = yiq2rgb(param_7);
    if (VHS_SignalTweak)
    {
        if (global.gammaCorection != 1.0)
        {
            rgb = pow(abs(rgb), vec3(global.gammaCorection));
        }
    }
    if (VHS_Vignette)
    {
        highp vec2 param_8 = p;
        highp float param_9 = t * global.vignetteSpeed;
        rgb *= vignette(param_8, param_9);
    }
    FragColor = vec4(rgb, 1.0);
}

