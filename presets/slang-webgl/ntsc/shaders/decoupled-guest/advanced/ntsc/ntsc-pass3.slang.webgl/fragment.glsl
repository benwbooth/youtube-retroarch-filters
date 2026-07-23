#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    uint FrameCount;
    highp float ntsc_phase;
    highp float ntsc_pseudo;
    highp float auto_res;
    highp float ntsc_sharp;
    highp float ntsc_fonts;
    highp float ntsc_charp;
    highp float ntsc_charp3;
    highp float ntsc_shape;
    highp float ntsc_gamma;
    highp float ntsc_rainbow1;
    highp float speedup;
    highp float RFNOISE;
    highp float RFNOISE1;
    highp float RFNOISE2;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D NPass1;
uniform highp sampler2D PrePass0;

in highp vec2 vTexCoord0;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
in highp vec2 vTexCoord1;
highp float auto_rez;
highp float RFNOISE;

highp vec3 yiq2rgb(highp vec3 yiq)
{
    return yiq * mat3(vec3(1.0, 0.95599997043609619140625, 0.620999991893768310546875), vec3(1.0, -0.272000014781951904296875, -0.64740002155303955078125), vec3(1.0, -1.10599994659423828125, 1.70459997653961181640625));
}

highp float smothstep(highp float e0, highp float e1, highp float x)
{
    return clamp((x - e0) / (e1 - e0), 0.0, 1.0);
}

