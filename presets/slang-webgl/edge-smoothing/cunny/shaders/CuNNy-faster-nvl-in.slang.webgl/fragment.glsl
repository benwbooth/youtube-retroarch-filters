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
    highp vec4 cunny_faster_nvl_inputSize;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D cunny_faster_nvl_input;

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
        highp vec4 param_1 = params.cunny_faster_nvl_inputSize;
        ivec2 param_2 = pos;
        ivec2 param_3 = ivec2(-1);
        s0_0_0 = cunny_fetch_luma(cunny_faster_nvl_input, param_1, param_2, param_3);
        highp vec4 param_4 = params.cunny_faster_nvl_inputSize;
        ivec2 param_5 = pos;
        ivec2 param_6 = ivec2(0, -1);
        s0_0_1 = cunny_fetch_luma(cunny_faster_nvl_input, param_4, param_5, param_6);
        highp vec4 param_7 = params.cunny_faster_nvl_inputSize;
        ivec2 param_8 = pos;
        ivec2 param_9 = ivec2(1, -1);
        s0_0_2 = cunny_fetch_luma(cunny_faster_nvl_input, param_7, param_8, param_9);
        highp vec4 param_10 = params.cunny_faster_nvl_inputSize;
        ivec2 param_11 = pos;
        ivec2 param_12 = ivec2(-1, 0);
        s0_1_0 = cunny_fetch_luma(cunny_faster_nvl_input, param_10, param_11, param_12);
        highp vec4 param_13 = params.cunny_faster_nvl_inputSize;
        ivec2 param_14 = pos;
        ivec2 param_15 = ivec2(0);
        s0_1_1 = cunny_fetch_luma(cunny_faster_nvl_input, param_13, param_14, param_15);
        highp vec4 param_16 = params.cunny_faster_nvl_inputSize;
        ivec2 param_17 = pos;
        ivec2 param_18 = ivec2(1, 0);
        s0_1_2 = cunny_fetch_luma(cunny_faster_nvl_input, param_16, param_17, param_18);
        highp vec4 param_19 = params.cunny_faster_nvl_inputSize;
        ivec2 param_20 = pos;
        ivec2 param_21 = ivec2(-1, 1);
        s0_2_0 = cunny_fetch_luma(cunny_faster_nvl_input, param_19, param_20, param_21);
        highp vec4 param_22 = params.cunny_faster_nvl_inputSize;
        ivec2 param_23 = pos;
        ivec2 param_24 = ivec2(0, 1);
        s0_2_1 = cunny_fetch_luma(cunny_faster_nvl_input, param_22, param_23, param_24);
        highp vec4 param_25 = params.cunny_faster_nvl_inputSize;
        ivec2 param_26 = pos;
        ivec2 param_27 = ivec2(1);
        s0_2_2 = cunny_fetch_luma(cunny_faster_nvl_input, param_25, param_26, param_27);
        result += (vec4(0.13529999554157257080078125, 0.01984000019729137420654296875, 0.012109999544918537139892578125, 0.759800016880035400390625) * s0_0_0);
        result += (vec4(-0.3271000087261199951171875, 0.01228000037372112274169921875, -0.794900000095367431640625, -0.77670001983642578125) * s0_0_1);
        result += (vec4(0.0219100005924701690673828125, 0.00550800003111362457275390625, 0.00320999999530613422393798828125, 0.0124399997293949127197265625) * s0_0_2);
        result += (vec4(-0.076420001685619354248046875, -0.02865000069141387939453125, -0.005193999968469142913818359375, 0.014759999699890613555908203125) * s0_1_0);
        result += (vec4(0.736800014972686767578125, -0.0390399992465972900390625, 0.791999995708465576171875, 0.0142400003969669342041015625) * s0_1_1);
        result += (vec4(-0.0054540000855922698974609375, -0.01669000089168548583984375, -0.0047880001366138458251953125, -0.021040000021457672119140625) * s0_1_2);
        result += (vec4(-0.0023449999280273914337158203125, -0.17049999535083770751953125, -0.0051460000686347484588623046875, -0.00392800010740756988525390625) * s0_2_0);
        result += (vec4(-0.0544900000095367431640625, 0.4110000133514404296875, 0.0060279997996985912322998046875, 0.00167599995620548725128173828125) * s0_2_1);
        result += (vec4(0.0002678000018931925296783447265625, 0.01964999921619892120361328125, -0.002195999957621097564697265625, -0.0005236999713815748691558837890625) * s0_2_2);
        result += vec4(0.00973699986934661865234375, 0.00033760000951588153839111328125, -6.982000195421278476715087890625e-05, 0.00010650000331224873661994934082031);
        result = max(result, vec4(0.0));
    }
    else
    {
        if (phase_index == 1)
        {
            highp vec4 param_28 = params.cunny_faster_nvl_inputSize;
            ivec2 param_29 = pos;
            ivec2 param_30 = ivec2(-1);
            s0_0_0 = cunny_fetch_luma(cunny_faster_nvl_input, param_28, param_29, param_30);
            highp vec4 param_31 = params.cunny_faster_nvl_inputSize;
            ivec2 param_32 = pos;
            ivec2 param_33 = ivec2(0, -1);
            s0_0_1 = cunny_fetch_luma(cunny_faster_nvl_input, param_31, param_32, param_33);
            highp vec4 param_34 = params.cunny_faster_nvl_inputSize;
            ivec2 param_35 = pos;
            ivec2 param_36 = ivec2(1, -1);
            s0_0_2 = cunny_fetch_luma(cunny_faster_nvl_input, param_34, param_35, param_36);
            highp vec4 param_37 = params.cunny_faster_nvl_inputSize;
            ivec2 param_38 = pos;
            ivec2 param_39 = ivec2(-1, 0);
            s0_1_0 = cunny_fetch_luma(cunny_faster_nvl_input, param_37, param_38, param_39);
            highp vec4 param_40 = params.cunny_faster_nvl_inputSize;
            ivec2 param_41 = pos;
            ivec2 param_42 = ivec2(0);
            s0_1_1 = cunny_fetch_luma(cunny_faster_nvl_input, param_40, param_41, param_42);
            highp vec4 param_43 = params.cunny_faster_nvl_inputSize;
            ivec2 param_44 = pos;
            ivec2 param_45 = ivec2(1, 0);
            s0_1_2 = cunny_fetch_luma(cunny_faster_nvl_input, param_43, param_44, param_45);
            highp vec4 param_46 = params.cunny_faster_nvl_inputSize;
            ivec2 param_47 = pos;
            ivec2 param_48 = ivec2(-1, 1);
            s0_2_0 = cunny_fetch_luma(cunny_faster_nvl_input, param_46, param_47, param_48);
            highp vec4 param_49 = params.cunny_faster_nvl_inputSize;
            ivec2 param_50 = pos;
            ivec2 param_51 = ivec2(0, 1);
            s0_2_1 = cunny_fetch_luma(cunny_faster_nvl_input, param_49, param_50, param_51);
            highp vec4 param_52 = params.cunny_faster_nvl_inputSize;
            ivec2 param_53 = pos;
            ivec2 param_54 = ivec2(1);
            s0_2_2 = cunny_fetch_luma(cunny_faster_nvl_input, param_52, param_53, param_54);
            result += (vec4(-0.01651999913156032562255859375, 0.01961999945342540740966796875, 0.30379998683929443359375, -0.0267699994146823883056640625) * s0_0_0);
            result += (vec4(-0.0019229999743402004241943359375, 0.50590002536773681640625, 0.3409999907016754150390625, 0.041740000247955322265625) * s0_0_1);
            result += (vec4(0.02057000063359737396240234375, -0.0050369999371469020843505859375, 0.17290000617504119873046875, -0.006058000028133392333984375) * s0_0_2);
            result += (vec4(0.00968500040471553802490234375, -0.0046569998376071453094482421875, -0.28439998626708984375, 0.529699981212615966796875) * s0_1_0);
            result += (vec4(-0.802699983119964599609375, -0.014279999770224094390869140625, -0.5292999744415283203125, -0.2466000020503997802734375) * s0_1_1);
            result += (vec4(0.6826000213623046875, 0.01992000080645084381103515625, -0.21909999847412109375, 0.051380001008510589599609375) * s0_1_2);
            result += (vec4(0.00084270001389086246490478515625, -0.02452000044286251068115234375, 0.0564900003373622894287109375, -0.0016250000335276126861572265625) * s0_2_0);
            result += (vec4(0.16159999370574951171875, 0.0100100003182888031005859375, 0.0201099999248981475830078125, 0.0410600006580352783203125) * s0_2_1);
            result += (vec4(-0.052009999752044677734375, 0.0064170002005994319915771484375, 0.1263000071048736572265625, -0.022399999201297760009765625) * s0_2_2);
            result += vec4(-0.001633999985642731189727783203125, 0.0062609999440610408782958984375, 0.0072719999589025974273681640625, 0.001764000044204294681549072265625);
            result = max(result, vec4(0.0));
        }
    }
    FragColor = result;
}

