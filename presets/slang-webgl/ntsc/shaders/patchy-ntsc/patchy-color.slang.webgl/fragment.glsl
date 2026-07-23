#version 300 es
precision highp float;
precision highp int;

const float _115[15] = float[](0.0, 27.0, 49.0, 71.0, 87.0, 103.0, 119.0, 130.0, 146.0, 157.0, 174.0, 190.0, 206.0, 228.0, 255.0);
const float _204[16] = float[](0.22800000011920928955078125, 0.3120000064373016357421875, 0.551999986171722412109375, 0.87999999523162841796875, 0.615999996662139892578125, 0.839999973773956298828125, 1.10000002384185791015625, 1.10000002384185791015625, 0.1920000016689300537109375, 0.2560000121593475341796875, 0.448000013828277587890625, 0.71200001239776611328125, 0.5, 0.67599999904632568359375, 0.89600002765655517578125, 0.89600002765655517578125);
const float _698[192] = float[](0.4783209860324859619140625, 0.4785850048065185546875, 0.478334009647369384765625, 0.3664700090885162353515625, 0.403286993503570556640625, 0.5009520053863525390625, 0.40086901187896728515625, 0.3902769982814788818359375, 0.50945699214935302734375, 0.429737985134124755859375, 0.3838579952716827392578125, 0.4960030019283294677734375, 0.4619840085506439208984375, 0.3835529983043670654296875, 0.4624780118465423583984375, 0.464060008525848388671875, 0.38173401355743408203125, 0.3999960124492645263671875, 0.456407010555267333984375, 0.392188012599945068359375, 0.3355430066585540771484375, 0.4294680058956146240234375, 0.4035449922084808349609375, 0.2990860044956207275390625, 0.40455400943756103515625, 0.41631901264190673828125, 0.288623988628387451171875, 0.360529005527496337890625, 0.4232740104198455810546875, 0.3017059862613677978515625, 0.33566200733184814453125, 0.426387012004852294921875, 0.3528439998626708984375, 0.330749988555908203125, 0.4235300123691558837890625, 0.4014360010623931884765625, 0.3410139977931976318359375, 0.4189060032367706298828125, 0.4541999995708465576171875, 0.36441600322723388671875, 0.36480998992919921875, 0.3644450008869171142578125, 0.3686110079288482666015625, 0.3691760003566741943359375, 0.3684670031070709228515625, 0.3686110079288482666015625, 0.3691760003566741943359375, 0.3684670031070709228515625, 0.558870971202850341796875, 0.5593550205230712890625, 0.5588619709014892578125, 0.3979980051517486572265625, 0.4599319994449615478515625, 0.570550024509429931640625, 0.445641994476318359375, 0.439999997615814208984375, 0.59407198429107666015625, 0.4868989884853363037109375, 0.4287280142307281494140625, 0.5850570201873779296875, 0.527970016002655029296875, 0.429614007472991943359375, 0.5509250164031982421875, 0.53732597827911376953125, 0.4253180027008056640625, 0.467786014080047607421875, 0.530366003513336181640625, 0.43665599822998046875, 0.3778260052204132080078125, 0.502618014812469482421875, 0.4517300128936767578125, 0.328882992267608642578125, 0.4707620143890380859375, 0.46812498569488525390625, 0.3084940016269683837890625, 0.41047799587249755859375, 0.479321002960205078125, 0.3185339868068695068359375, 0.37291300296783447265625, 0.4852199852466583251953125, 0.3743869960308074951171875, 0.36192798614501953125, 0.4822449982166290283203125, 0.4377180039882659912109375, 0.3669399917125701904296875, 0.480163991451263427734375, 0.5078690052032470703125, 0.3686110079288482666015625, 0.3691760003566741943359375, 0.3684670031070709228515625, 0.3686110079288482666015625, 0.3691760003566741943359375, 0.3684670031070709228515625, 0.3686110079288482666015625, 0.3691760003566741943359375, 0.3684670031070709228515625, 0.648117005825042724609375, 0.648837983608245849609375, 0.648073017597198486328125, 0.4791820049285888671875, 0.551626980304718017578125, 0.647105991840362548828125, 0.520994007587432861328125, 0.532234013080596923828125, 0.681345999240875244140625, 0.5625770092010498046875, 0.519447982311248779296875, 0.68061602115631103515625, 0.6029059886932373046875, 0.518809020519256591796875, 0.65382802486419677734375, 0.624149024486541748046875, 0.51042401790618896484375, 0.573185980319976806640625, 0.62187898159027099609375, 0.523407995700836181640625, 0.4864250123500823974609375, 0.59835898876190185546875, 0.535614013671875, 0.4289619922637939453125, 0.570985972881317138671875, 0.553839981555938720703125, 0.4004249870777130126953125, 0.512108027935028076171875, 0.564480006694793701171875, 0.4013830125331878662109375, 0.4713099896907806396484375, 0.572906017303466796875, 0.4446260035037994384765625, 0.4502319991588592529296875, 0.571801006793975830078125, 0.5090529918670654296875, 0.455226004123687744140625, 0.571960985660552978515625, 0.579761981964111328125, 0.4547770023345947265625, 0.455136001110076904296875, 0.454750001430511474609375, 0.3686110079288482666015625, 0.3691760003566741943359375, 0.3684670031070709228515625, 0.3686110079288482666015625, 0.3691760003566741943359375, 0.3684670031070709228515625, 0.648117005825042724609375, 0.648837983608245849609375, 0.648073017597198486328125, 0.58114898204803466796875, 0.61256897449493408203125, 0.6428840160369873046875, 0.592490017414093017578125, 0.605032026767730712890625, 0.66590702533721923828125, 0.610979020595550537109375, 0.60010302066802978515625, 0.666567027568817138671875, 0.630065977573394775390625, 0.598694026470184326171875, 0.649833977222442626953125, 0.63646900653839111328125, 0.5960190296173095703125, 0.623470008373260498046875, 0.6410930156707763671875, 0.600434005260467529296875, 0.590488970279693603515625, 0.627744972705841064453125, 0.604366004467010498046875, 0.56450498104095458984375, 0.619064986705780029296875, 0.6138780117034912109375, 0.551680982112884521484375, 0.59263002872467041015625, 0.61727201938629150390625, 0.5480229854583740234375, 0.580770015716552734375, 0.619988977909088134765625, 0.564796984195709228515625, 0.571080982685089111328125, 0.620166003704071044921875, 0.590528011322021484375, 0.568068981170654296875, 0.622819006443023681640625, 0.618941009044647216796875, 0.568471014499664306640625, 0.56915199756622314453125, 0.56822299957275390625, 0.3686110079288482666015625, 0.3691760003566741943359375, 0.3684670031070709228515625, 0.3686110079288482666015625, 0.3691760003566741943359375, 0.3684670031070709228515625);
const vec3 _1623[7] = vec3[](vec3(1.0), vec3(1.0, 0.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(1.0, 0.0, 1.0), vec3(1.0, 1.0, 0.0));
const vec3 _1641[9] = vec3[](vec3(1.0, 0.0, 1.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 1.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 0.0, 1.0), vec3(1.0, 0.0, 1.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 1.0, 0.0));

struct UBO
{
    highp mat4 MVP;
    highp float pc_unused1;
    highp float pc_unused2;
    highp float pc_testpattern;
    highp float pc_expose_demod_clamp_max;
    highp float pc_expose_demod_clamp_min;
    highp float pc_unused3;
    highp float pc_console;
    highp float pc_nes_lut;
    highp float pc_nes_lut_newyuv;
    highp float pc_nes_fbxcol;
    highp float pc_nes_fbxcol_sat;
    highp float pc_nes_version;
    highp float pc_genesis_needfix;
    highp float pc_unused4;
    highp float pc_enableComposite;
    highp float pc_demodulator;
    highp float pc_r_off;
    highp float pc_r_amp;
    highp float pc_g_off;
    highp float pc_g_amp;
    highp float pc_unused5;
    highp float pc_contrast_white_norm;
    highp float pc_contrast;
    highp float pc_brightness;
    highp float pc_color;
    highp float pc_tint;
    highp float pc_unused6;
    highp float pc_gamma_type;
    highp float pc_g_CRT_l;
    highp float pc_power_gamma;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp vec4 FinalViewportSize;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 v_texcoord0;
layout(location = 0) out highp vec4 FragColor;

highp vec3 colorRamps(highp vec2 pos)
{
    int x = int(pos.x * 17.0);
    int y = int(pos.y * 15.0);
    bool _1601 = (x == 0) || (x == 16);
    bool _1608;
    if (!_1601)
    {
        _1608 = (y & 1) == 0;
    }
    else
    {
        _1608 = _1601;
    }
    if (_1608)
    {
        return vec3(0.0);
    }
    else
    {
        return mix(vec3(0.0), _1623[y >> 1], vec3(float(x) / 15.0));
    }
}

highp vec3 hsvSpectrum(highp vec2 pos, bool widenKeyAreas)
{
    highp vec3 black = vec3(0.0);
    highp vec3 white = vec3(1.0);
    highp float scaledY = (pos.y * 7.0) + 0.5;
    int lowIndex = int(floor(scaledY) + 0.100000001490116119384765625);
    int highIndex = int(ceil(scaledY) + 0.100000001490116119384765625);
    highp float interpolation = scaledY - float(lowIndex);
    if (widenKeyAreas)
    {
        interpolation = min(interpolation * 1.5, 1.0);
    }
    highp vec3 mixedCenter = mix(_1641[lowIndex], _1641[highIndex], vec3(interpolation));
    highp float scaledX = pos.x * 2.0;
    if (scaledX < 1.0)
    {
        if (widenKeyAreas)
        {
            scaledX = min(scaledX * 1.5, 1.0);
        }
        return mix(black, mixedCenter, vec3(scaledX));
    }
    else
    {
        return mix(mixedCenter, white, vec3(scaledX - 1.0));
    }
}

highp vec3 nesFullPalette(highp vec2 pos)
{
    highp float hue = floor(pos.x * 16.0) / 15.0;
    highp float emphasis = floor(pos.y * 8.0) / 7.0;
    highp float level = floor(4.0 * ((pos.y * 8.0) - floor(pos.y * 8.0))) / 3.0;
    return vec3(hue, level, emphasis);
}

highp vec3 smpteBars(highp vec2 pos)
{
    highp float wholeRamp = pos.x * 8.0;
    highp float flooredWholeRamp = floor(pos.x * 8.0);
    if (pos.y < 0.75)
    {
        int index = 7 - int(flooredWholeRamp + 0.5);
        return vec3(float((index & 2) >> 1), float(index >> 2), float(index & 1));
    }
    else
    {
        if (pos.x > 0.875)
        {
            highp float partialRamp = wholeRamp - flooredWholeRamp;
            highp float steppedPartialRamp = floor(partialRamp * 3.0);
            return vec3((steppedPartialRamp - 1.0) * 0.07500000298023223876953125);
        }
        else
        {
            highp float normPos = pos.x / 0.875;
            highp float normY = (pos.y - 0.75) / 0.25;
            highp float steppedPos = floor(normPos * 21.0);
            highp float finalRamp = (steppedPos - 10.0) / 10.0;
            if (normY < 0.25)
            {
                return vec3(finalRamp, 0.0, 0.0);
            }
            else
            {
                if (normY < 0.5)
                {
                    return vec3(0.0, finalRamp, 0.0);
                }
                else
                {
                    if (normY < 0.75)
                    {
                        return vec3(0.0, 0.0, finalRamp);
                    }
                    else
                    {
                        return vec3(finalRamp);
                    }
                }
            }
        }
    }
}

highp vec3 testPattern(highp vec2 pos)
{
    if (global.pc_testpattern < 2.5)
    {
        highp vec2 param = pos;
        return colorRamps(param);
    }
    else
    {
        if (global.pc_testpattern < 3.5)
        {
            highp vec2 param_1 = pos;
            bool param_2 = false;
            return hsvSpectrum(param_1, param_2);
        }
        else
        {
            if (global.pc_testpattern < 4.5)
            {
                highp vec2 param_3 = pos;
                bool param_4 = true;
                return hsvSpectrum(param_3, param_4);
            }
            else
            {
                if (global.pc_testpattern < 5.5)
                {
                    highp vec2 param_5 = pos;
                    return nesFullPalette(param_5);
                }
                else
                {
                    highp vec2 param_6 = pos;
                    return smpteBars(param_6);
                }
            }
        }
    }
}

highp vec3 fixGenColor(inout highp vec3 src)
{
    for (int i = 0; i < 3; i++)
    {
        src[i] = _115[int(min((src[i] * 16.0) + 0.5, 14.5))] / 255.0;
    }
    return src;
}

highp vec3 lookupNesColor(highp vec3 nesFormat)
{
    int color = int(floor((nesFormat.x * 15.0) + 0.5));
    int level = int(floor((nesFormat.y * 3.0) + 0.5));
    int emphasis = int(floor((nesFormat.z * 7.0) + 0.5));
    int colNo = color + (level * 16);
    highp vec3 colRaw = vec3(_698[colNo * 3], _698[(colNo * 3) + 1], _698[(colNo * 3) + 2]);
    highp float white = _698[96];
    highp float black = _698[87];
    highp vec3 res = (colRaw - vec3(black)) / vec3(white - black);
    if ((emphasis & 1) != 0)
    {
        res -= vec3(0.039545230567455291748046875, 0.15378700196743011474609375, 0.2021200656890869140625);
    }
    if ((emphasis & 2) != 0)
    {
        res -= vec3(0.2196957170963287353515625, 0.096666119992733001708984375, 0.215301811695098876953125);
    }
    if ((emphasis & 4) != 0)
    {
        res -= vec3(0.1318174302577972412109375, 0.1449991762638092041015625, -0.039545230567455291748046875);
    }
    return res;
}

bool InColorp(int p, int color)
{
    return ((color + p) % 12) < 6;
}

highp vec3 createNesColorYuv(highp vec3 c)
{
    int color = int(floor((c.x * 15.0) + 0.5));
    int level = int(floor((c.y * 3.0) + 0.5));
    int emphasis = int(floor((c.z * 7.0) + 0.5));
    highp float black = 0.3120000064373016357421875;
    highp float white = 1.10000002384185791015625;
    highp float attenuation = 0.745999991893768310546875;
    if (color > 13)
    {
        level = 1;
    }
    highp vec3 resultYiq = vec3(0.0);
    highp float signal[12];
    for (int p = 0; p < 12; p++)
    {
        int amtAtten = 0;
        bool _223 = (emphasis & 1) != int(0u);
        bool _230;
        if (_223)
        {
            int param = p;
            int param_1 = 0;
            _230 = InColorp(param, param_1);
        }
        else
        {
            _230 = _223;
        }
        bool _246;
        if (!_230)
        {
            bool _237 = (emphasis & 2) != int(0u);
            bool _245;
            if (_237)
            {
                int param_2 = p;
                int param_3 = 4;
                _245 = InColorp(param_2, param_3);
            }
            else
            {
                _245 = _237;
            }
            _246 = _245;
        }
        else
        {
            _246 = _230;
        }
        bool _261;
        if (!_246)
        {
            bool _252 = (emphasis & 4) != int(0u);
            bool _260;
            if (_252)
            {
                int param_4 = p;
                int param_5 = 8;
                _260 = InColorp(param_4, param_5);
            }
            else
            {
                _260 = _252;
            }
            _261 = _260;
        }
        else
        {
            _261 = _246;
        }
        if (_261 && (color < 14))
        {
            amtAtten = 8;
        }
        highp float low = _204[(0 + level) + amtAtten];
        highp float high = _204[(4 + level) + amtAtten];
        if (color == 0)
        {
            low = high;
        }
        else
        {
            if (color > 12)
            {
                high = low;
            }
        }
        int param_6 = p;
        int param_7 = color;
        highp float sig = InColorp(param_6, param_7) ? high : low;
        sig = (sig - black) / (white - black);
        signal[p] = sig;
        resultYiq.x += sig;
    }
    resultYiq.x /= 12.0;
    highp float skew;
    if (global.pc_nes_version < 0.5)
    {
        skew = ((float(3 - level) * (-5.0)) / 180.0) * 3.1415927410125732421875;
    }
    else
    {
        if (global.pc_nes_version < 1.5)
        {
            skew = ((float(3 - level) * (-2.5)) / 180.0) * 3.1415927410125732421875;
        }
        else
        {
            skew = 0.0;
        }
    }
    highp float burstLow = (0.1480000019073486328125 - black) / (white - black);
    highp float burstHigh = (0.523999989032745361328125 - black) / (white - black);
    highp float burstMid = (burstLow + burstHigh) / 2.0;
    highp vec2 burstUV = vec2(0.0);
    for (int i = 0; i < 12; i++)
    {
        resultYiq.y += ((signal[i] - resultYiq.x) * sin(((float(i + 3) * 3.1415927410125732421875) / 6.0) + skew));
        resultYiq.z += ((signal[i] - resultYiq.x) * cos(((float(i + 3) * 3.1415927410125732421875) / 6.0) + skew));
        if ((i >= 5) && (i <= 10))
        {
            burstUV.x += ((burstHigh - burstMid) * sin((float(i) * 3.1415927410125732421875) / 6.0));
            burstUV.y += ((burstHigh - burstMid) * cos((float(i) * 3.1415927410125732421875) / 6.0));
        }
        else
        {
            burstUV.x += ((burstLow - burstMid) * sin((float(i) * 3.1415927410125732421875) / 6.0));
            burstUV.y += ((burstLow - burstMid) * cos((float(i) * 3.1415927410125732421875) / 6.0));
        }
    }
    highp vec3 _500 = resultYiq;
    highp vec2 _502 = _500.yz * 0.083333335816860198974609375;
    resultYiq.y = _502.x;
    resultYiq.z = _502.y;
    burstUV *= 0.083333335816860198974609375;
    highp vec3 _519 = resultYiq;
    highp vec2 _521 = _519.yz * (0.181818187236785888671875 / sqrt(pow(burstUV.x, 2.0) + pow(burstUV.y, 2.0)));
    resultYiq.y = _521.x;
    resultYiq.z = _521.y;
    return resultYiq;
}

highp vec3 retreiveNesColorYuv(highp vec3 nesFormat)
{
    highp mat3 yuvMat = mat3(vec3(0.2125999927520751953125, -0.099909998476505279541015625, 0.6150000095367431640625), vec3(0.715200006961822509765625, -0.3360899984836578369140625, -0.558610022068023681640625), vec3(0.072200000286102294921875, 0.43599998950958251953125, -0.0563899986445903778076171875));
    highp vec3 colYuv;
    if (global.pc_nes_lut < 0.5)
    {
        highp vec3 param = nesFormat;
        colYuv = yuvMat * lookupNesColor(param);
    }
    else
    {
        highp vec3 param_1 = nesFormat;
        colYuv = createNesColorYuv(param_1);
    }
    if (global.pc_enableComposite < 0.5)
    {
        return mat3(vec3(1.0), vec3(-2.9378826482684416987467557191849e-08, -0.396552562713623046875, 2.0318725109100341796875), vec3(1.13839280605316162109375, -0.580084383487701416015625, 0.0)) * colYuv;
    }
    else
    {
        return colYuv;
    }
}

highp mat3x2 yuvAxisPoints()
{
    highp float r_off;
    highp float r_max;
    highp float g_off;
    highp float g_max;
    highp float b_off;
    highp float b_max;
    if (global.pc_demodulator < 0.5)
    {
        r_off = 0.575958669185638427734375;
        r_max = 1.13982999324798583984375;
        g_off = -1.97899997234344482421875;
        g_max = 0.702030003070831298828125;
        b_off = 2.1467549800872802734375;
        b_max = 2.0321099758148193359375;
    }
    else
    {
        if (global.pc_demodulator < 1.5)
        {
            r_off = 0.575958669185638427734375;
            r_max = 1.2803299427032470703125;
            g_off = -2.08500003814697265625;
            g_max = 0.4370299875736236572265625;
            b_off = 2.1467549800872802734375;
            b_max = 2.1279799938201904296875;
        }
        else
        {
            if (global.pc_demodulator < 2.5)
            {
                r_off = 0.4886921942234039306640625;
                r_max = 0.7799999713897705078125;
                g_off = -2.0420353412628173828125;
                g_max = 0.300000011920928955078125;
                b_off = 2.1467549800872802734375;
                b_max = 1.0;
            }
            else
            {
                if (global.pc_demodulator < 3.5)
                {
                    r_off = 0.4363323152065277099609375;
                    r_max = 0.7799999713897705078125;
                    g_off = -2.094395160675048828125;
                    g_max = 0.310000002384185791015625;
                    b_off = 2.1467549800872802734375;
                    b_max = 1.0;
                }
                else
                {
                    if (global.pc_demodulator < 4.5)
                    {
                        r_off = 0.3316125571727752685546875;
                        r_max = 0.959999978542327880859375;
                        g_off = -1.95476877689361572265625;
                        g_max = 0.36000001430511474609375;
                        b_off = 2.1467549800872802734375;
                        b_max = 1.0;
                    }
                    else
                    {
                        if (global.pc_demodulator < 5.5)
                        {
                            r_off = 0.3316125571727752685546875;
                            r_max = 0.910000026226043701171875;
                            g_off = -2.0420353412628173828125;
                            g_max = 0.310000002384185791015625;
                            b_off = 2.1467549800872802734375;
                            b_max = 1.0;
                        }
                        else
                        {
                            if (global.pc_demodulator < 6.5)
                            {
                                r_off = 0.19198621809482574462890625;
                                r_max = 0.839999973773956298828125;
                                g_off = -1.98967540264129638671875;
                                g_max = 0.3300000131130218505859375;
                                b_off = 2.1467549800872802734375;
                                b_max = 1.0;
                            }
                            else
                            {
                                if (global.pc_demodulator < 7.5)
                                {
                                    r_off = 0.19198621809482574462890625;
                                    r_max = 0.829999983310699462890625;
                                    g_off = -2.2514746189117431640625;
                                    g_max = 0.300000011920928955078125;
                                    b_off = 2.1467549800872802734375;
                                    b_max = 1.0;
                                }
                                else
                                {
                                    if (global.pc_demodulator < 8.5)
                                    {
                                        r_off = 0.157079637050628662109375;
                                        r_max = 0.7799999713897705078125;
                                        g_off = -2.3038346767425537109375;
                                        g_max = 0.310000002384185791015625;
                                        b_off = 2.1467549800872802734375;
                                        b_max = 1.0;
                                    }
                                    else
                                    {
                                        if (global.pc_demodulator < 9.5)
                                        {
                                            r_off = ((123.0 - global.pc_r_off) / 180.0) * 3.1415927410125732421875;
                                            g_off = ((123.0 - global.pc_g_off) / 180.0) * 3.1415927410125732421875;
                                            b_off = 2.1467549800872802734375;
                                            r_max = global.pc_r_amp * 2.0320618152618408203125;
                                            g_max = global.pc_g_amp * 2.0320618152618408203125;
                                            b_max = 2.0320618152618408203125;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    r_max *= (2.0320618152618408203125 / b_max);
    g_max *= (2.0320618152618408203125 / b_max);
    b_max *= (2.0320618152618408203125 / b_max);
    r_off += (-2.1467549800872802734375);
    g_off += (-2.1467549800872802734375);
    b_off += (-2.1467549800872802734375);
    r_off *= (-1.0);
    g_off *= (-1.0);
    b_off *= (-1.0);
    return mat3x2(vec2(r_off, r_max), vec2(g_off, g_max), vec2(b_off, b_max));
}

highp mat3 yuvAxisMatrix()
{
    highp mat3x2 yuvAxisPts = yuvAxisPoints();
    highp float xr = yuvAxisPts[0].y * cos(yuvAxisPts[0].x);
    highp float yr = yuvAxisPts[0].y * sin(yuvAxisPts[0].x);
    highp float xg = yuvAxisPts[1].y * cos(yuvAxisPts[1].x);
    highp float yg = yuvAxisPts[1].y * sin(yuvAxisPts[1].x);
    highp float xb = yuvAxisPts[2].y * cos(yuvAxisPts[2].x);
    highp float yb = yuvAxisPts[2].y * sin(yuvAxisPts[2].x);
    highp mat3 toRgb = mat3(vec3(1.0), vec3(xr, xg, xb), vec3(yr, yg, yb));
    highp mat3 fromRgb = inverse(toRgb);
    highp mat3 fromRgbStd = mat3(vec3(0.2989999949932098388671875, -0.14712999761104583740234375, 0.6150000095367431640625), vec3(0.58700001239776611328125, -0.2888599932193756103515625, -0.51498997211456298828125), vec3(0.114000000059604644775390625, 0.43599998950958251953125, -0.100010000169277191162109375));
    highp float residSum = 0.0;
    for (int i = 1; i <= 6; i++)
    {
        highp vec3 colorBar = vec3(float(i & 1), float((i >> 1) & 1), float(i >> 2));
        highp vec3 yuvJungle = fromRgb * colorBar;
        highp vec3 yuvStd = fromRgbStd * colorBar;
        highp float resid = atan(yuvJungle.z, yuvJungle.y) - atan(yuvStd.z, yuvStd.y);
        while (resid > 3.1415927410125732421875)
        {
            resid -= 6.283185482025146484375;
        }
        while (resid < (-3.1415927410125732421875))
        {
            resid += 6.283185482025146484375;
        }
        residSum += resid;
    }
    highp float hueOff = (-residSum) / 6.0;
    for (int i_1 = 0; i_1 < 3; i_1++)
    {
        yuvAxisPts[i_1].x += hueOff;
    }
    xr = yuvAxisPts[0].y * cos(yuvAxisPts[0].x);
    yr = yuvAxisPts[0].y * sin(yuvAxisPts[0].x);
    xg = yuvAxisPts[1].y * cos(yuvAxisPts[1].x);
    yg = yuvAxisPts[1].y * sin(yuvAxisPts[1].x);
    xb = yuvAxisPts[2].y * cos(yuvAxisPts[2].x);
    yb = yuvAxisPts[2].y * sin(yuvAxisPts[2].x);
    toRgb = mat3(vec3(1.0), vec3(xr, xg, xb), vec3(yr, yg, yb));
    fromRgb = inverse(toRgb);
    highp float prop = 1.0;
    for (int i_2 = 1; i_2 <= 6; i_2++)
    {
        highp vec3 colorBar_1 = vec3(float(i_2 & 1), float((i_2 >> 1) & 1), float(i_2 >> 2));
        highp vec3 yuvJungle_1 = fromRgb * colorBar_1;
        highp vec3 yuvStd_1 = fromRgbStd * colorBar_1;
        highp float satJungle = sqrt(pow(yuvJungle_1.y, 2.0) + pow(yuvJungle_1.z, 2.0));
        highp float satStd = sqrt(pow(yuvStd_1.y, 2.0) + pow(yuvStd_1.z, 2.0));
        prop *= (satJungle / satStd);
    }
    prop = pow(prop, 0.16666667163372039794921875);
    return toRgb * mat3(vec3(1.0, 0.0, 0.0), vec3(0.0, prop, 0.0), vec3(0.0, 0.0, prop));
}

highp float EOTF_1886a(inout highp float color, highp float bl, highp float brightness, highp float contrast)
{
    highp float b = pow(bl, 0.4166666567325592041015625);
    highp float a = 6.81292057037353515625 - b;
    b = ((brightness * 100.0) / 250.0) + (b / a);
    a = contrast;
    highp float Lw = 1.0 * a;
    highp float Lb = min(b * a, 0.3499999940395355224609375);
    highp float k = Lw / pow(1.0 + Lb, 2.599999904632568359375);
    highp float sl = k * pow(0.3499999940395355224609375 + Lb, -0.4000000059604644775390625);
    highp float _1403;
    if (color >= 0.3499999940395355224609375)
    {
        _1403 = k * pow(color + Lb, 2.599999904632568359375);
    }
    else
    {
        _1403 = sl * pow(color + Lb, 3.0);
    }
    color = _1403;
    highp float bc = 0.00446395017206668853759765625 * pow(bl, 1.234859943389892578125);
    color = min(max(color - bc, 0.0) * (1.0 / (1.0 - bc)), 1.0);
    color = pow(color, 1.0 - (0.00843282975256443023681640625 * pow(bl, 1.22743999958038330078125)));
    return color;
}

highp vec3 EOTF_1886a_f3(inout highp vec3 color, highp float BlackLevel, highp float brightness, highp float contrast)
{
    highp float param = color.x;
    highp float param_1 = BlackLevel;
    highp float param_2 = brightness;
    highp float param_3 = contrast;
    highp float _1455 = EOTF_1886a(param, param_1, param_2, param_3);
    color.x = _1455;
    highp float param_4 = color.y;
    highp float param_5 = BlackLevel;
    highp float param_6 = brightness;
    highp float param_7 = contrast;
    highp float _1466 = EOTF_1886a(param_4, param_5, param_6, param_7);
    color.y = _1466;
    highp float param_8 = color.z;
    highp float param_9 = BlackLevel;
    highp float param_10 = brightness;
    highp float param_11 = contrast;
    highp float _1477 = EOTF_1886a(param_8, param_9, param_10, param_11);
    color.z = _1477;
    return color;
}

highp float EOTF_1886a_default(highp float color, highp float brightness, highp float contrast)
{
    highp float Vc = 0.3499999940395355224609375;
    highp float a1 = 2.599999904632568359375;
    highp float a2 = 3.0;
    highp float Lw = contrast;
    highp float V = color;
    highp float b = brightness;
    highp float k = Lw / pow(1.0 + b, a1);
    if (V < Vc)
    {
        return (k * pow(Vc + b, a1 - a2)) * pow(V + b, a2);
    }
    else
    {
        return k * pow(V + b, a1);
    }
}

highp vec3 EOTF_1886a_default_f3(inout highp vec3 color, highp float brightness, highp float contrast)
{
    highp float param = color.x;
    highp float param_1 = brightness;
    highp float param_2 = contrast;
    color.x = EOTF_1886a_default(param, param_1, param_2);
    highp float param_3 = color.y;
    highp float param_4 = brightness;
    highp float param_5 = contrast;
    color.y = EOTF_1886a_default(param_3, param_4, param_5);
    highp float param_6 = color.z;
    highp float param_7 = brightness;
    highp float param_8 = contrast;
    color.z = EOTF_1886a_default(param_6, param_7, param_8);
    return color;
}

highp vec3 linear_to_sRGB(inout highp vec3 color, highp float gamma)
{
    color = clamp(color, vec3(0.0), vec3(1.0));
    highp float _1796;
    if (color.x <= 0.00313066854141652584075927734375)
    {
        _1796 = color.x * 12.9200000762939453125;
    }
    else
    {
        _1796 = (1.05499994754791259765625 * pow(color.x, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    color.x = _1796;
    highp float _1818;
    if (color.y <= 0.00313066854141652584075927734375)
    {
        _1818 = color.y * 12.9200000762939453125;
    }
    else
    {
        _1818 = (1.05499994754791259765625 * pow(color.y, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    color.y = _1818;
    highp float _1837;
    if (color.z <= 0.00313066854141652584075927734375)
    {
        _1837 = color.z * 12.9200000762939453125;
    }
    else
    {
        _1837 = (1.05499994754791259765625 * pow(color.z, 1.0 / gamma)) - 0.054999999701976776123046875;
    }
    color.z = _1837;
    return color;
}

highp vec3 sRGB_to_linear(inout highp vec3 color, highp float gamma)
{
    color = clamp(color, vec3(0.0), vec3(1.0));
    highp float _1864;
    if (color.x <= 0.040449999272823333740234375)
    {
        _1864 = color.x / 12.9200000762939453125;
    }
    else
    {
        _1864 = pow((color.x + 0.054999999701976776123046875) / 1.05499994754791259765625, gamma);
    }
    color.x = _1864;
    highp float _1882;
    if (color.y <= 0.040449999272823333740234375)
    {
        _1882 = color.y / 12.9200000762939453125;
    }
    else
    {
        _1882 = pow((color.y + 0.054999999701976776123046875) / 1.05499994754791259765625, gamma);
    }
    color.y = _1882;
    highp float _1900;
    if (color.z <= 0.040449999272823333740234375)
    {
        _1900 = color.z / 12.9200000762939453125;
    }
    else
    {
        _1900 = pow((color.z + 0.054999999701976776123046875) / 1.05499994754791259765625, gamma);
    }
    color.z = _1900;
    return color;
}

void main()
{
    highp vec4 originalColor = texture(Source, v_texcoord0);
    if (global.pc_testpattern > 0.5)
    {
        highp vec2 param = v_texcoord0;
        originalColor = vec4(testPattern(param), 1.0);
    }
    highp vec3 changedColor = originalColor.xyz;
    if (global.pc_console > 0.5)
    {
        if (global.pc_console < 1.5)
        {
            bool _1956 = global.pc_genesis_needfix > 0.5;
            bool _1962;
            if (_1956)
            {
                _1962 = global.pc_testpattern < 0.5;
            }
            else
            {
                _1962 = _1956;
            }
            if (_1962)
            {
                highp vec3 param_1 = changedColor;
                highp vec3 _1967 = fixGenColor(param_1);
                changedColor = _1967;
            }
        }
        else
        {
            if (global.pc_console < 2.5)
            {
                highp vec3 param_2 = changedColor;
                changedColor = retreiveNesColorYuv(param_2);
            }
        }
    }
    if (global.pc_enableComposite > 0.5)
    {
        highp mat3 toYuv = mat3(vec3(0.2989999949932098388671875, -0.14712999761104583740234375, 0.6150000095367431640625), vec3(0.58700001239776611328125, -0.2888599932193756103515625, -0.51498997211456298828125), vec3(0.114000000059604644775390625, 0.43599998950958251953125, -0.100010000169277191162109375));
        highp mat3 toRgb = yuvAxisMatrix();
        if (global.pc_console < 1.5)
        {
            changedColor = toYuv * changedColor;
        }
        highp float tint = ((-global.pc_tint) * 3.1415927410125732421875) / 180.0;
        highp vec3 _2013 = changedColor;
        highp vec2 _2015 = _2013.yz * mat2(vec2(cos(tint), -sin(tint)), vec2(sin(tint), cos(tint)));
        changedColor.y = _2015.x;
        changedColor.z = _2015.y;
        highp vec3 _2023 = changedColor;
        highp vec2 _2025 = _2023.yz * global.pc_color;
        changedColor.y = _2025.x;
        changedColor.z = _2025.y;
        changedColor = toRgb * changedColor;
    }
    if (global.pc_gamma_type < 0.5)
    {
        highp vec3 param_3 = changedColor;
        highp float param_4 = (-(100000.0 * log((72981.0 - (500000.0 / (3.0 * max(2.2999999523162841796875, global.pc_g_CRT_l)))) / 9058.0))) / 945461.0;
        highp float param_5 = global.pc_brightness;
        highp float param_6 = global.pc_contrast;
        highp vec3 _2068 = EOTF_1886a_f3(param_3, param_4, param_5, param_6);
        changedColor = _2068;
    }
    else
    {
        if (global.pc_gamma_type < 1.5)
        {
            highp vec3 param_7 = changedColor;
            highp float param_8 = global.pc_brightness;
            highp float param_9 = global.pc_contrast;
            highp vec3 _2083 = EOTF_1886a_default_f3(param_7, param_8, param_9);
            changedColor = _2083;
        }
        else
        {
            if (global.pc_gamma_type < 2.5)
            {
                changedColor = pow((changedColor + vec3(global.pc_brightness)) / vec3(1.0 + global.pc_brightness), vec3(global.pc_power_gamma)) * global.pc_contrast;
            }
            else
            {
                highp float _2114;
                if (global.pc_contrast <= 1.00100004673004150390625)
                {
                    highp vec3 param_10 = vec3(global.pc_contrast);
                    highp float param_11 = 2.400000095367431640625;
                    highp vec3 _2123 = linear_to_sRGB(param_10, param_11);
                    _2114 = _2123.x;
                }
                else
                {
                    _2114 = (1.05499994754791259765625 * pow(global.pc_contrast, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                highp float contr = _2114;
                changedColor = ((changedColor + vec3(global.pc_brightness)) / vec3(1.0 + global.pc_brightness)) * contr;
                highp vec3 param_12 = changedColor;
                highp float param_13 = 2.400000095367431640625;
                highp vec3 _2147 = sRGB_to_linear(param_12, param_13);
                changedColor = _2147;
            }
        }
    }
    FragColor = vec4(clamp(changedColor, vec3(0.0), vec3(1.0)), originalColor.w);
}