highp vec3 rgb2yiq(highp vec3 col)
{
    return col * mat3(vec3(0.29890000820159912109375, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(0.595899999141693115234375, -0.2743999958038330078125, -0.3215999901294708251953125), vec3(0.21150000393390655517578125, -0.52289998531341552734375, 0.311399996280670166015625));
}

highp vec2 psrnd(highp vec2 TexCoord, highp float FrameCount)
{
    highp vec3 p = vec3(TexCoord * 16758.544921875, FrameCount);
    highp float x = fract(sin(dot(p, vec3(12.98980045318603515625, 78.233001708984375, 3.183000087738037109375))) * 43758.546875);
    highp float y = fract(sin(dot(p, vec3(25.9796009063720703125, 14.11299991607666015625, 11.270999908447265625))) * 96321.9140625);
    return vec2(x, y);
}

highp vec3 Noise(inout highp vec2 TexCoord, highp float FrameCount)
{
    highp vec2 param = TexCoord;
    highp float param_1 = FrameCount;
    TexCoord = psrnd(param, param_1);
    highp vec3 p = vec3(TexCoord * 758.5452880859375, FrameCount);
    highp float res1 = fract(sin(dot(p, vec3(12.98983478546142578125, 78.2334136962890625, 0.16452999413013458251953125))) * 43758.546875);
    highp float res2 = fract(sin(dot(p, vec3(39.346790313720703125, 11.13523006439208984375, 83.155731201171875))) * 39459.32421875);
    highp float res3 = fract(sin(dot(p, vec3(73.15691375732421875, 52.23503875732421875, 9.15196990966796875))) * 60493.84765625);
    highp float lns = float(abs(res1 - 0.5) < (0.20000000298023223876953125 * RFNOISE));
    highp float cny = float(abs(res2 - 0.5) < (0.5 * RFNOISE));
    highp float cnz = float(abs(res3 - 0.5) < (0.5 * RFNOISE));
    highp float param_2 = 0.5 - (0.20000000298023223876953125 * RFNOISE);
    highp float param_3 = 0.5 + (0.20000000298023223876953125 * RFNOISE);
    highp float param_4 = res1;
    lns = ((lns * smothstep(param_2, param_3, param_4)) * 0.660000026226043701171875) - (0.3300000131130218505859375 * lns);
    highp float param_5 = 0.5 - (0.5 * RFNOISE);
    highp float param_6 = 0.5 + (0.5 * RFNOISE);
    highp float param_7 = res2;
    cny = (cny * smothstep(param_5, param_6, param_7)) - (0.5 * cny);
    highp float param_8 = 0.5 - (0.5 * RFNOISE);
    highp float param_9 = 0.5 + (0.5 * RFNOISE);
    highp float param_10 = res3;
    cnz = (cnz * smothstep(param_8, param_9, param_10)) - (0.5 * cnz);
    return vec3(lns, cny, cnz);
}

void main()
{
    highp float _50;
    if (params.ntsc_pseudo == 1.0)
    {
        _50 = mix(1.0, 0.5, clamp((0.0 * round(params.OriginalSize.x / 300.0)) - 1.0, 0.0, 1.0));
    }
    else
    {
        bool _70 = params.ntsc_pseudo == 2.0;
        bool _80;
        if (_70)
        {
            _80 = (params.OriginalSize.x / params.OriginalSize.y) >= 2.0;
        }
        else
        {
            _80 = _70;
        }
        bool _95;
        if (!_80)
        {
            bool _87 = params.ntsc_pseudo == 3.0;
            bool _94;
            if (_87)
            {
                _94 = params.OriginalSize.x >= 480.0;
            }
            else
            {
                _94 = _87;
            }
            _95 = _94;
        }
        else
        {
            _95 = _80;
        }
        highp float _96;
        if (_95)
        {
            _96 = mix(1.0, 0.5, clamp((1.0 * round(params.OriginalSize.x / 300.0)) - 1.0, 0.0, 1.0));
        }
        else
        {
            _96 = 1.0;
        }
        _50 = _96;
    }
    auto_rez = _50;
    RFNOISE = (params.RFNOISE * params.RFNOISE) + 9.9999997473787516355514526367188e-06;
    bool _327 = params.speedup > 1.25;
    bool _349;
    if (_327)
    {
        bool _333 = params.OriginalSize.y > 500.0;
        bool _341;
        if (_333)
        {
            _341 = params.SourceSize.y > 820.0;
        }
        else
        {
            _341 = _333;
        }
        bool _348;
        if (!_341)
        {
            _348 = params.SourceSize.y > 820.0;
        }
        else
        {
            _348 = _341;
        }
        _349 = _348;
    }
    else
    {
        _349 = _327;
    }
    if (_349)
    {
        highp vec3 signal = texture(Source, vTexCoord0).xyz;
        signal.x = pow(signal.x, 1.0 / params.ntsc_gamma);
        highp vec3 param = signal;
        FragColor = vec4(clamp(yiq2rgb(param), vec3(0.0), vec3(1.0)), 1.0);
    }
    else
    {
        highp vec2 xx = vec2(((0.5 * params.OriginalSize.z) / auto_rez) / params.speedup, 0.0);
        highp vec2 dx = vec2(((0.0625 * params.OriginalSize.z) / auto_rez) / params.speedup, 0.0);
        highp vec2 texcoord0 = (floor(params.OriginalSize.xy * vTexCoord) + vec2(0.5)) * params.OriginalSize.zw;
        highp vec2 texcoord = vTexCoord - (dx * 2.0);
        highp vec2 vTex = vTexCoord;
        if (params.speedup > 1.25)
        {
            texcoord0 = vTexCoord1;
            texcoord = vTexCoord0;
            vTex = vTexCoord0;
        }
        highp vec3 l1 = texture(Source, texcoord + xx).xyz;
        highp vec3 l2 = texture(Source, texcoord - xx).xyz;
        highp float dy = 0.0;
        highp vec2 yy = vec2(0.0, params.OriginalSize.w);
        xx = vec2((params.OriginalSize.z / auto_rez) / params.speedup, 0.0);
        highp float _471;
        if (params.ntsc_phase < 1.5)
        {
            _471 = ((params.OriginalSize.x * auto_rez) > 300.0) ? 2.0 : 3.0;
        }
        else
        {
            _471 = (params.ntsc_phase > 2.5) ? 3.0 : 2.0;
        }
        highp float phase = _471;
        if (params.ntsc_phase > 3.5)
        {
            phase = 3.0;
        }
        highp float th = (phase < 2.5) ? 0.02500000037252902984619140625 : 0.0074999998323619365692138671875;
        highp float ca = texture(NPass1, (texcoord0 - xx) - xx).w;
        highp float c0 = texture(NPass1, texcoord0 - xx).w;
        highp float c1 = texture(NPass1, texcoord0).w;
        highp float c2 = texture(NPass1, texcoord0 + xx).w;
        highp float cb = texture(NPass1, (texcoord0 + xx) + xx).w;
        highp float param_1 = th;
        highp float param_2 = 0.0;
        highp float param_3 = min(abs(c1 - c0), abs(c2 - c1));
        highp float line0 = smothstep(param_1, param_2, param_3);
        highp float param_4 = th;
        highp float param_5 = 0.0;
        highp float param_6 = min(abs(ca - c0), abs(c2 - cb));
        highp float line1 = max(smothstep(param_4, param_5, param_6), line0);
        highp float param_7 = th;
        highp float param_8 = 0.0;
        highp float param_9 = min(abs(ca - c2), abs(c0 - cb));
        highp float line2 = max(smothstep(param_7, param_8, param_9), line1);
        highp float diffboost = 0.0;
        if (params.ntsc_fonts > 0.25499999523162841796875)
        {
            highp float b1 = texture(NPass1, texcoord0 - yy).w;
            highp float d1 = texture(NPass1, texcoord0 + yy).w;
            highp float d2 = texture(NPass1, (texcoord0 + xx) + yy).w;
            highp float maxdif = float((0.5 * (abs(c0 - c1) + abs(c1 - c2))) > (1.0 - params.ntsc_fonts));
            highp float param_10 = 0.100000001490116119384765625;
            highp float param_11 = 0.0;
            highp float param_12 = max(abs(c1 - b1), abs(c1 - d1));
            highp float linecb = smothstep(param_10, param_11, param_12);
            bool _654 = abs(c1 - b1) < 0.0500000007450580596923828125;
            bool _663;
            if (!_654)
            {
                _663 = abs(c2 - d2) < 0.0500000007450580596923828125;
            }
            else
            {
                _663 = _654;
            }
            linecb *= float(_663);
            highp float xdif1 = 0.0;
            highp float xdif2 = 0.0;
            highp float th_1 = 0.2150000035762786865234375;
            for (highp float i = 0.5; i < 10.5; i += 1.0)
            {
                highp float j = i + 1.0;
                ca = texture(Source, texcoord - (xx * i)).x;
                c0 = texture(Source, texcoord - (xx * j)).x;
                c2 = texture(Source, texcoord + (xx * i)).x;
                cb = texture(Source, texcoord + (xx * j)).x;
                xdif1 = max(abs(ca - c0) - th_1, xdif1);
                xdif2 = max(abs(cb - c2) - th_1, xdif2);
            }
            highp float param_13 = 0.0;
            highp float param_14 = 0.125;
            highp float param_15 = min(xdif1, xdif2);
            highp float linex = smothstep(param_13, param_14, param_15);
            diffboost = min((linex * linecb) * maxdif, 0.625);
        }
        highp vec3 ref = texture(Source, texcoord).xyz;
        highp vec2 orig = ref.yz;
        bool _759 = params.ntsc_rainbow1 > 0.5;
        bool _772;
        if (_759)
        {
            bool _763 = phase < 2.5;
            bool _771;
            if (!_763)
            {
                _771 = params.ntsc_phase == 5.0;
            }
            else
            {
                _771 = _763;
            }
            _772 = _771;
        }
        else
        {
            _772 = _759;
        }
        if (_772)
        {
            highp float ybool = 1.0;
            if ((params.ntsc_rainbow1 < 1.5) && (line0 != 0.0))
            {
                ybool = 0.0;
            }
            else
            {
                if ((params.ntsc_rainbow1 < 2.5) && (line2 != 0.0))
                {
                    ybool = 0.0;
                }
            }
            highp float line_no = floor(mod(params.OriginalSize.y * vTexCoord.y, 2.0));
            highp float frame_no = floor(mod(float(params.FrameCount), 2.0));
            highp float ii = abs(line_no - frame_no);
            dy = (ii * params.OriginalSize.w) * ybool;
            highp vec2 ref1 = texture(Source, texcoord - vec2(0.0, dy)).yz;
            highp vec2 ref2 = texture(Source, texcoord + vec2(0.0, dy)).yz;
            highp vec2 rdf1 = abs(orig - ref1);
            highp vec2 rdf2 = abs(orig - ref2);
            rdf1 /= max(rdf1 + rdf2, vec2(1.0000000116860974230803549289703e-07));
            highp vec2 _858 = mix(ref1, ref2, rdf1);
            ref.y = _858.x;
            ref.z = _858.y;
        }
        highp float lum1 = min(texture(NPass1, vTex - dx).w, texture(NPass1, vTex + dx).w);
        highp float lum2 = ref.x;
        highp vec3 l3 = abs(l1 - l2);
        highp float dif = max(max(max(l3.x, l3.y), max(l3.z, abs((l1.x * l1.x) - (l2.x * l2.x)))), diffboost);
        highp float dff = pow(dif, 0.125);
        highp float param_16 = 0.20000000298023223876953125;
        highp float param_17 = 0.100000001490116119384765625;
        highp float param_18 = abs(lum2 - lum1);
        highp float lc = smothstep(param_16, param_17, param_18) * dff;
        highp float param_19 = 0.0500000007450580596923828125 - (0.02999999932944774627685546875 * lc);
        highp float param_20 = 0.425000011920928955078125 - (0.375 * lc);
        highp float param_21 = dif;
        highp float tmp = smothstep(param_19, param_20, param_21);
        highp float tmp1 = pow((tmp + 0.100000001490116119384765625) / 1.10000002384185791015625, 0.25);
        highp float sweight = mix(tmp, tmp1, line0);
        highp float sweighr = mix(tmp, tmp1, line2);
        highp vec3 signal_1 = ref;
        highp float ntsc_sharp = abs(params.ntsc_sharp);
        if (ntsc_sharp > 0.25)
        {
            highp float mixer = sweight;
            if (params.ntsc_sharp > 0.25)
            {
                mixer = sweighr;
            }
            mixer *= (0.100000001490116119384765625 * ntsc_sharp);
            highp float lummix = mix(lum2, lum1, mixer);
            highp float lm1 = mix(lum2 * lum2, lum1 * lum1, mixer);
            lm1 = sqrt(lm1);
            highp float lm2 = mix(sqrt(lum2), sqrt(lum1), mixer);
            lm2 *= lm2;
            highp float k1 = abs(lummix - lm1) + 9.9999997473787516355514526367188e-06;
            highp float k2 = abs(lummix - lm2) + 9.9999997473787516355514526367188e-06;
            signal_1.x = min(((k2 * lm1) + (k1 * lm2)) / (k1 + k2), 1.0);
            signal_1.x = min(signal_1.x, max(params.ntsc_shape * signal_1.x, lum2));
        }
        if ((params.ntsc_charp + params.ntsc_charp3) > 0.25)
        {
            dx.x = (0.0625 * params.OriginalSize.z) / auto_rez;
            highp float texcoordx = (params.OriginalSize.x * (vTexCoord.x + dx.x)) - 0.5;
            highp float fpx = fract(texcoordx);
            texcoordx = (floor(texcoordx) + 0.5) * params.OriginalSize.z;
            highp float mixer_1 = sweight;
            if (params.ntsc_sharp > 0.25)
            {
                mixer_1 = sweighr;
            }
            highp float param_22 = 0.07500000298023223876953125;
            highp float param_23 = 0.125;
            highp float param_24 = max(l3.y, l3.z);
            highp float param_25 = 0.014999999664723873138427734375;
            highp float param_26 = 0.0274999998509883880615234375;
            highp float param_27 = dif;
            mixer_1 = mix(smothstep(param_22, param_23, param_24), smothstep(param_25, param_26, param_27), line2) * mixer_1;
            highp float _1107;
            if (phase < 2.5)
            {
                _1107 = params.ntsc_charp;
            }
            else
            {
                _1107 = params.ntsc_charp3;
            }
            mixer_1 *= (0.100000001490116119384765625 * _1107);
            texcoord = vec2(texcoordx, texcoord.y);
            highp vec3 param_28 = mix(texture(PrePass0, texcoord).xyz, texture(PrePass0, texcoord + (dx * 16.0)).xyz, vec3(clamp((1.5 * fpx) - 0.25, 0.0, 1.0)));
            highp vec3 orig_ch = rgb2yiq(param_28);
            highp vec3 _1145 = signal_1;
            highp vec2 _1151 = mix(_1145.yz, orig_ch.yz, vec2(mixer_1));
            signal_1.y = _1151.x;
            signal_1.z = _1151.y;
        }
        if ((params.RFNOISE1 + params.RFNOISE2) > 0.004999999888241291046142578125)
        {
            highp vec2 param_29 = vTexCoord;
            highp float param_30 = float(params.FrameCount);
            highp vec3 _1174 = Noise(param_29, param_30);
            highp vec3 ns = _1174;
            highp float Y = mix(0.375, 1.0, pow(signal_1.x, 0.20000000298023223876953125));
            signal_1.x = clamp(signal_1.x + (params.RFNOISE1 * ns.x), 0.0, 1.0);
            signal_1.y = clamp(signal_1.y + (((Y * params.RFNOISE2) * (0.324999988079071044921875 + (1.3250000476837158203125 * abs(signal_1.y)))) * ns.y), -0.60000002384185791015625, 0.60000002384185791015625);
            signal_1.z = clamp(signal_1.z + (((Y * params.RFNOISE2) * (0.324999988079071044921875 + (1.3250000476837158203125 * abs(signal_1.z)))) * ns.z), -0.5299999713897705078125, 0.5299999713897705078125);
        }
        signal_1.x = pow(signal_1.x, 1.0 / params.ntsc_gamma);
        highp vec3 param_31 = signal_1;
        signal_1 = clamp(yiq2rgb(param_31), vec3(0.0), vec3(1.0));
        bool _1246 = phase == 2.0;
        bool _1253;
        if (!_1246)
        {
            _1253 = params.ntsc_phase > 3.5;
        }
        else
        {
            _1253 = _1246;
        }
        sweighr = _1253 ? sweighr : 1.0;
        FragColor = vec4(signal_1, sweighr);
    }
}

