#version 300 es
precision highp float;
precision highp int;

const float _486[25] = float[](-1.2020303074677940458059310913086e-05, -2.21465597860515117645263671875e-05, -1.3155332453607115894556045532227e-05, -1.2020303074677940458059310913086e-05, -4.9980262701865285634994506835938e-05, -0.00011394287867005914449691772460938, -0.000122153083793818950653076171875, -5.6121398301911540329456329345703e-06, 0.00017052030307240784168243408203125, 0.00023720499302726238965988159179688, 0.00016964427777566015720367431640625, 0.00028569521964527666568756103515625, 0.000984598882496356964111328125, 0.002018733881413936614990234375, 0.00200232560746371746063232421875, -0.000909904949367046356201171875, -0.0070492587983608245849609375, -0.013223193585872650146484375, -0.012607249431312084197998046875, 0.002460922114551067352294921875, 0.035869129002094268798828125, 0.08401857316493988037109375, 0.1355669200420379638671875, 0.17526568472385406494140625, 0.1901813447475433349609375);
const float _517[25] = float[](-0.00013574105105362832546234130859375, -0.000568115734495222568511962890625, -0.001306056859903037548065185546875, -0.00231369934044778347015380859375, -0.00350569677539169788360595703125, -0.00474731065332889556884765625, -0.0058598020114004611968994140625, -0.006631140597164630889892578125, -0.00683148391544818878173828125, -0.006232350133359432220458984375, -0.0046279276721179485321044921875, -0.001856654300354421138763427734375, 0.00217899004928767681121826171875, 0.00749647803604602813720703125, 0.014022787101566791534423828125, 0.0215908624231815338134765625, 0.02994374372065067291259765625, 0.0387464463710784912109375, 0.0476049743592739105224609375, 0.0560911484062671661376953125, 0.0637713372707366943359375, 0.070236839354038238525390625, 0.07513330876827239990234375, 0.078186847269535064697265625, 0.07922442257404327392578125);

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp float linearize;
    highp float ntsc_scale;
    highp float ntsc_phase;
    highp float auto_res;
    highp float chroma_scale;
};

uniform UBO global;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 fetch_offset(highp float offset, highp vec2 one_x)
{
    highp vec3 yiq;
    yiq.x = texture(Source, vTexCoord + vec2(offset * one_x.x, 0.0)).x;
    highp vec2 _53 = texture(Source, vTexCoord + vec2(offset * one_x.y, 0.0)).yz;
    yiq.y = _53.x;
    yiq.z = _53.y;
    return yiq;
}

highp vec3 yiq2rgb(highp vec3 yiq)
{
    return yiq * mat3(vec3(1.0, 0.95599997043609619140625, 0.620999991893768310546875), vec3(1.0, -0.272000014781951904296875, -0.64740002155303955078125), vec3(1.0, -1.10599994659423828125, 1.70459997653961181640625));
}

