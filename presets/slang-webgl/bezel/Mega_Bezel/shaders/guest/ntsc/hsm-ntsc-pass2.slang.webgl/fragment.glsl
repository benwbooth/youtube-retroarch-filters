#version 300 es
precision highp float;
precision highp int;

const float _989[25] = float[](-1.2020000212942250072956085205078e-05, -2.2145999537315219640731811523438e-05, -1.315499957854626700282096862793e-05, -1.2020000212942250072956085205078e-05, -4.9979000323219224810600280761719e-05, -0.00011393999739084392786026000976562, -0.0001221499987877905368804931640625, -5.6120002227544318884611129760742e-06, 0.00017051599570550024509429931640625, 0.00023719899763818830251693725585938, 0.0001696399995125830173492431640625, 0.00028568800189532339572906494140625, 0.00098457396961748600006103515625, 0.00201868289150297641754150390625, 0.0020022750832140445709228515625, -0.0059098820202052593231201171875, -0.01204908080399036407470703125, -0.01822285912930965423583984375, -0.022606931626796722412109375, 0.00246085994876921176910400390625, 0.0358682237565517425537109375, 0.084016449749469757080078125, 0.13556349277496337890625, 0.17526127398014068603515625, 0.2201765477657318115234375);
const float _995[25] = float[](-0.00011884699779329821467399597167969, -0.00027130599482916295528411865234375, -0.00050264201126992702484130859375, -0.0009308329899795353412628173828125, -0.001451013027690351009368896484375, -0.00206474401056766510009765625, -0.00270043197087943553924560546875, -0.0032412759028375148773193359375, -0.0035249479115009307861328125, -0.0033502839505672454833984375, -0.00249172910116612911224365234375, -0.0007211489719338715076446533203125, 0.002164659090340137481689453125, 0.00631363503634929656982421875, 0.011789103038609027862548828125, 0.01854565925896167755126953125, 0.02641439624130725860595703125, 0.0351007096469402313232421875, 0.044196568429470062255859375, 0.05320720374584197998046875, 0.061590276658535003662109375, 0.068803600966930389404296875, 0.074356190860271453857421875, 0.077856563031673431396484375, 0.079052396118640899658203125);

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
    highp float ntsc_scale;
    highp float ntsc_phase;
    highp float auto_res;
    highp float ntsc_ring;
    highp float ntsc_cscale;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D PrePass0;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 fetch_offset(highp float offset, highp vec2 one_x)
{
    return vec3(texture(Source, vTexCoord + vec2(offset * one_x.x, 0.0)).x, texture(Source, vTexCoord + vec2(offset * one_x.y, 0.0)).yz);
}

