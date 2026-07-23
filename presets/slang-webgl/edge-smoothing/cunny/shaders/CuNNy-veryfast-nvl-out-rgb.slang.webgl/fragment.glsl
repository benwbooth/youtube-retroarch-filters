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
    highp vec4 cunny_veryfast_nvl_conv2Size;
    highp vec4 cunny_veryfast_nvl_inputSize;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D cunny_veryfast_nvl_conv2;
uniform highp sampler2D cunny_veryfast_nvl_input;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

ivec2 cunny_output_pixel(highp vec2 output_size)
{
    ivec2 size_i = ivec2(output_size);
    ivec2 pixel = ivec2(floor(gl_FragCoord.xy));
    return clamp(pixel, ivec2(0), size_i - ivec2(1));
}

ivec2 cunny_macro_coord(ivec2 pos, highp vec2 texture_size, ivec2 delta, ivec2 phase, ivec2 macro_grid)
{
    ivec2 safe_grid = max(macro_grid, ivec2(1));
    ivec2 logical_size = max((ivec2(texture_size) / safe_grid), ivec2(1));
    ivec2 logical = clamp(pos + delta, ivec2(0), logical_size - ivec2(1));
    ivec2 tile = clamp(phase, ivec2(0), safe_grid - ivec2(1));
    return (tile * logical_size) + logical;
}

highp vec4 cunny_fetch_macro4(highp sampler2D tex, highp vec4 tex_size, ivec2 pos, ivec2 delta, ivec2 phase, ivec2 macro_grid)
{
    ivec2 param = pos;
    highp vec2 param_1 = tex_size.xy;
    ivec2 param_2 = delta;
    ivec2 param_3 = phase;
    ivec2 param_4 = macro_grid;
    return texelFetch(tex, cunny_macro_coord(param, param_1, param_2, param_3, param_4), 0);
}

highp float cunny_phase_component(highp vec4 v, ivec2 phase)
{
    int index = (phase.y * 2) + phase.x;
    if (index == 0)
    {
        return v.x;
    }
    if (index == 1)
    {
        return v.y;
    }
    if (index == 2)
    {
        return v.z;
    }
    return v.w;
}

ivec2 cunny_clamp_coord(ivec2 coord, highp vec2 texture_size)
{
    ivec2 size_i = ivec2(texture_size);
    return clamp(coord, ivec2(0), size_i - ivec2(1));
}

highp vec3 cunny_manual_bilinear_rgb(highp sampler2D tex, highp vec4 tex_size, ivec2 output_pixel, highp vec2 output_size)
{
    highp vec2 source_pos = ((vec2(output_pixel) + vec2(0.5)) * (tex_size.xy / output_size)) - vec2(0.5);
    ivec2 base = ivec2(floor(source_pos));
    highp vec2 frac = clamp(source_pos - vec2(base), vec2(0.0), vec2(1.0));
    ivec2 param = base + ivec2(0);
    highp vec2 param_1 = tex_size.xy;
    highp vec3 c00 = texelFetch(tex, cunny_clamp_coord(param, param_1), 0).xyz;
    ivec2 param_2 = base + ivec2(1, 0);
    highp vec2 param_3 = tex_size.xy;
    highp vec3 c10 = texelFetch(tex, cunny_clamp_coord(param_2, param_3), 0).xyz;
    ivec2 param_4 = base + ivec2(0, 1);
    highp vec2 param_5 = tex_size.xy;
    highp vec3 c01 = texelFetch(tex, cunny_clamp_coord(param_4, param_5), 0).xyz;
    ivec2 param_6 = base + ivec2(1);
    highp vec2 param_7 = tex_size.xy;
    highp vec3 c11 = texelFetch(tex, cunny_clamp_coord(param_6, param_7), 0).xyz;
    highp vec3 top = mix(c00, c10, vec3(frac.x));
    highp vec3 bottom = mix(c01, c11, vec3(frac.x));
    return mix(top, bottom, vec3(frac.y));
}