void main()
{
    highp float res = global.ntsc_scale;
    highp float OriginalSize = global.OriginalSize.x;
    highp vec3 signal = vec3(0.0);
    highp float _101;
    if (global.ntsc_phase < 1.5)
    {
        _101 = (OriginalSize > 300.0) ? 2.0 : 3.0;
    }
    else
    {
        _101 = (global.ntsc_phase > 2.5) ? 3.0 : 2.0;
    }
    highp float phase = _101;
    highp float _120;
    if (phase > 2.5)
    {
        _120 = min(global.chroma_scale, 2.2000000476837158203125);
    }
    else
    {
        _120 = global.chroma_scale / 2.0;
    }
    highp float chroma_scale = _120;
    highp vec2 one_x = vec2(1.0, 1.0 / chroma_scale) * (global.SourceSize.z / res);
    if (phase < 2.5)
    {
        highp float param = -15.0;
        highp vec2 param_1 = one_x;
        highp float param_2 = 15.0;
        highp vec2 param_3 = one_x;
        highp vec3 sums = fetch_offset(param, param_1) + fetch_offset(param_2, param_3);
        signal += (sums * vec3(0.001343728625215590000152587890625, 0.00406084768474102020263671875, 0.00406084768474102020263671875));
        highp float param_4 = -14.0;
        highp vec2 param_5 = one_x;
        highp float param_6 = 14.0;
        highp vec2 param_7 = one_x;
        sums = fetch_offset(param_4, param_5) + fetch_offset(param_6, param_7);
        signal += (sums * vec3(0.0029423166997730731964111328125, 0.005785736255347728729248046875, 0.005785736255347728729248046875));
        highp float param_8 = -13.0;
        highp vec2 param_9 = one_x;
        highp float param_10 = 13.0;
        highp vec2 param_11 = one_x;
        sums = fetch_offset(param_8, param_9) + fetch_offset(param_10, param_11);
        signal += (sums * vec3(0.00399617664515972137451171875, 0.008044474758207798004150390625, 0.008044474758207798004150390625));
        highp float param_12 = -12.0;
        highp vec2 param_13 = one_x;
        highp float param_14 = 12.0;
        highp vec2 param_15 = one_x;
        sums = fetch_offset(param_12, param_13) + fetch_offset(param_14, param_15);
        signal += (sums * vec3(0.0030363262630999088287353515625, 0.010915254242718219757080078125, 0.010915254242718219757080078125));
        highp float param_16 = -11.0;
        highp vec2 param_17 = one_x;
        highp float param_18 = 11.0;
        highp vec2 param_19 = one_x;
        sums = fetch_offset(param_16, param_17) + fetch_offset(param_18, param_19);
        signal += (sums * vec3(-0.001105567323975265026092529296875, 0.0144533030688762664794921875, 0.0144533030688762664794921875));
        highp float param_20 = -10.0;
        highp vec2 param_21 = one_x;
        highp float param_22 = 10.0;
        highp vec2 param_23 = one_x;
        sums = fetch_offset(param_20, param_21) + fetch_offset(param_22, param_23);
        signal += (sums * vec3(-0.008399703539907932281494140625, 0.018676586449146270751953125, 0.018676586449146270751953125));
        highp float param_24 = -9.0;
        highp vec2 param_25 = one_x;
        highp float param_26 = 9.0;
        highp vec2 param_27 = one_x;
        sums = fetch_offset(param_24, param_25) + fetch_offset(param_26, param_27);
        signal += (sums * vec3(-0.016951538622379302978515625, 0.02355184592306613922119140625, 0.02355184592306613922119140625));
        highp float param_28 = -8.0;
        highp vec2 param_29 = one_x;
        highp float param_30 = 8.0;
        highp vec2 param_31 = one_x;
        sums = fetch_offset(param_28, param_29) + fetch_offset(param_30, param_31);
        signal += (sums * vec3(-0.0229874886572360992431640625, 0.028983414173126220703125, 0.028983414173126220703125));
        highp float param_32 = -7.0;
        highp vec2 param_33 = one_x;
        highp float param_34 = 7.0;
        highp vec2 param_35 = one_x;
        sums = fetch_offset(param_32, param_33) + fetch_offset(param_34, param_35);
        signal += (sums * vec3(-0.0217113010585308074951171875, 0.0348073728382587432861328125, 0.0348073728382587432861328125));
        highp float param_36 = -6.0;
        highp vec2 param_37 = one_x;
        highp float param_38 = 6.0;
        highp vec2 param_39 = one_x;
        sums = fetch_offset(param_36, param_37) + fetch_offset(param_38, param_39);
        signal += (sums * vec3(-0.008891512639820575714111328125, 0.0407934151589870452880859375, 0.0407934151589870452880859375));
        highp float param_40 = -5.0;
        highp vec2 param_41 = one_x;
        highp float param_42 = 5.0;
        highp vec2 param_43 = one_x;
        sums = fetch_offset(param_40, param_41) + fetch_offset(param_42, param_43);
        signal += (sums * vec3(0.017326988279819488525390625, 0.046655833721160888671875, 0.046655833721160888671875));
        highp float param_44 = -4.0;
        highp vec2 param_45 = one_x;
        highp float param_46 = 4.0;
        highp vec2 param_47 = one_x;
        sums = fetch_offset(param_44, param_45) + fetch_offset(param_46, param_47);
        signal += (sums * vec3(0.0550969056785106658935546875, 0.0520737655460834503173828125, 0.0520737655460834503173828125));
        highp float param_48 = -3.0;
        highp vec2 param_49 = one_x;
        highp float param_50 = 3.0;
        highp vec2 param_51 = one_x;
        sums = fetch_offset(param_48, param_49) + fetch_offset(param_50, param_51);
        signal += (sums * vec3(0.0986559092998504638671875, 0.0567190684378147125244140625, 0.0567190684378147125244140625));
        highp float param_52 = -2.0;
        highp vec2 param_53 = one_x;
        highp float param_54 = 2.0;
        highp vec2 param_55 = one_x;
        sums = fetch_offset(param_52, param_53) + fetch_offset(param_54, param_55);
        signal += (sums * vec3(0.1394872963428497314453125, 0.0602887570858001708984375, 0.0602887570858001708984375));
        highp float param_56 = -1.0;
        highp vec2 param_57 = one_x;
        highp float param_58 = 1.0;
        highp vec2 param_59 = one_x;
        sums = fetch_offset(param_56, param_57) + fetch_offset(param_58, param_59);
        signal += (sums * vec3(0.16859127581119537353515625, 0.0625375211238861083984375, 0.0625375211238861083984375));
        signal += (texture(Source, vTexCoord).xyz * vec3(0.17914037406444549560546875, 0.06330560147762298583984375, 0.06330560147762298583984375));
    }
    else
    {
        if (phase > 2.5)
        {
            for (int i = 0; i < 24; i++)
            {
                highp float offset = float(i);
                highp float param_60 = offset - 24.0;
                highp vec2 param_61 = one_x;
                highp float param_62 = 24.0 - offset;
                highp vec2 param_63 = one_x;
                highp vec3 sums_1 = fetch_offset(param_60, param_61) + fetch_offset(param_62, param_63);
                signal += (sums_1 * vec3(_486[i], _517[i], _517[i]));
            }
            signal += (texture(Source, vTexCoord).xyz * vec3(0.1901813447475433349609375, 0.07922442257404327392578125, 0.07922442257404327392578125));
        }
    }
    highp vec3 param_64 = signal;
    highp vec3 rgb = yiq2rgb(param_64);
    FragColor = vec4(rgb, 1.0);
    if (global.linearize < 0.5)
    {
        return;
    }
    else
    {
        FragColor = pow(FragColor, vec4(2.2000000476837158203125));
    }
}