highp vec3 rgb2yiq(highp vec3 col)
{
    return col * mat3(vec3(0.29890000820159912109375, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(0.595899999141693115234375, -0.2743999958038330078125, -0.3215999901294708251953125), vec3(0.21150000393390655517578125, -0.52289998531341552734375, 0.311399996280670166015625));
}

void main()
{
    highp float chroma_filter_2_phase[33] = float[](0.001384761999361217021942138671875, 0.00167831196449697017669677734375, 0.00202171504497528076171875, 0.00242056208662688732147216796875, 0.00288045988418161869049072265625, 0.0034068790264427661895751953125, 0.0040049850940704345703125, 0.0046794451773166656494140625, 0.005434217862784862518310546875, 0.006272331811487674713134765625, 0.0071956538595259189605712890625, 0.0082046650350093841552734375, 0.009298237971961498260498046875, 0.010473449714481830596923828125, 0.01172541268169879913330078125, 0.0130471549928188323974609375, 0.014429547823965549468994140625, 0.0158613063395023345947265625, 0.017329037189483642578125, 0.01881738193333148956298828125, 0.02030921913683414459228515625, 0.021785952150821685791015625, 0.02322785742580890655517578125, 0.02461449988186359405517578125, 0.02592520229518413543701171875, 0.02713954634964466094970703125, 0.02823789231479167938232421875, 0.02920190989971160888671875, 0.0300150811672210693359375, 0.030663169920444488525390625, 0.03113464079797267913818359375, 0.0314209945499897003173828125, 0.0315170325338840484619140625);
    highp float res = params.ntsc_scale;
    highp float OriginalSize = params.OriginalSize.x;
    highp vec2 one_x = (params.OriginalSize.zz * 0.25) / vec2(res);
    highp vec3 signal = vec3(0.0);
    highp float _145;
    if (params.ntsc_phase < 1.5)
    {
        _145 = (OriginalSize > 300.0) ? 2.0 : 3.0;
    }
    else
    {
        _145 = (params.ntsc_phase > 2.5) ? 3.0 : 2.0;
    }
    highp float phase = _145;
    if (params.ntsc_phase == 4.0)
    {
        phase = 2.0;
        chroma_filter_2_phase = float[](0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, -0.00011884699779329821467399597167969, -0.00027130599482916295528411865234375, -0.00050264201126992702484130859375, -0.0009308329899795353412628173828125, -0.001451013027690351009368896484375, -0.00206474401056766510009765625, -0.00270043197087943553924560546875, -0.0032412759028375148773193359375, -0.0035249479115009307861328125, -0.0033502839505672454833984375, -0.00249172910116612911224365234375, -0.0007211489719338715076446533203125, 0.002164659090340137481689453125, 0.00631363503634929656982421875, 0.011789103038609027862548828125, 0.01854565925896167755126953125, 0.02641439624130725860595703125, 0.0351007096469402313232421875, 0.044196568429470062255859375, 0.05320720374584197998046875, 0.061590276658535003662109375, 0.068803600966930389404296875, 0.074356190860271453857421875, 0.077856563031673431396484375, 0.079052396118640899658203125);
    }
    highp float cres = params.ntsc_cscale;
    bool _198 = phase == 3.0;
    bool _205;
    if (!_198)
    {
        _205 = params.ntsc_phase == 4.0;
    }
    else
    {
        _205 = _198;
    }
    if (_205)
    {
        cres = min(cres, 2.25);
    }
    one_x.y /= cres;
    if (phase < 2.5)
    {
        highp float param = -32.0;
        highp vec2 param_1 = one_x;
        highp float param_2 = 32.0;
        highp vec2 param_3 = one_x;
        highp vec3 sums = fetch_offset(param, param_1) + fetch_offset(param_2, param_3);
        signal += (sums * vec3(-0.0001748439972288906574249267578125, chroma_filter_2_phase[0], chroma_filter_2_phase[0]));
        highp float param_4 = -31.0;
        highp vec2 param_5 = one_x;
        highp float param_6 = 31.0;
        highp vec2 param_7 = one_x;
        sums = fetch_offset(param_4, param_5) + fetch_offset(param_6, param_7);
        signal += (sums * vec3(-0.0002058440004475414752960205078125, chroma_filter_2_phase[1], chroma_filter_2_phase[1]));
        highp float param_8 = -30.0;
        highp vec2 param_9 = one_x;
        highp float param_10 = 30.0;
        highp vec2 param_11 = one_x;
        sums = fetch_offset(param_8, param_9) + fetch_offset(param_10, param_11);
        signal += (sums * vec3(-0.0001494530006311833858489990234375, chroma_filter_2_phase[2], chroma_filter_2_phase[2]));
        highp float param_12 = -29.0;
        highp vec2 param_13 = one_x;
        highp float param_14 = 29.0;
        highp vec2 param_15 = one_x;
        sums = fetch_offset(param_12, param_13) + fetch_offset(param_14, param_15);
        signal += (sums * vec3(-5.16930012963712215423583984375e-05, chroma_filter_2_phase[3], chroma_filter_2_phase[3]));
        highp float param_16 = -28.0;
        highp vec2 param_17 = one_x;
        highp float param_18 = 28.0;
        highp vec2 param_19 = one_x;
        sums = fetch_offset(param_16, param_17) + fetch_offset(param_18, param_19);
        signal += (sums * vec3(0.0, chroma_filter_2_phase[4], chroma_filter_2_phase[4]));
        highp float param_20 = -27.0;
        highp vec2 param_21 = one_x;
        highp float param_22 = 27.0;
        highp vec2 param_23 = one_x;
        sums = fetch_offset(param_20, param_21) + fetch_offset(param_22, param_23);
        signal += (sums * vec3(-6.6171000071335583925247192382812e-05, chroma_filter_2_phase[5], chroma_filter_2_phase[5]));
        highp float param_24 = -26.0;
        highp vec2 param_25 = one_x;
        highp float param_26 = 26.0;
        highp vec2 param_27 = one_x;
        sums = fetch_offset(param_24, param_25) + fetch_offset(param_26, param_27);
        signal += (sums * vec3(-0.00024505800683982670307159423828125, chroma_filter_2_phase[6], chroma_filter_2_phase[6]));
        highp float param_28 = -25.0;
        highp vec2 param_29 = one_x;
        highp float param_30 = 25.0;
        highp vec2 param_31 = one_x;
        sums = fetch_offset(param_28, param_29) + fetch_offset(param_30, param_31);
        signal += (sums * vec3(-0.00043292800546623766422271728515625, chroma_filter_2_phase[7], chroma_filter_2_phase[7]));
        highp float param_32 = -24.0;
        highp vec2 param_33 = one_x;
        highp float param_34 = 24.0;
        highp vec2 param_35 = one_x;
        sums = fetch_offset(param_32, param_33) + fetch_offset(param_34, param_35);
        signal += (sums * vec3(-0.000472643994726240634918212890625, chroma_filter_2_phase[8], chroma_filter_2_phase[8]));
        highp float param_36 = -23.0;
        highp vec2 param_37 = one_x;
        highp float param_38 = 23.0;
        highp vec2 param_39 = one_x;
        sums = fetch_offset(param_36, param_37) + fetch_offset(param_38, param_39);
        signal += (sums * vec3(-0.00025223600096069276332855224609375, chroma_filter_2_phase[9], chroma_filter_2_phase[9]));
        highp float param_40 = -22.0;
        highp vec2 param_41 = one_x;
        highp float param_42 = 22.0;
        highp vec2 param_43 = one_x;
        sums = fetch_offset(param_40, param_41) + fetch_offset(param_42, param_43);
        signal += (sums * vec3(0.00019892900309059768915176391601562, chroma_filter_2_phase[10], chroma_filter_2_phase[10]));
        highp float param_44 = -21.0;
        highp vec2 param_45 = one_x;
        highp float param_46 = 21.0;
        highp vec2 param_47 = one_x;
        sums = fetch_offset(param_44, param_45) + fetch_offset(param_46, param_47);
        signal += (sums * vec3(0.0006870580255053937435150146484375, chroma_filter_2_phase[11], chroma_filter_2_phase[11]));
        highp float param_48 = -20.0;
        highp vec2 param_49 = one_x;
        highp float param_50 = 20.0;
        highp vec2 param_51 = one_x;
        sums = fetch_offset(param_48, param_49) + fetch_offset(param_50, param_51);
        signal += (sums * vec3(0.0009441120200790464878082275390625, chroma_filter_2_phase[12], chroma_filter_2_phase[12]));
        highp float param_52 = -19.0;
        highp vec2 param_53 = one_x;
        highp float param_54 = 19.0;
        highp vec2 param_55 = one_x;
        sums = fetch_offset(param_52, param_53) + fetch_offset(param_54, param_55);
        signal += (sums * vec3(0.000803467002697288990020751953125, chroma_filter_2_phase[13], chroma_filter_2_phase[13]));
        highp float param_56 = -18.0;
        highp vec2 param_57 = one_x;
        highp float param_58 = 18.0;
        highp vec2 param_59 = one_x;
        sums = fetch_offset(param_56, param_57) + fetch_offset(param_58, param_59);
        signal += (sums * vec3(0.00036319901118986308574676513671875, chroma_filter_2_phase[14], chroma_filter_2_phase[14]));
        highp float param_60 = -17.0;
        highp vec2 param_61 = one_x;
        highp float param_62 = 17.0;
        highp vec2 param_63 = one_x;
        sums = fetch_offset(param_60, param_61) + fetch_offset(param_62, param_63);
        signal += (sums * vec3(1.3421999938145745545625686645508e-05, chroma_filter_2_phase[15], chroma_filter_2_phase[15]));
        highp float param_64 = -16.0;
        highp vec2 param_65 = one_x;
        highp float param_66 = 16.0;
        highp vec2 param_67 = one_x;
        sums = fetch_offset(param_64, param_65) + fetch_offset(param_66, param_67);
        signal += (sums * vec3(0.0002534019877202808856964111328125, chroma_filter_2_phase[16], chroma_filter_2_phase[16]));
        highp float param_68 = -15.0;
        highp vec2 param_69 = one_x;
        highp float param_70 = 15.0;
        highp vec2 param_71 = one_x;
        sums = fetch_offset(param_68, param_69) + fetch_offset(param_70, param_71);
        signal += (sums * vec3(0.00133946095593273639678955078125, chroma_filter_2_phase[17], chroma_filter_2_phase[17]));
        highp float param_72 = -14.0;
        highp vec2 param_73 = one_x;
        highp float param_74 = 14.0;
        highp vec2 param_75 = one_x;
        sums = fetch_offset(param_72, param_73) + fetch_offset(param_74, param_75);
        signal += (sums * vec3(0.00293297204189002513885498046875, chroma_filter_2_phase[18], chroma_filter_2_phase[18]));
        highp float param_76 = -13.0;
        highp vec2 param_77 = one_x;
        highp float param_78 = 13.0;
        highp vec2 param_79 = one_x;
        sums = fetch_offset(param_76, param_77) + fetch_offset(param_78, param_79);
        signal += (sums * vec3(0.0039834850467741489410400390625, chroma_filter_2_phase[19], chroma_filter_2_phase[19]));
        highp float param_80 = -12.0;
        highp vec2 param_81 = one_x;
        highp float param_82 = 12.0;
        highp vec2 param_83 = one_x;
        sums = fetch_offset(param_80, param_81) + fetch_offset(param_82, param_83);
        signal += (sums * vec3(0.00302668311633169651031494140625, chroma_filter_2_phase[20], chroma_filter_2_phase[20]));
        highp float param_84 = -11.0;
        highp vec2 param_85 = one_x;
        highp float param_86 = 11.0;
        highp vec2 param_87 = one_x;
        sums = fetch_offset(param_84, param_85) + fetch_offset(param_86, param_87);
        signal += (sums * vec3(-0.001102056005038321018218994140625, chroma_filter_2_phase[21], chroma_filter_2_phase[21]));
        highp float param_88 = -10.0;
        highp vec2 param_89 = one_x;
        highp float param_90 = 10.0;
        highp vec2 param_91 = one_x;
        sums = fetch_offset(param_88, param_89) + fetch_offset(param_90, param_91);
        signal += (sums * vec3(-0.0083730258047580718994140625, chroma_filter_2_phase[22], chroma_filter_2_phase[22]));
        highp float param_92 = -9.0;
        highp vec2 param_93 = one_x;
        highp float param_94 = 9.0;
        highp vec2 param_95 = one_x;
        sums = fetch_offset(param_92, param_93) + fetch_offset(param_94, param_95);
        signal += (sums * vec3(-0.016897700726985931396484375, chroma_filter_2_phase[23], chroma_filter_2_phase[23]));
        highp float param_96 = -8.0;
        highp vec2 param_97 = one_x;
        highp float param_98 = 8.0;
        highp vec2 param_99 = one_x;
        sums = fetch_offset(param_96, param_97) + fetch_offset(param_98, param_99);
        signal += (sums * vec3(-0.0229144804179668426513671875, chroma_filter_2_phase[24], chroma_filter_2_phase[24]));
        highp float param_100 = -7.0;
        highp vec2 param_101 = one_x;
        highp float param_102 = 7.0;
        highp vec2 param_103 = one_x;
        sums = fetch_offset(param_100, param_101) + fetch_offset(param_102, param_103);
        signal += (sums * vec3(-0.02164234779775142669677734375, chroma_filter_2_phase[25], chroma_filter_2_phase[25]));
        highp float param_104 = -6.0;
        highp vec2 param_105 = one_x;
        highp float param_106 = 6.0;
        highp vec2 param_107 = one_x;
        sums = fetch_offset(param_104, param_105) + fetch_offset(param_106, param_107);
        signal += (sums * vec3(-0.028863273561000823974609375, chroma_filter_2_phase[26], chroma_filter_2_phase[26]));
        highp float param_108 = -5.0;
        highp vec2 param_109 = one_x;
        highp float param_110 = 5.0;
        highp vec2 param_111 = one_x;
        sums = fetch_offset(param_108, param_109) + fetch_offset(param_110, param_111);
        signal += (sums * vec3(0.0272719562053680419921875, chroma_filter_2_phase[27], chroma_filter_2_phase[27]));
        highp float param_112 = -4.0;
        highp vec2 param_113 = one_x;
        highp float param_114 = 4.0;
        highp vec2 param_115 = one_x;
        sums = fetch_offset(param_112, param_113) + fetch_offset(param_114, param_115);
        signal += (sums * vec3(0.0549219213426113128662109375, chroma_filter_2_phase[28], chroma_filter_2_phase[28]));
        highp float param_116 = -3.0;
        highp vec2 param_117 = one_x;
        highp float param_118 = 3.0;
        highp vec2 param_119 = one_x;
        sums = fetch_offset(param_116, param_117) + fetch_offset(param_118, param_119);
        signal += (sums * vec3(0.09834258258342742919921875, chroma_filter_2_phase[29], chroma_filter_2_phase[29]));
        highp float param_120 = -2.0;
        highp vec2 param_121 = one_x;
        highp float param_122 = 2.0;
        highp vec2 param_123 = one_x;
        sums = fetch_offset(param_120, param_121) + fetch_offset(param_122, param_123);
        signal += (sums * vec3(0.139044284820556640625, chroma_filter_2_phase[30], chroma_filter_2_phase[30]));
        highp float param_124 = -1.0;
        highp vec2 param_125 = one_x;
        highp float param_126 = 1.0;
        highp vec2 param_127 = one_x;
        sums = fetch_offset(param_124, param_125) + fetch_offset(param_126, param_127);
        signal += (sums * vec3(0.168055832386016845703125, chroma_filter_2_phase[31], chroma_filter_2_phase[31]));
        signal += (texture(Source, vTexCoord).xyz * vec3(0.1785714328289031982421875, chroma_filter_2_phase[32], chroma_filter_2_phase[32]));
    }
    else
    {
        if (phase > 2.5)
        {
            for (int i = 0; i < 24; i++)
            {
                highp float offset = float(i);
                highp float param_128 = offset - 24.0;
                highp vec2 param_129 = one_x;
                highp float param_130 = 24.0 - offset;
                highp vec2 param_131 = one_x;
                highp vec3 sums_1 = fetch_offset(param_128, param_129) + fetch_offset(param_130, param_131);
                signal += (sums_1 * vec3(_989[i], _995[i], _995[i]));
            }
            signal += (texture(Source, vTexCoord).xyz * vec3(0.2201765477657318115234375, 0.079052396118640899658203125, 0.079052396118640899658203125));
        }
    }
    if (params.ntsc_ring > 0.0500000007450580596923828125)
    {
        highp vec2 dx = vec2(params.OriginalSize.z / min(res, 1.0), 0.0);
        highp float a = texture(Source, vTexCoord - (dx * 1.5)).w;
        highp float b = texture(Source, vTexCoord - (dx * 0.5)).w;
        highp float c = texture(Source, vTexCoord + (dx * 1.5)).w;
        highp float d = texture(Source, vTexCoord + (dx * 0.5)).w;
        highp float e = texture(Source, vTexCoord).w;
        signal.x = mix(signal.x, clamp(signal.x, min(min(min(a, b), min(c, d)), e), max(max(max(a, b), max(c, d)), e)), params.ntsc_ring);
    }
    highp vec3 param_132 = texture(PrePass0, vTexCoord).xyz;
    highp vec3 orig = rgb2yiq(param_132);
    signal.x = clamp(signal.x, -1.0, 1.0);
    highp vec3 rgb = signal;
    FragColor = vec4(rgb, orig.x);
}