void main()
{
    highp vec2 param = params.OutputSize.xy;
    ivec2 output_pixel = cunny_output_pixel(param);
    ivec2 pos = output_pixel >> ivec2(1);
    ivec2 phase = output_pixel & ivec2(1);
    highp vec4 r0 = vec4(0.0);
    highp vec4 param_1 = params.cunny_veryfast_nvl_conv2Size;
    ivec2 param_2 = pos;
    ivec2 param_3 = ivec2(-1);
    ivec2 param_4 = ivec2(0);
    ivec2 param_5 = ivec2(1);
    highp vec4 s0_0_0 = cunny_fetch_macro4(cunny_veryfast_nvl_conv2, param_1, param_2, param_3, param_4, param_5);
    highp vec4 param_6 = params.cunny_veryfast_nvl_conv2Size;
    ivec2 param_7 = pos;
    ivec2 param_8 = ivec2(0, -1);
    ivec2 param_9 = ivec2(0);
    ivec2 param_10 = ivec2(1);
    highp vec4 s0_0_1 = cunny_fetch_macro4(cunny_veryfast_nvl_conv2, param_6, param_7, param_8, param_9, param_10);
    highp vec4 param_11 = params.cunny_veryfast_nvl_conv2Size;
    ivec2 param_12 = pos;
    ivec2 param_13 = ivec2(1, -1);
    ivec2 param_14 = ivec2(0);
    ivec2 param_15 = ivec2(1);
    highp vec4 s0_0_2 = cunny_fetch_macro4(cunny_veryfast_nvl_conv2, param_11, param_12, param_13, param_14, param_15);
    highp vec4 param_16 = params.cunny_veryfast_nvl_conv2Size;
    ivec2 param_17 = pos;
    ivec2 param_18 = ivec2(-1, 0);
    ivec2 param_19 = ivec2(0);
    ivec2 param_20 = ivec2(1);
    highp vec4 s0_1_0 = cunny_fetch_macro4(cunny_veryfast_nvl_conv2, param_16, param_17, param_18, param_19, param_20);
    highp vec4 param_21 = params.cunny_veryfast_nvl_conv2Size;
    ivec2 param_22 = pos;
    ivec2 param_23 = ivec2(0);
    ivec2 param_24 = ivec2(0);
    ivec2 param_25 = ivec2(1);
    highp vec4 s0_1_1 = cunny_fetch_macro4(cunny_veryfast_nvl_conv2, param_21, param_22, param_23, param_24, param_25);
    highp vec4 param_26 = params.cunny_veryfast_nvl_conv2Size;
    ivec2 param_27 = pos;
    ivec2 param_28 = ivec2(1, 0);
    ivec2 param_29 = ivec2(0);
    ivec2 param_30 = ivec2(1);
    highp vec4 s0_1_2 = cunny_fetch_macro4(cunny_veryfast_nvl_conv2, param_26, param_27, param_28, param_29, param_30);
    highp vec4 param_31 = params.cunny_veryfast_nvl_conv2Size;
    ivec2 param_32 = pos;
    ivec2 param_33 = ivec2(-1, 1);
    ivec2 param_34 = ivec2(0);
    ivec2 param_35 = ivec2(1);
    highp vec4 s0_2_0 = cunny_fetch_macro4(cunny_veryfast_nvl_conv2, param_31, param_32, param_33, param_34, param_35);
    highp vec4 param_36 = params.cunny_veryfast_nvl_conv2Size;
    ivec2 param_37 = pos;
    ivec2 param_38 = ivec2(0, 1);
    ivec2 param_39 = ivec2(0);
    ivec2 param_40 = ivec2(1);
    highp vec4 s0_2_1 = cunny_fetch_macro4(cunny_veryfast_nvl_conv2, param_36, param_37, param_38, param_39, param_40);
    highp vec4 param_41 = params.cunny_veryfast_nvl_conv2Size;
    ivec2 param_42 = pos;
    ivec2 param_43 = ivec2(1);
    ivec2 param_44 = ivec2(0);
    ivec2 param_45 = ivec2(1);
    highp vec4 s0_2_2 = cunny_fetch_macro4(cunny_veryfast_nvl_conv2, param_41, param_42, param_43, param_44, param_45);
    r0 += (mat4(vec4(-0.00846599973738193511962890625, 0.008422999642789363861083984375, -0.01341000013053417205810546875, 0.008399999700486660003662109375), vec4(0.04038999974727630615234375, 0.012430000118911266326904296875, 0.00305299996398389339447021484375, 0.0223600007593631744384765625), vec4(-0.090429998934268951416015625, -0.0438500009477138519287109375, 0.010990000329911708831787109375, -0.0042889998294413089752197265625), vec4(0.025219999253749847412109375, -0.012500000186264514923095703125, 0.012070000171661376953125, -0.0006842999719083309173583984375)) * s0_0_0);
    r0 += (mat4(vec4(0.0203900001943111419677734375, 0.02085999958217144012451171875, 0.00752199999988079071044921875, -0.03699000179767608642578125), vec4(0.17000000178813934326171875, 0.12939999997615814208984375, -0.02263999916613101959228515625, 0.0048819999210536479949951171875), vec4(-0.02046000026166439056396484375, -0.0656799972057342529296875, -0.00326199992559850215911865234375, 0.01501999981701374053955078125), vec4(0.0465000011026859283447265625, 0.078369997441768646240234375, -0.001792000024579465389251708984375, 0.006149999797344207763671875)) * s0_0_1);
    r0 += (mat4(vec4(0.001362000009976327419281005859375, -0.0045529999770224094390869140625, -0.0050949999131262302398681640625, -0.0178599990904331207275390625), vec4(0.0119300000369548797607421875, 0.0666500031948089599609375, 0.00965300016105175018310546875, -0.0111699998378753662109375), vec4(-0.00634399987757205963134765625, -0.00128500000573694705963134765625, 0.000638899975456297397613525390625, -0.00012539999443106353282928466796875), vec4(-0.02810000069439411163330078125, -0.00949000008404254913330078125, 0.0027640000917017459869384765625, 0.01518999971449375152587890625)) * s0_0_2);
    r0 += (mat4(vec4(0.0604600012302398681640625, -0.055789999663829803466796875, 0.0408600009977817535400390625, -0.02593999914824962615966796875), vec4(-0.2222000062465667724609375, 0.06713999807834625244140625, 0.16419999301433563232421875, 0.01250999979674816131591796875), vec4(0.21240000426769256591796875, 0.0280000008642673492431640625, -0.22709999978542327880859375, -0.11450000107288360595703125), vec4(0.14699999988079071044921875, 0.00222999998368322849273681640625, -0.2017000019550323486328125, 0.02900999970734119415283203125)) * s0_1_0);
    r0 += (mat4(vec4(-0.69340002536773681640625, 0.607400000095367431640625, -0.39160001277923583984375, 0.3975000083446502685546875), vec4(-0.118199996650218963623046875, -1.32099997997283935546875, 0.55659997463226318359375, 0.03135000169277191162109375), vec4(-0.12129999697208404541015625, 0.122800000011920928955078125, -0.0287900008261203765869140625, -0.15850000083446502685546875), vec4(0.3785000145435333251953125, 0.393599987030029296875, -0.30959999561309814453125, -0.580900013446807861328125)) * s0_1_1);
    r0 += (mat4(vec4(0.054650001227855682373046875, 0.01837000064551830291748046875, 0.00612800009548664093017578125, -0.020139999687671661376953125), vec4(0.0284000001847743988037109375, 0.15090000629425048828125, -0.014499999582767486572265625, 0.1985000073909759521484375), vec4(0.0088989995419979095458984375, -0.066140003502368927001953125, -0.01061999984085559844970703125, -0.00898700021207332611083984375), vec4(-0.038860000669956207275390625, 0.05009000003337860107421875, 0.01448000036180019378662109375, 0.0316100008785724639892578125)) * s0_1_2);
    r0 += (mat4(vec4(-0.010639999993145465850830078125, 0.018219999969005584716796875, 0.001365000032819807529449462890625, -0.0104099996387958526611328125), vec4(-0.06713999807834625244140625, -0.0494400002062320709228515625, -0.104199998080730438232421875, -0.03768999874591827392578125), vec4(0.20069999992847442626953125, 0.02301000058650970458984375, 0.577600002288818359375, 0.12129999697208404541015625), vec4(0.00303600006736814975738525390625, 0.0119899995625019073486328125, 0.01775999926030635833740234375, 0.0046850000508129596710205078125)) * s0_2_0);
    r0 += (mat4(vec4(0.05675999820232391357421875, 0.009701999835669994354248046875, -0.23970000445842742919921875, 0.268599987030029296875), vec4(0.0173400007188320159912109375, 0.0272799991071224212646484375, 0.087379999458789825439453125, -0.3603999912738800048828125), vec4(-0.154799997806549072265625, 0.094949997961521148681640625, -0.20069999992847442626953125, 0.3916999995708465576171875), vec4(-0.0318900011479854583740234375, -0.0256999991834163665771484375, 0.069569997489452362060546875, 0.079400002956390380859375)) * s0_2_1);
    r0 += (mat4(vec4(-0.0103500001132488250732421875, -0.0002054999931715428829193115234375, 0.037969999015331268310546875, 0.035250000655651092529296875), vec4(0.0273899994790554046630859375, 0.0114799998700618743896484375, -0.001547000021673738956451416015625, 0.03836999833583831787109375), vec4(-0.00546200014650821685791015625, -0.077880002558231353759765625, 0.0046410001814365386962890625, -0.1392000019550323486328125), vec4(0.008643000386655330657958984375, -0.007950000464916229248046875, -0.00849100016057491302490234375, -0.017999999225139617919921875)) * s0_2_2);
    r0 += vec4(-5.4339998314389958977699279785156e-06, 1.4449999980570282787084579467773e-05, -9.4570001238025724887847900390625e-05, -3.1589999707648530602455139160156e-05);
    highp vec4 param_46 = r0;
    ivec2 param_47 = phase;
    highp float residual = cunny_phase_component(param_46, param_47);
    highp vec4 param_48 = params.cunny_veryfast_nvl_inputSize;
    ivec2 param_49 = output_pixel;
    highp vec2 param_50 = params.OutputSize.xy;
    highp vec3 base = cunny_manual_bilinear_rgb(cunny_veryfast_nvl_input, param_48, param_49, param_50);
    highp float y = dot(base, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    highp float u = dot(base, vec3(-0.1689999997615814208984375, -0.3310000002384185791015625, 0.5));
    highp float v = dot(base, vec3(0.5, -0.4189999997615814208984375, -0.0810000002384185791015625));
    highp float y_new = clamp(y + residual, 0.0, 1.0);
    highp vec3 rgb = vec3((y_new - (0.000929999980144202709197998046875 * u)) + (1.40168702602386474609375 * v), (y_new - (0.343699991703033447265625 * u)) - (0.714169979095458984375 * v), (y_new + (1.772160053253173828125 * u)) + (0.000989999971352517604827880859375 * v));
    FragColor = vec4(clamp(rgb, vec3(0.0), vec3(1.0)), 1.0);
}

