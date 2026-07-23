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
    highp vec4 cunny_veryfast_nvl_inputSize;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D cunny_veryfast_nvl_input;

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
    ivec2 logical_size = max((ivec2(params.OutputSize.xy) / ivec2(2, 1)), ivec2(1));
    ivec2 tile = min((output_pixel / logical_size), ivec2(1, 0));
    int phase_index = (tile.y * 2) + tile.x;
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
        highp vec4 param_1 = params.cunny_veryfast_nvl_inputSize;
        ivec2 param_2 = pos;
        ivec2 param_3 = ivec2(-1);
        s0_0_0 = cunny_fetch_luma(cunny_veryfast_nvl_input, param_1, param_2, param_3);
        highp vec4 param_4 = params.cunny_veryfast_nvl_inputSize;
        ivec2 param_5 = pos;
        ivec2 param_6 = ivec2(0, -1);
        s0_0_1 = cunny_fetch_luma(cunny_veryfast_nvl_input, param_4, param_5, param_6);
        highp vec4 param_7 = params.cunny_veryfast_nvl_inputSize;
        ivec2 param_8 = pos;
        ivec2 param_9 = ivec2(1, -1);
        s0_0_2 = cunny_fetch_luma(cunny_veryfast_nvl_input, param_7, param_8, param_9);
        highp vec4 param_10 = params.cunny_veryfast_nvl_inputSize;
        ivec2 param_11 = pos;
        ivec2 param_12 = ivec2(-1, 0);
        s0_1_0 = cunny_fetch_luma(cunny_veryfast_nvl_input, param_10, param_11, param_12);
        highp vec4 param_13 = params.cunny_veryfast_nvl_inputSize;
        ivec2 param_14 = pos;
        ivec2 param_15 = ivec2(0);
        s0_1_1 = cunny_fetch_luma(cunny_veryfast_nvl_input, param_13, param_14, param_15);
        highp vec4 param_16 = params.cunny_veryfast_nvl_inputSize;
        ivec2 param_17 = pos;
        ivec2 param_18 = ivec2(1, 0);
        s0_1_2 = cunny_fetch_luma(cunny_veryfast_nvl_input, param_16, param_17, param_18);
        highp vec4 param_19 = params.cunny_veryfast_nvl_inputSize;
        ivec2 param_20 = pos;
        ivec2 param_21 = ivec2(-1, 1);
        s0_2_0 = cunny_fetch_luma(cunny_veryfast_nvl_input, param_19, param_20, param_21);
        highp vec4 param_22 = params.cunny_veryfast_nvl_inputSize;
        ivec2 param_23 = pos;
        ivec2 param_24 = ivec2(0, 1);
        s0_2_1 = cunny_fetch_luma(cunny_veryfast_nvl_input, param_22, param_23, param_24);
        highp vec4 param_25 = params.cunny_veryfast_nvl_inputSize;
        ivec2 param_26 = pos;
        ivec2 param_27 = ivec2(1);
        s0_2_2 = cunny_fetch_luma(cunny_veryfast_nvl_input, param_25, param_26, param_27);
        result += (vec4(-0.068879999220371246337890625) * s0_0_0);
        result += (vec4(-0.15489999949932098388671875) * s0_0_1);
        result += (vec4(-0.1107999980449676513671875) * s0_0_2);
        result += (vec4(-0.1392000019550323486328125) * s0_1_0);
        result += (vec4(-0.0532799996435642242431640625, -0.052799999713897705078125, -0.0532799996435642242431640625, -0.0530500002205371856689453125) * s0_1_1);
        result += (vec4(-0.064130000770092010498046875, -0.064039997756481170654296875, -0.064130000770092010498046875, -0.064130000770092010498046875) * s0_1_2);
        result += (vec4(-0.15629999339580535888671875) * s0_2_0);
        result += (vec4(-0.07254000008106231689453125) * s0_2_1);
        result += (vec4(-0.0467900000512599945068359375, -0.047200001776218414306640625, -0.0467900000512599945068359375, -0.0472499988973140716552734375) * s0_2_2);
        result += vec4(-0.0006993000279180705547332763671875, -0.00023429999419022351503372192382812, -0.0006993000279180705547332763671875, -0.00034749999758787453174591064453125);
        result = max(result, vec4(0.0));
    }
    else
    {
        if (phase_index == 1)
        {
            highp vec4 param_28 = params.cunny_veryfast_nvl_inputSize;
            ivec2 param_29 = pos;
            ivec2 param_30 = ivec2(-1);
            s0_0_0 = cunny_fetch_luma(cunny_veryfast_nvl_input, param_28, param_29, param_30);
            highp vec4 param_31 = params.cunny_veryfast_nvl_inputSize;
            ivec2 param_32 = pos;
            ivec2 param_33 = ivec2(0, -1);
            s0_0_1 = cunny_fetch_luma(cunny_veryfast_nvl_input, param_31, param_32, param_33);
            highp vec4 param_34 = params.cunny_veryfast_nvl_inputSize;
            ivec2 param_35 = pos;
            ivec2 param_36 = ivec2(1, -1);
            s0_0_2 = cunny_fetch_luma(cunny_veryfast_nvl_input, param_34, param_35, param_36);
            highp vec4 param_37 = params.cunny_veryfast_nvl_inputSize;
            ivec2 param_38 = pos;
            ivec2 param_39 = ivec2(-1, 0);
            s0_1_0 = cunny_fetch_luma(cunny_veryfast_nvl_input, param_37, param_38, param_39);
            highp vec4 param_40 = params.cunny_veryfast_nvl_inputSize;
            ivec2 param_41 = pos;
            ivec2 param_42 = ivec2(0);
            s0_1_1 = cunny_fetch_luma(cunny_veryfast_nvl_input, param_40, param_41, param_42);
            highp vec4 param_43 = params.cunny_veryfast_nvl_inputSize;
            ivec2 param_44 = pos;
            ivec2 param_45 = ivec2(1, 0);
            s0_1_2 = cunny_fetch_luma(cunny_veryfast_nvl_input, param_43, param_44, param_45);
            highp vec4 param_46 = params.cunny_veryfast_nvl_inputSize;
            ivec2 param_47 = pos;
            ivec2 param_48 = ivec2(-1, 1);
            s0_2_0 = cunny_fetch_luma(cunny_veryfast_nvl_input, param_46, param_47, param_48);
            highp vec4 param_49 = params.cunny_veryfast_nvl_inputSize;
            ivec2 param_50 = pos;
            ivec2 param_51 = ivec2(0, 1);
            s0_2_1 = cunny_fetch_luma(cunny_veryfast_nvl_input, param_49, param_50, param_51);
            highp vec4 param_52 = params.cunny_veryfast_nvl_inputSize;
            ivec2 param_53 = pos;
            ivec2 param_54 = ivec2(1);
            s0_2_2 = cunny_fetch_luma(cunny_veryfast_nvl_input, param_52, param_53, param_54);
            result += (vec4(0.18510000407695770263671875, -0.0048710000701248645782470703125, -0.03070000000298023223876953125, 0.011009999550879001617431640625) * s0_0_0);
            result += (vec4(0.0766099989414215087890625, -0.0606000013649463653564453125, -0.936399996280670166015625, -0.12939999997615814208984375) * s0_0_1);
            result += (vec4(0.12139999866485595703125, 0.92229998111724853515625, 0.865199983119964599609375, 0.624700009822845458984375) * s0_0_2);
            result += (vec4(0.31540000438690185546875, -0.0060009998269379138946533203125, 0.0277200005948543548583984375, -0.001978999935090541839599609375) * s0_1_0);
            result += (vec4(-0.580099999904632568359375, 0.07592000067234039306640625, 0.1240999996662139892578125, -0.012419999577105045318603515625) * s0_1_1);
            result += (vec4(-0.162699997425079345703125, -0.9042999744415283203125, -0.0547499991953372955322265625, -0.16050000488758087158203125) * s0_1_2);
            result += (vec4(0.053939998149871826171875, 0.010750000365078449249267578125, -0.00810999982059001922607421875, 0.00713399983942508697509765625) * s0_2_0);
            result += (vec4(0.18420000374317169189453125, -0.0193199999630451202392578125, -0.005528000183403491973876953125, -0.034230001270771026611328125) * s0_2_1);
            result += (vec4(0.0203300006687641143798828125, -0.01645000092685222625732421875, 0.0167200006544589996337890625, 0.02765000052750110626220703125) * s0_2_2);
            result += vec4(0.0035000001080334186553955078125, 0.00026359999901615083217620849609375, 0.00038640000275336205959320068359375, 0.0046799997799098491668701171875);
            result = max(result, vec4(0.0));
        }
    }
    FragColor = result;
}

