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
    highp vec4 cunny_fast_nvl_inputSize;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D cunny_fast_nvl_input;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

ivec2 cunny_output_pixel(highp vec2 output_size)
{
    ivec2 size_i = ivec2(output_size);
    ivec2 pixel = ivec2(floor(gl_FragCoord.xy));
    return clamp(pixel, ivec2(0), size_i - ivec2(1));
}

ivec2 cunny_clamp_coord(ivec2 coord, highp vec2 texture_size)
{
    ivec2 size_i = ivec2(texture_size);
    return clamp(coord, ivec2(0), size_i - ivec2(1));
}

highp float cunny_fetch_luma(highp sampler2D tex, highp vec4 tex_size, ivec2 pos, ivec2 delta)
{
    ivec2 param = pos + delta;
    highp vec2 param_1 = tex_size.xy;
    highp vec3 rgb = texelFetch(tex, cunny_clamp_coord(param, param_1), 0).xyz;
    return dot(rgb, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
}

void main()
{
    highp vec2 param = params.OutputSize.xy;
    ivec2 output_pixel = cunny_output_pixel(param);
    ivec2 logical_size = max((ivec2(params.OutputSize.xy) / ivec2(3, 1)), ivec2(1));
    ivec2 tile = min((output_pixel / logical_size), ivec2(2, 0));
    int phase_index = (tile.y * 3) + tile.x;
    ivec2 pos = output_pixel - (tile * logical_size);
    highp vec4 result = vec4(0.0);
    highp float s0_0_0;
    highp float s0_0_1;
    highp float s0_0_2;
    highp float s0_1_0;
    highp float s0_1_1;
    highp float s0_1_2;
    highp float s0_2_0;
    highp float s0_2_1;
    highp float s0_2_2;
    if (phase_index == 0)
    {
        highp vec4 param_1 = params.cunny_fast_nvl_inputSize;
        ivec2 param_2 = pos;
        ivec2 param_3 = ivec2(-1);
        s0_0_0 = cunny_fetch_luma(cunny_fast_nvl_input, param_1, param_2, param_3);
        highp vec4 param_4 = params.cunny_fast_nvl_inputSize;
        ivec2 param_5 = pos;
        ivec2 param_6 = ivec2(0, -1);
        s0_0_1 = cunny_fetch_luma(cunny_fast_nvl_input, param_4, param_5, param_6);
        highp vec4 param_7 = params.cunny_fast_nvl_inputSize;
        ivec2 param_8 = pos;
        ivec2 param_9 = ivec2(1, -1);
        s0_0_2 = cunny_fetch_luma(cunny_fast_nvl_input, param_7, param_8, param_9);
        highp vec4 param_10 = params.cunny_fast_nvl_inputSize;
        ivec2 param_11 = pos;
        ivec2 param_12 = ivec2(-1, 0);
        s0_1_0 = cunny_fetch_luma(cunny_fast_nvl_input, param_10, param_11, param_12);
        highp vec4 param_13 = params.cunny_fast_nvl_inputSize;
        ivec2 param_14 = pos;
        ivec2 param_15 = ivec2(0);
        s0_1_1 = cunny_fetch_luma(cunny_fast_nvl_input, param_13, param_14, param_15);
        highp vec4 param_16 = params.cunny_fast_nvl_inputSize;
        ivec2 param_17 = pos;
        ivec2 param_18 = ivec2(1, 0);
        s0_1_2 = cunny_fetch_luma(cunny_fast_nvl_input, param_16, param_17, param_18);
        highp vec4 param_19 = params.cunny_fast_nvl_inputSize;
        ivec2 param_20 = pos;
        ivec2 param_21 = ivec2(-1, 1);
        s0_2_0 = cunny_fetch_luma(cunny_fast_nvl_input, param_19, param_20, param_21);
        highp vec4 param_22 = params.cunny_fast_nvl_inputSize;
        ivec2 param_23 = pos;
        ivec2 param_24 = ivec2(0, 1);
        s0_2_1 = cunny_fetch_luma(cunny_fast_nvl_input, param_22, param_23, param_24);
        highp vec4 param_25 = params.cunny_fast_nvl_inputSize;
        ivec2 param_26 = pos;
        ivec2 param_27 = ivec2(1);
        s0_2_2 = cunny_fetch_luma(cunny_fast_nvl_input, param_25, param_26, param_27);
        result += (vec4(0.06092999875545501708984375, 0.001179000013507902622222900390625, 0.01806000061333179473876953125, -0.069920003414154052734375) * s0_0_0);
        result += (vec4(0.3691000044345855712890625, -0.08519999682903289794921875, 0.20360000431537628173828125, 0.073490001261234283447265625) * s0_0_1);
        result += (vec4(0.015230000019073486328125, 0.090939998626708984375, -0.0277800001204013824462890625, -0.0068609998561441898345947265625) * s0_0_2);
        result += (vec4(-0.075439997017383575439453125, 0.012980000115931034088134765625, -0.03756999969482421875, 0.30959999561309814453125) * s0_1_0);
        result += (vec4(-0.297800004482269287109375, -0.56449997425079345703125, -0.00995600037276744842529296875, -0.250999987125396728515625) * s0_1_1);
        result += (vec4(0.02889000065624713897705078125, 0.599500000476837158203125, 0.07107000052928924560546875, -0.0136200003325939178466796875) * s0_1_2);
        result += (vec4(-0.0039249998517334461212158203125, -0.0114799998700618743896484375, -0.0225300006568431854248046875, -0.010049999691545963287353515625) * s0_2_0);
        result += (vec4(0.015289999544620513916015625, 0.66809999942779541015625, 0.0309399999678134918212890625, 0.0511099994182586669921875) * s0_2_1);
        result += (vec4(0.00277199991978704929351806640625, -0.70899999141693115234375, -0.0458200015127658843994140625, 0.01679000072181224822998046875) * s0_2_2);
        result += vec4(0.000382700003683567047119140625, -0.00223800004459917545318603515625, 0.02435999922454357147216796875, 0.010300000198185443878173828125);
        result = max(result, vec4(0.0));
    }
    else
    {
        if (phase_index == 1)
        {
            highp vec4 param_28 = params.cunny_fast_nvl_inputSize;
            ivec2 param_29 = pos;
            ivec2 param_30 = ivec2(-1);
            s0_0_0 = cunny_fetch_luma(cunny_fast_nvl_input, param_28, param_29, param_30);
            highp vec4 param_31 = params.cunny_fast_nvl_inputSize;
            ivec2 param_32 = pos;
            ivec2 param_33 = ivec2(0, -1);
            s0_0_1 = cunny_fetch_luma(cunny_fast_nvl_input, param_31, param_32, param_33);
            highp vec4 param_34 = params.cunny_fast_nvl_inputSize;
            ivec2 param_35 = pos;
            ivec2 param_36 = ivec2(1, -1);
            s0_0_2 = cunny_fetch_luma(cunny_fast_nvl_input, param_34, param_35, param_36);
            highp vec4 param_37 = params.cunny_fast_nvl_inputSize;
            ivec2 param_38 = pos;
            ivec2 param_39 = ivec2(-1, 0);
            s0_1_0 = cunny_fetch_luma(cunny_fast_nvl_input, param_37, param_38, param_39);
            highp vec4 param_40 = params.cunny_fast_nvl_inputSize;
            ivec2 param_41 = pos;
            ivec2 param_42 = ivec2(0);
            s0_1_1 = cunny_fetch_luma(cunny_fast_nvl_input, param_40, param_41, param_42);
            highp vec4 param_43 = params.cunny_fast_nvl_inputSize;
            ivec2 param_44 = pos;
            ivec2 param_45 = ivec2(1, 0);
            s0_1_2 = cunny_fetch_luma(cunny_fast_nvl_input, param_43, param_44, param_45);
            highp vec4 param_46 = params.cunny_fast_nvl_inputSize;
            ivec2 param_47 = pos;
            ivec2 param_48 = ivec2(-1, 1);
            s0_2_0 = cunny_fetch_luma(cunny_fast_nvl_input, param_46, param_47, param_48);
            highp vec4 param_49 = params.cunny_fast_nvl_inputSize;
            ivec2 param_50 = pos;
            ivec2 param_51 = ivec2(0, 1);
            s0_2_1 = cunny_fetch_luma(cunny_fast_nvl_input, param_49, param_50, param_51);
            highp vec4 param_52 = params.cunny_fast_nvl_inputSize;
            ivec2 param_53 = pos;
            ivec2 param_54 = ivec2(1);
            s0_2_2 = cunny_fetch_luma(cunny_fast_nvl_input, param_52, param_53, param_54);
            result += (vec4(0.0030149999074637889862060546875, -0.0042240000329911708831787109375, -0.0218000002205371856689453125, -0.0264299996197223663330078125) * s0_0_0);
            result += (vec4(-0.01157999970018863677978515625, 0.014069999568164348602294921875, 0.02771000005304813385009765625, 0.072729997336864471435546875) * s0_0_1);
            result += (vec4(0.004242000170052051544189453125, -0.0045630000531673431396484375, 0.0232699997723102569580078125, -0.0277200005948543548583984375) * s0_0_2);
            result += (vec4(-0.010400000028312206268310546875, 0.002754000015556812286376953125, 0.1168999969959259033203125, 0.009726000018417835235595703125) * s0_1_0);
            result += (vec4(-0.83399999141693115234375, -0.82400000095367431640625, -0.552699983119964599609375, -0.16869999468326568603515625) * s0_1_1);
            result += (vec4(-0.01515999995172023773193359375, 0.81449997425079345703125, 0.3788000047206878662109375, -0.02730000019073486328125) * s0_1_2);
            result += (vec4(0.009479999542236328125, -0.00240799994207918643951416015625, -0.02714999951422214508056640625, -0.022280000150203704833984375) * s0_2_0);
            result += (vec4(0.843100011348724365234375, -0.00219899998046457767486572265625, 0.0406499989330768585205078125, 0.23819999396800994873046875) * s0_2_1);
            result += (vec4(0.00994499959051609039306640625, 0.0059210001491010189056396484375, 0.0004049999988637864589691162109375, 0.2319000065326690673828125) * s0_2_2);
            result += vec4(0.00022050000552553683519363403320312, -5.5569998949067667126655578613281e-05, 0.03012000024318695068359375, 0.01121000014245510101318359375);
            result = max(result, vec4(0.0));
        }
        else
        {
            if (phase_index == 2)
            {
                highp vec4 param_55 = params.cunny_fast_nvl_inputSize;
                ivec2 param_56 = pos;
                ivec2 param_57 = ivec2(-1);
                s0_0_0 = cunny_fetch_luma(cunny_fast_nvl_input, param_55, param_56, param_57);
                highp vec4 param_58 = params.cunny_fast_nvl_inputSize;
                ivec2 param_59 = pos;
                ivec2 param_60 = ivec2(0, -1);
                s0_0_1 = cunny_fetch_luma(cunny_fast_nvl_input, param_58, param_59, param_60);
                highp vec4 param_61 = params.cunny_fast_nvl_inputSize;
                ivec2 param_62 = pos;
                ivec2 param_63 = ivec2(1, -1);
                s0_0_2 = cunny_fetch_luma(cunny_fast_nvl_input, param_61, param_62, param_63);
                highp vec4 param_64 = params.cunny_fast_nvl_inputSize;
                ivec2 param_65 = pos;
                ivec2 param_66 = ivec2(-1, 0);
                s0_1_0 = cunny_fetch_luma(cunny_fast_nvl_input, param_64, param_65, param_66);
                highp vec4 param_67 = params.cunny_fast_nvl_inputSize;
                ivec2 param_68 = pos;
                ivec2 param_69 = ivec2(0);
                s0_1_1 = cunny_fetch_luma(cunny_fast_nvl_input, param_67, param_68, param_69);
                highp vec4 param_70 = params.cunny_fast_nvl_inputSize;
                ivec2 param_71 = pos;
                ivec2 param_72 = ivec2(1, 0);
                s0_1_2 = cunny_fetch_luma(cunny_fast_nvl_input, param_70, param_71, param_72);
                highp vec4 param_73 = params.cunny_fast_nvl_inputSize;
                ivec2 param_74 = pos;
                ivec2 param_75 = ivec2(-1, 1);
                s0_2_0 = cunny_fetch_luma(cunny_fast_nvl_input, param_73, param_74, param_75);
                highp vec4 param_76 = params.cunny_fast_nvl_inputSize;
                ivec2 param_77 = pos;
                ivec2 param_78 = ivec2(0, 1);
                s0_2_1 = cunny_fetch_luma(cunny_fast_nvl_input, param_76, param_77, param_78);
                highp vec4 param_79 = params.cunny_fast_nvl_inputSize;
                ivec2 param_80 = pos;
                ivec2 param_81 = ivec2(1);
                s0_2_2 = cunny_fetch_luma(cunny_fast_nvl_input, param_79, param_80, param_81);
                result += (vec4(0.015399999916553497314453125, 0.010999999940395355224609375, 0.063600003719329833984375, 0.4462999999523162841796875) * s0_0_0);
                result += (vec4(-0.00873699970543384552001953125, -0.11349999904632568359375, -0.0008098999969661235809326171875, -0.3524999916553497314453125) * s0_0_1);
                result += (vec4(-0.01013999991118907928466796875, -0.0100699998438358306884765625, -0.054559998214244842529296875, -0.118900001049041748046875) * s0_0_2);
                result += (vec4(0.738099992275238037109375, -0.154799997806549072265625, 0.22849999368190765380859375, -0.425199985504150390625) * s0_1_0);
                result += (vec4(-0.74409997463226318359375, 0.561100006103515625, 0.4397999942302703857421875, 0.565599977970123291015625) * s0_1_1);
                result += (vec4(0.0106300003826618194580078125, 0.00351599999703466892242431640625, 0.0363500006496906280517578125, -0.1155000030994415283203125) * s0_1_2);
                result += (vec4(-0.010370000265538692474365234375, -0.02452000044286251068115234375, -0.3012000024318695068359375, -0.16740000247955322265625) * s0_2_0);
                result += (vec4(0.012570000253617763519287109375, -0.07064999639987945556640625, -0.487699985504150390625, -0.089290000498294830322265625) * s0_2_1);
                result += (vec4(-0.0053539997898042201995849609375, -0.065930001437664031982421875, 0.0695900022983551025390625, 0.25360000133514404296875) * s0_2_2);
                result += vec4(-0.00013990000297781080007553100585938, 0.001294999965466558933258056640625, -0.0005445000133477151393890380859375, -0.000890300027094781398773193359375);
                result = max(result, vec4(0.0));
            }
        }
    }
    FragColor = result;
}

