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
    highp vec4 conv2dSize;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D conv2d;
uniform highp sampler2D conv2d_5;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

ivec2 artcnn_output_pixel(highp vec2 output_size)
{
    ivec2 size_i = ivec2(output_size);
    ivec2 pixel = ivec2(floor(gl_FragCoord.xy));
    return clamp(pixel, ivec2(0), size_i - ivec2(1));
}

bool artcnn_in_bounds_i(ivec2 coord, ivec2 size_i)
{
    bool _46 = all(greaterThanEqual(coord, ivec2(0)));
    bool _53;
    if (_46)
    {
        _53 = all(lessThan(coord, size_i));
    }
    else
    {
        _53 = _46;
    }
    return _53;
}

void main()
{
    highp vec2 param = params.OutputSize.xy;
    ivec2 output_pixel = artcnn_output_pixel(param);
    ivec2 base = output_pixel;
    ivec2 input_logical_size = max((ivec2(params.conv2dSize.xy) / ivec2(4, 2)), ivec2(1));
    ivec2 input_tile_0 = ivec2(0) * input_logical_size;
    ivec2 pos_0_0_0 = base + ivec2(-1);
    ivec2 param_1 = pos_0_0_0;
    ivec2 param_2 = input_logical_size;
    highp vec4 _94;
    if (artcnn_in_bounds_i(param_1, param_2))
    {
        _94 = texelFetch(conv2d, input_tile_0 + pos_0_0_0, 0) + texelFetch(conv2d_5, input_tile_0 + pos_0_0_0, 0);
    }
    else
    {
        _94 = vec4(0.0);
    }
    highp vec4 inp_0_0_0 = _94;
    ivec2 pos_0_1_0 = base + ivec2(0, -1);
    ivec2 param_3 = pos_0_1_0;
    ivec2 param_4 = input_logical_size;
    highp vec4 _129;
    if (artcnn_in_bounds_i(param_3, param_4))
    {
        _129 = texelFetch(conv2d, input_tile_0 + pos_0_1_0, 0) + texelFetch(conv2d_5, input_tile_0 + pos_0_1_0, 0);
    }
    else
    {
        _129 = vec4(0.0);
    }
    highp vec4 inp_0_1_0 = _129;
    ivec2 pos_0_2_0 = base + ivec2(1, -1);
    ivec2 param_5 = pos_0_2_0;
    ivec2 param_6 = input_logical_size;
    highp vec4 _157;
    if (artcnn_in_bounds_i(param_5, param_6))
    {
        _157 = texelFetch(conv2d, input_tile_0 + pos_0_2_0, 0) + texelFetch(conv2d_5, input_tile_0 + pos_0_2_0, 0);
    }
    else
    {
        _157 = vec4(0.0);
    }
    highp vec4 inp_0_2_0 = _157;
    ivec2 pos_0_0_1 = base + ivec2(-1, 0);
    ivec2 param_7 = pos_0_0_1;
    ivec2 param_8 = input_logical_size;
    highp vec4 _185;
    if (artcnn_in_bounds_i(param_7, param_8))
    {
        _185 = texelFetch(conv2d, input_tile_0 + pos_0_0_1, 0) + texelFetch(conv2d_5, input_tile_0 + pos_0_0_1, 0);
    }
    else
    {
        _185 = vec4(0.0);
    }
    highp vec4 inp_0_0_1 = _185;
    ivec2 pos_0_1_1 = base + ivec2(0);
    ivec2 param_9 = pos_0_1_1;
    ivec2 param_10 = input_logical_size;
    highp vec4 _212;
    if (artcnn_in_bounds_i(param_9, param_10))
    {
        _212 = texelFetch(conv2d, input_tile_0 + pos_0_1_1, 0) + texelFetch(conv2d_5, input_tile_0 + pos_0_1_1, 0);
    }
    else
    {
        _212 = vec4(0.0);
    }
    highp vec4 inp_0_1_1 = _212;
    ivec2 pos_0_2_1 = base + ivec2(1, 0);
    ivec2 param_11 = pos_0_2_1;
    ivec2 param_12 = input_logical_size;
    highp vec4 _240;
    if (artcnn_in_bounds_i(param_11, param_12))
    {
        _240 = texelFetch(conv2d, input_tile_0 + pos_0_2_1, 0) + texelFetch(conv2d_5, input_tile_0 + pos_0_2_1, 0);
    }
    else
    {
        _240 = vec4(0.0);
    }
    highp vec4 inp_0_2_1 = _240;
    ivec2 pos_0_0_2 = base + ivec2(-1, 1);
    ivec2 param_13 = pos_0_0_2;
    ivec2 param_14 = input_logical_size;
    highp vec4 _268;
    if (artcnn_in_bounds_i(param_13, param_14))
    {
        _268 = texelFetch(conv2d, input_tile_0 + pos_0_0_2, 0) + texelFetch(conv2d_5, input_tile_0 + pos_0_0_2, 0);
    }
    else
    {
        _268 = vec4(0.0);
    }
    highp vec4 inp_0_0_2 = _268;
    ivec2 pos_0_1_2 = base + ivec2(0, 1);
    ivec2 param_15 = pos_0_1_2;
    ivec2 param_16 = input_logical_size;
    highp vec4 _296;
    if (artcnn_in_bounds_i(param_15, param_16))
    {
        _296 = texelFetch(conv2d, input_tile_0 + pos_0_1_2, 0) + texelFetch(conv2d_5, input_tile_0 + pos_0_1_2, 0);
    }
    else
    {
        _296 = vec4(0.0);
    }
    highp vec4 inp_0_1_2 = _296;
    ivec2 pos_0_2_2 = base + ivec2(1);
    ivec2 param_17 = pos_0_2_2;
    ivec2 param_18 = input_logical_size;
    highp vec4 _323;
    if (artcnn_in_bounds_i(param_17, param_18))
    {
        _323 = texelFetch(conv2d, input_tile_0 + pos_0_2_2, 0) + texelFetch(conv2d_5, input_tile_0 + pos_0_2_2, 0);
    }
    else
    {
        _323 = vec4(0.0);
    }
    highp vec4 inp_0_2_2 = _323;
    ivec2 input_tile_1 = ivec2(1, 0) * input_logical_size;
    ivec2 pos_1_0_0 = base + ivec2(-1);
    ivec2 param_19 = pos_1_0_0;
    ivec2 param_20 = input_logical_size;
    highp vec4 _353;
    if (artcnn_in_bounds_i(param_19, param_20))
    {
        _353 = texelFetch(conv2d, input_tile_1 + pos_1_0_0, 0) + texelFetch(conv2d_5, input_tile_1 + pos_1_0_0, 0);
    }
    else
    {
        _353 = vec4(0.0);
    }
    highp vec4 inp_1_0_0 = _353;
    ivec2 pos_1_1_0 = base + ivec2(0, -1);
    ivec2 param_21 = pos_1_1_0;
    ivec2 param_22 = input_logical_size;
    highp vec4 _380;
    if (artcnn_in_bounds_i(param_21, param_22))
    {
        _380 = texelFetch(conv2d, input_tile_1 + pos_1_1_0, 0) + texelFetch(conv2d_5, input_tile_1 + pos_1_1_0, 0);
    }
    else
    {
        _380 = vec4(0.0);
    }
    highp vec4 inp_1_1_0 = _380;
    ivec2 pos_1_2_0 = base + ivec2(1, -1);
    ivec2 param_23 = pos_1_2_0;
    ivec2 param_24 = input_logical_size;
    highp vec4 _407;
    if (artcnn_in_bounds_i(param_23, param_24))
    {
        _407 = texelFetch(conv2d, input_tile_1 + pos_1_2_0, 0) + texelFetch(conv2d_5, input_tile_1 + pos_1_2_0, 0);
    }
    else
    {
        _407 = vec4(0.0);
    }
    highp vec4 inp_1_2_0 = _407;
    ivec2 pos_1_0_1 = base + ivec2(-1, 0);
    ivec2 param_25 = pos_1_0_1;
    ivec2 param_26 = input_logical_size;
    highp vec4 _434;
    if (artcnn_in_bounds_i(param_25, param_26))
    {
        _434 = texelFetch(conv2d, input_tile_1 + pos_1_0_1, 0) + texelFetch(conv2d_5, input_tile_1 + pos_1_0_1, 0);
    }
    else
    {
        _434 = vec4(0.0);
    }
    highp vec4 inp_1_0_1 = _434;
    ivec2 pos_1_1_1 = base + ivec2(0);
    ivec2 param_27 = pos_1_1_1;
    ivec2 param_28 = input_logical_size;
    highp vec4 _461;
    if (artcnn_in_bounds_i(param_27, param_28))
    {
        _461 = texelFetch(conv2d, input_tile_1 + pos_1_1_1, 0) + texelFetch(conv2d_5, input_tile_1 + pos_1_1_1, 0);
    }
    else
    {
        _461 = vec4(0.0);
    }
    highp vec4 inp_1_1_1 = _461;
    ivec2 pos_1_2_1 = base + ivec2(1, 0);
    ivec2 param_29 = pos_1_2_1;
    ivec2 param_30 = input_logical_size;
    highp vec4 _488;
    if (artcnn_in_bounds_i(param_29, param_30))
    {
        _488 = texelFetch(conv2d, input_tile_1 + pos_1_2_1, 0) + texelFetch(conv2d_5, input_tile_1 + pos_1_2_1, 0);
    }
    else
    {
        _488 = vec4(0.0);
    }
    highp vec4 inp_1_2_1 = _488;
    ivec2 pos_1_0_2 = base + ivec2(-1, 1);
    ivec2 param_31 = pos_1_0_2;
    ivec2 param_32 = input_logical_size;
    highp vec4 _515;
    if (artcnn_in_bounds_i(param_31, param_32))
    {
        _515 = texelFetch(conv2d, input_tile_1 + pos_1_0_2, 0) + texelFetch(conv2d_5, input_tile_1 + pos_1_0_2, 0);
    }
    else
    {
        _515 = vec4(0.0);
    }
    highp vec4 inp_1_0_2 = _515;
    ivec2 pos_1_1_2 = base + ivec2(0, 1);
    ivec2 param_33 = pos_1_1_2;
    ivec2 param_34 = input_logical_size;
    highp vec4 _542;
    if (artcnn_in_bounds_i(param_33, param_34))
    {
        _542 = texelFetch(conv2d, input_tile_1 + pos_1_1_2, 0) + texelFetch(conv2d_5, input_tile_1 + pos_1_1_2, 0);
    }
    else
    {
        _542 = vec4(0.0);
    }
    highp vec4 inp_1_1_2 = _542;
    ivec2 pos_1_2_2 = base + ivec2(1);
    ivec2 param_35 = pos_1_2_2;
    ivec2 param_36 = input_logical_size;
    highp vec4 _569;
    if (artcnn_in_bounds_i(param_35, param_36))
    {
        _569 = texelFetch(conv2d, input_tile_1 + pos_1_2_2, 0) + texelFetch(conv2d_5, input_tile_1 + pos_1_2_2, 0);
    }
    else
    {
        _569 = vec4(0.0);
    }
    highp vec4 inp_1_2_2 = _569;
    ivec2 input_tile_2 = ivec2(2, 0) * input_logical_size;
    ivec2 pos_2_0_0 = base + ivec2(-1);
    ivec2 param_37 = pos_2_0_0;
    ivec2 param_38 = input_logical_size;
    highp vec4 _600;
    if (artcnn_in_bounds_i(param_37, param_38))
    {
        _600 = texelFetch(conv2d, input_tile_2 + pos_2_0_0, 0) + texelFetch(conv2d_5, input_tile_2 + pos_2_0_0, 0);
    }
    else
    {
        _600 = vec4(0.0);
    }
    highp vec4 inp_2_0_0 = _600;
    ivec2 pos_2_1_0 = base + ivec2(0, -1);
    ivec2 param_39 = pos_2_1_0;
    ivec2 param_40 = input_logical_size;
    highp vec4 _627;
    if (artcnn_in_bounds_i(param_39, param_40))
    {
        _627 = texelFetch(conv2d, input_tile_2 + pos_2_1_0, 0) + texelFetch(conv2d_5, input_tile_2 + pos_2_1_0, 0);
    }
    else
    {
        _627 = vec4(0.0);
    }
    highp vec4 inp_2_1_0 = _627;
    ivec2 pos_2_2_0 = base + ivec2(1, -1);
    ivec2 param_41 = pos_2_2_0;
    ivec2 param_42 = input_logical_size;
    highp vec4 _654;
    if (artcnn_in_bounds_i(param_41, param_42))
    {
        _654 = texelFetch(conv2d, input_tile_2 + pos_2_2_0, 0) + texelFetch(conv2d_5, input_tile_2 + pos_2_2_0, 0);
    }
    else
    {
        _654 = vec4(0.0);
    }
    highp vec4 inp_2_2_0 = _654;
    ivec2 pos_2_0_1 = base + ivec2(-1, 0);
    ivec2 param_43 = pos_2_0_1;
    ivec2 param_44 = input_logical_size;
    highp vec4 _681;
    if (artcnn_in_bounds_i(param_43, param_44))
    {
        _681 = texelFetch(conv2d, input_tile_2 + pos_2_0_1, 0) + texelFetch(conv2d_5, input_tile_2 + pos_2_0_1, 0);
    }
    else
    {
        _681 = vec4(0.0);
    }
    highp vec4 inp_2_0_1 = _681;
    ivec2 pos_2_1_1 = base + ivec2(0);
    ivec2 param_45 = pos_2_1_1;
    ivec2 param_46 = input_logical_size;
    highp vec4 _708;
    if (artcnn_in_bounds_i(param_45, param_46))
    {
        _708 = texelFetch(conv2d, input_tile_2 + pos_2_1_1, 0) + texelFetch(conv2d_5, input_tile_2 + pos_2_1_1, 0);
    }
    else
    {
        _708 = vec4(0.0);
    }
    highp vec4 inp_2_1_1 = _708;
    ivec2 pos_2_2_1 = base + ivec2(1, 0);
    ivec2 param_47 = pos_2_2_1;
    ivec2 param_48 = input_logical_size;
    highp vec4 _735;
    if (artcnn_in_bounds_i(param_47, param_48))
    {
        _735 = texelFetch(conv2d, input_tile_2 + pos_2_2_1, 0) + texelFetch(conv2d_5, input_tile_2 + pos_2_2_1, 0);
    }
    else
    {
        _735 = vec4(0.0);
    }
    highp vec4 inp_2_2_1 = _735;
    ivec2 pos_2_0_2 = base + ivec2(-1, 1);
    ivec2 param_49 = pos_2_0_2;
    ivec2 param_50 = input_logical_size;
    highp vec4 _762;
    if (artcnn_in_bounds_i(param_49, param_50))
    {
        _762 = texelFetch(conv2d, input_tile_2 + pos_2_0_2, 0) + texelFetch(conv2d_5, input_tile_2 + pos_2_0_2, 0);
    }
    else
    {
        _762 = vec4(0.0);
    }
    highp vec4 inp_2_0_2 = _762;
    ivec2 pos_2_1_2 = base + ivec2(0, 1);
    ivec2 param_51 = pos_2_1_2;
    ivec2 param_52 = input_logical_size;
    highp vec4 _789;
    if (artcnn_in_bounds_i(param_51, param_52))
    {
        _789 = texelFetch(conv2d, input_tile_2 + pos_2_1_2, 0) + texelFetch(conv2d_5, input_tile_2 + pos_2_1_2, 0);
    }
    else
    {
        _789 = vec4(0.0);
    }
    highp vec4 inp_2_1_2 = _789;
    ivec2 pos_2_2_2 = base + ivec2(1);
    ivec2 param_53 = pos_2_2_2;
    ivec2 param_54 = input_logical_size;
    highp vec4 _816;
    if (artcnn_in_bounds_i(param_53, param_54))
    {
        _816 = texelFetch(conv2d, input_tile_2 + pos_2_2_2, 0) + texelFetch(conv2d_5, input_tile_2 + pos_2_2_2, 0);
    }
    else
    {
        _816 = vec4(0.0);
    }
    highp vec4 inp_2_2_2 = _816;
    ivec2 input_tile_3 = ivec2(3, 0) * input_logical_size;
    ivec2 pos_3_0_0 = base + ivec2(-1);
    ivec2 param_55 = pos_3_0_0;
    ivec2 param_56 = input_logical_size;
    highp vec4 _848;
    if (artcnn_in_bounds_i(param_55, param_56))
    {
        _848 = texelFetch(conv2d, input_tile_3 + pos_3_0_0, 0) + texelFetch(conv2d_5, input_tile_3 + pos_3_0_0, 0);
    }
    else
    {
        _848 = vec4(0.0);
    }
    highp vec4 inp_3_0_0 = _848;
    ivec2 pos_3_1_0 = base + ivec2(0, -1);
    ivec2 param_57 = pos_3_1_0;
    ivec2 param_58 = input_logical_size;
    highp vec4 _875;
    if (artcnn_in_bounds_i(param_57, param_58))
    {
        _875 = texelFetch(conv2d, input_tile_3 + pos_3_1_0, 0) + texelFetch(conv2d_5, input_tile_3 + pos_3_1_0, 0);
    }
    else
    {
        _875 = vec4(0.0);
    }
    highp vec4 inp_3_1_0 = _875;
    ivec2 pos_3_2_0 = base + ivec2(1, -1);
    ivec2 param_59 = pos_3_2_0;
    ivec2 param_60 = input_logical_size;
    highp vec4 _902;
    if (artcnn_in_bounds_i(param_59, param_60))
    {
        _902 = texelFetch(conv2d, input_tile_3 + pos_3_2_0, 0) + texelFetch(conv2d_5, input_tile_3 + pos_3_2_0, 0);
    }
    else
    {
        _902 = vec4(0.0);
    }
    highp vec4 inp_3_2_0 = _902;
    ivec2 pos_3_0_1 = base + ivec2(-1, 0);
    ivec2 param_61 = pos_3_0_1;
    ivec2 param_62 = input_logical_size;
    highp vec4 _929;
    if (artcnn_in_bounds_i(param_61, param_62))
    {
        _929 = texelFetch(conv2d, input_tile_3 + pos_3_0_1, 0) + texelFetch(conv2d_5, input_tile_3 + pos_3_0_1, 0);
    }
    else
    {
        _929 = vec4(0.0);
    }
    highp vec4 inp_3_0_1 = _929;
    ivec2 pos_3_1_1 = base + ivec2(0);
    ivec2 param_63 = pos_3_1_1;
    ivec2 param_64 = input_logical_size;
    highp vec4 _956;
    if (artcnn_in_bounds_i(param_63, param_64))
    {
        _956 = texelFetch(conv2d, input_tile_3 + pos_3_1_1, 0) + texelFetch(conv2d_5, input_tile_3 + pos_3_1_1, 0);
    }
    else
    {
        _956 = vec4(0.0);
    }
    highp vec4 inp_3_1_1 = _956;
    ivec2 pos_3_2_1 = base + ivec2(1, 0);
    ivec2 param_65 = pos_3_2_1;
    ivec2 param_66 = input_logical_size;
    highp vec4 _983;
    if (artcnn_in_bounds_i(param_65, param_66))
    {
        _983 = texelFetch(conv2d, input_tile_3 + pos_3_2_1, 0) + texelFetch(conv2d_5, input_tile_3 + pos_3_2_1, 0);
    }
    else
    {
        _983 = vec4(0.0);
    }
    highp vec4 inp_3_2_1 = _983;
    ivec2 pos_3_0_2 = base + ivec2(-1, 1);
    ivec2 param_67 = pos_3_0_2;
    ivec2 param_68 = input_logical_size;
    highp vec4 _1010;
    if (artcnn_in_bounds_i(param_67, param_68))
    {
        _1010 = texelFetch(conv2d, input_tile_3 + pos_3_0_2, 0) + texelFetch(conv2d_5, input_tile_3 + pos_3_0_2, 0);
    }
    else
    {
        _1010 = vec4(0.0);
    }
    highp vec4 inp_3_0_2 = _1010;
    ivec2 pos_3_1_2 = base + ivec2(0, 1);
    ivec2 param_69 = pos_3_1_2;
    ivec2 param_70 = input_logical_size;
    highp vec4 _1037;
    if (artcnn_in_bounds_i(param_69, param_70))
    {
        _1037 = texelFetch(conv2d, input_tile_3 + pos_3_1_2, 0) + texelFetch(conv2d_5, input_tile_3 + pos_3_1_2, 0);
    }
    else
    {
        _1037 = vec4(0.0);
    }
    highp vec4 inp_3_1_2 = _1037;
    ivec2 pos_3_2_2 = base + ivec2(1);
    ivec2 param_71 = pos_3_2_2;
    ivec2 param_72 = input_logical_size;
    highp vec4 _1064;
    if (artcnn_in_bounds_i(param_71, param_72))
    {
        _1064 = texelFetch(conv2d, input_tile_3 + pos_3_2_2, 0) + texelFetch(conv2d_5, input_tile_3 + pos_3_2_2, 0);
    }
    else
    {
        _1064 = vec4(0.0);
    }
    highp vec4 inp_3_2_2 = _1064;
    ivec2 input_tile_4 = ivec2(0, 1) * input_logical_size;
    ivec2 pos_4_0_0 = base + ivec2(-1);
    ivec2 param_73 = pos_4_0_0;
    ivec2 param_74 = input_logical_size;
    highp vec4 _1094;
    if (artcnn_in_bounds_i(param_73, param_74))
    {
        _1094 = texelFetch(conv2d, input_tile_4 + pos_4_0_0, 0) + texelFetch(conv2d_5, input_tile_4 + pos_4_0_0, 0);
    }
    else
    {
        _1094 = vec4(0.0);
    }
    highp vec4 inp_4_0_0 = _1094;
    ivec2 pos_4_1_0 = base + ivec2(0, -1);
    ivec2 param_75 = pos_4_1_0;
    ivec2 param_76 = input_logical_size;
    highp vec4 _1121;
    if (artcnn_in_bounds_i(param_75, param_76))
    {
        _1121 = texelFetch(conv2d, input_tile_4 + pos_4_1_0, 0) + texelFetch(conv2d_5, input_tile_4 + pos_4_1_0, 0);
    }
    else
    {
        _1121 = vec4(0.0);
    }
    highp vec4 inp_4_1_0 = _1121;
    ivec2 pos_4_2_0 = base + ivec2(1, -1);
    ivec2 param_77 = pos_4_2_0;
    ivec2 param_78 = input_logical_size;
    highp vec4 _1148;
    if (artcnn_in_bounds_i(param_77, param_78))
    {
        _1148 = texelFetch(conv2d, input_tile_4 + pos_4_2_0, 0) + texelFetch(conv2d_5, input_tile_4 + pos_4_2_0, 0);
    }
    else
    {
        _1148 = vec4(0.0);
    }
    highp vec4 inp_4_2_0 = _1148;
    ivec2 pos_4_0_1 = base + ivec2(-1, 0);
    ivec2 param_79 = pos_4_0_1;
    ivec2 param_80 = input_logical_size;
    highp vec4 _1175;
    if (artcnn_in_bounds_i(param_79, param_80))
    {
        _1175 = texelFetch(conv2d, input_tile_4 + pos_4_0_1, 0) + texelFetch(conv2d_5, input_tile_4 + pos_4_0_1, 0);
    }
    else
    {
        _1175 = vec4(0.0);
    }
    highp vec4 inp_4_0_1 = _1175;
    ivec2 pos_4_1_1 = base + ivec2(0);
    ivec2 param_81 = pos_4_1_1;
    ivec2 param_82 = input_logical_size;
    highp vec4 _1202;
    if (artcnn_in_bounds_i(param_81, param_82))
    {
        _1202 = texelFetch(conv2d, input_tile_4 + pos_4_1_1, 0) + texelFetch(conv2d_5, input_tile_4 + pos_4_1_1, 0);
    }
    else
    {
        _1202 = vec4(0.0);
    }
    highp vec4 inp_4_1_1 = _1202;
    ivec2 pos_4_2_1 = base + ivec2(1, 0);
    ivec2 param_83 = pos_4_2_1;
    ivec2 param_84 = input_logical_size;
    highp vec4 _1229;
    if (artcnn_in_bounds_i(param_83, param_84))
    {
        _1229 = texelFetch(conv2d, input_tile_4 + pos_4_2_1, 0) + texelFetch(conv2d_5, input_tile_4 + pos_4_2_1, 0);
    }
    else
    {
        _1229 = vec4(0.0);
    }
    highp vec4 inp_4_2_1 = _1229;
    ivec2 pos_4_0_2 = base + ivec2(-1, 1);
    ivec2 param_85 = pos_4_0_2;
    ivec2 param_86 = input_logical_size;
    highp vec4 _1256;
    if (artcnn_in_bounds_i(param_85, param_86))
    {
        _1256 = texelFetch(conv2d, input_tile_4 + pos_4_0_2, 0) + texelFetch(conv2d_5, input_tile_4 + pos_4_0_2, 0);
    }
    else
    {
        _1256 = vec4(0.0);
    }
    highp vec4 inp_4_0_2 = _1256;
    ivec2 pos_4_1_2 = base + ivec2(0, 1);
    ivec2 param_87 = pos_4_1_2;
    ivec2 param_88 = input_logical_size;
    highp vec4 _1283;
    if (artcnn_in_bounds_i(param_87, param_88))
    {
        _1283 = texelFetch(conv2d, input_tile_4 + pos_4_1_2, 0) + texelFetch(conv2d_5, input_tile_4 + pos_4_1_2, 0);
    }
    else
    {
        _1283 = vec4(0.0);
    }
    highp vec4 inp_4_1_2 = _1283;
    ivec2 pos_4_2_2 = base + ivec2(1);
    ivec2 param_89 = pos_4_2_2;
    ivec2 param_90 = input_logical_size;
    highp vec4 _1310;
    if (artcnn_in_bounds_i(param_89, param_90))
    {
        _1310 = texelFetch(conv2d, input_tile_4 + pos_4_2_2, 0) + texelFetch(conv2d_5, input_tile_4 + pos_4_2_2, 0);
    }
    else
    {
        _1310 = vec4(0.0);
    }
    highp vec4 inp_4_2_2 = _1310;
    ivec2 input_tile_5 = ivec2(1) * input_logical_size;
    ivec2 pos_5_0_0 = base + ivec2(-1);
    ivec2 param_91 = pos_5_0_0;
    ivec2 param_92 = input_logical_size;
    highp vec4 _1340;
    if (artcnn_in_bounds_i(param_91, param_92))
    {
        _1340 = texelFetch(conv2d, input_tile_5 + pos_5_0_0, 0) + texelFetch(conv2d_5, input_tile_5 + pos_5_0_0, 0);
    }
    else
    {
        _1340 = vec4(0.0);
    }
    highp vec4 inp_5_0_0 = _1340;
    ivec2 pos_5_1_0 = base + ivec2(0, -1);
    ivec2 param_93 = pos_5_1_0;
    ivec2 param_94 = input_logical_size;
    highp vec4 _1367;
    if (artcnn_in_bounds_i(param_93, param_94))
    {
        _1367 = texelFetch(conv2d, input_tile_5 + pos_5_1_0, 0) + texelFetch(conv2d_5, input_tile_5 + pos_5_1_0, 0);
    }
    else
    {
        _1367 = vec4(0.0);
    }
    highp vec4 inp_5_1_0 = _1367;
    ivec2 pos_5_2_0 = base + ivec2(1, -1);
    ivec2 param_95 = pos_5_2_0;
    ivec2 param_96 = input_logical_size;
    highp vec4 _1394;
    if (artcnn_in_bounds_i(param_95, param_96))
    {
        _1394 = texelFetch(conv2d, input_tile_5 + pos_5_2_0, 0) + texelFetch(conv2d_5, input_tile_5 + pos_5_2_0, 0);
    }
    else
    {
        _1394 = vec4(0.0);
    }
    highp vec4 inp_5_2_0 = _1394;
    ivec2 pos_5_0_1 = base + ivec2(-1, 0);
    ivec2 param_97 = pos_5_0_1;
    ivec2 param_98 = input_logical_size;
    highp vec4 _1421;
    if (artcnn_in_bounds_i(param_97, param_98))
    {
        _1421 = texelFetch(conv2d, input_tile_5 + pos_5_0_1, 0) + texelFetch(conv2d_5, input_tile_5 + pos_5_0_1, 0);
    }
    else
    {
        _1421 = vec4(0.0);
    }
    highp vec4 inp_5_0_1 = _1421;
    ivec2 pos_5_1_1 = base + ivec2(0);
    ivec2 param_99 = pos_5_1_1;
    ivec2 param_100 = input_logical_size;
    highp vec4 _1448;
    if (artcnn_in_bounds_i(param_99, param_100))
    {
        _1448 = texelFetch(conv2d, input_tile_5 + pos_5_1_1, 0) + texelFetch(conv2d_5, input_tile_5 + pos_5_1_1, 0);
    }
    else
    {
        _1448 = vec4(0.0);
    }
    highp vec4 inp_5_1_1 = _1448;
    ivec2 pos_5_2_1 = base + ivec2(1, 0);
    ivec2 param_101 = pos_5_2_1;
    ivec2 param_102 = input_logical_size;
    highp vec4 _1475;
    if (artcnn_in_bounds_i(param_101, param_102))
    {
        _1475 = texelFetch(conv2d, input_tile_5 + pos_5_2_1, 0) + texelFetch(conv2d_5, input_tile_5 + pos_5_2_1, 0);
    }
    else
    {
        _1475 = vec4(0.0);
    }
    highp vec4 inp_5_2_1 = _1475;
    ivec2 pos_5_0_2 = base + ivec2(-1, 1);
    ivec2 param_103 = pos_5_0_2;
    ivec2 param_104 = input_logical_size;
    highp vec4 _1502;
    if (artcnn_in_bounds_i(param_103, param_104))
    {
        _1502 = texelFetch(conv2d, input_tile_5 + pos_5_0_2, 0) + texelFetch(conv2d_5, input_tile_5 + pos_5_0_2, 0);
    }
    else
    {
        _1502 = vec4(0.0);
    }
    highp vec4 inp_5_0_2 = _1502;
    ivec2 pos_5_1_2 = base + ivec2(0, 1);
    ivec2 param_105 = pos_5_1_2;
    ivec2 param_106 = input_logical_size;
    highp vec4 _1529;
    if (artcnn_in_bounds_i(param_105, param_106))
    {
        _1529 = texelFetch(conv2d, input_tile_5 + pos_5_1_2, 0) + texelFetch(conv2d_5, input_tile_5 + pos_5_1_2, 0);
    }
    else
    {
        _1529 = vec4(0.0);
    }
    highp vec4 inp_5_1_2 = _1529;
    ivec2 pos_5_2_2 = base + ivec2(1);
    ivec2 param_107 = pos_5_2_2;
    ivec2 param_108 = input_logical_size;
    highp vec4 _1556;
    if (artcnn_in_bounds_i(param_107, param_108))
    {
        _1556 = texelFetch(conv2d, input_tile_5 + pos_5_2_2, 0) + texelFetch(conv2d_5, input_tile_5 + pos_5_2_2, 0);
    }
    else
    {
        _1556 = vec4(0.0);
    }
    highp vec4 inp_5_2_2 = _1556;
    ivec2 input_tile_6 = ivec2(2, 1) * input_logical_size;
    ivec2 pos_6_0_0 = base + ivec2(-1);
    ivec2 param_109 = pos_6_0_0;
    ivec2 param_110 = input_logical_size;
    highp vec4 _1587;
    if (artcnn_in_bounds_i(param_109, param_110))
    {
        _1587 = texelFetch(conv2d, input_tile_6 + pos_6_0_0, 0) + texelFetch(conv2d_5, input_tile_6 + pos_6_0_0, 0);
    }
    else
    {
        _1587 = vec4(0.0);
    }
    highp vec4 inp_6_0_0 = _1587;
    ivec2 pos_6_1_0 = base + ivec2(0, -1);
    ivec2 param_111 = pos_6_1_0;
    ivec2 param_112 = input_logical_size;
    highp vec4 _1614;
    if (artcnn_in_bounds_i(param_111, param_112))
    {
        _1614 = texelFetch(conv2d, input_tile_6 + pos_6_1_0, 0) + texelFetch(conv2d_5, input_tile_6 + pos_6_1_0, 0);
    }
    else
    {
        _1614 = vec4(0.0);
    }
    highp vec4 inp_6_1_0 = _1614;
    ivec2 pos_6_2_0 = base + ivec2(1, -1);
    ivec2 param_113 = pos_6_2_0;
    ivec2 param_114 = input_logical_size;
    highp vec4 _1641;
    if (artcnn_in_bounds_i(param_113, param_114))
    {
        _1641 = texelFetch(conv2d, input_tile_6 + pos_6_2_0, 0) + texelFetch(conv2d_5, input_tile_6 + pos_6_2_0, 0);
    }
    else
    {
        _1641 = vec4(0.0);
    }
    highp vec4 inp_6_2_0 = _1641;
    ivec2 pos_6_0_1 = base + ivec2(-1, 0);
    ivec2 param_115 = pos_6_0_1;
    ivec2 param_116 = input_logical_size;
    highp vec4 _1668;
    if (artcnn_in_bounds_i(param_115, param_116))
    {
        _1668 = texelFetch(conv2d, input_tile_6 + pos_6_0_1, 0) + texelFetch(conv2d_5, input_tile_6 + pos_6_0_1, 0);
    }
    else
    {
        _1668 = vec4(0.0);
    }
    highp vec4 inp_6_0_1 = _1668;
    ivec2 pos_6_1_1 = base + ivec2(0);
    ivec2 param_117 = pos_6_1_1;
    ivec2 param_118 = input_logical_size;
    highp vec4 _1695;
    if (artcnn_in_bounds_i(param_117, param_118))
    {
        _1695 = texelFetch(conv2d, input_tile_6 + pos_6_1_1, 0) + texelFetch(conv2d_5, input_tile_6 + pos_6_1_1, 0);
    }
    else
    {
        _1695 = vec4(0.0);
    }
    highp vec4 inp_6_1_1 = _1695;
    ivec2 pos_6_2_1 = base + ivec2(1, 0);
    ivec2 param_119 = pos_6_2_1;
    ivec2 param_120 = input_logical_size;
    highp vec4 _1722;
    if (artcnn_in_bounds_i(param_119, param_120))
    {
        _1722 = texelFetch(conv2d, input_tile_6 + pos_6_2_1, 0) + texelFetch(conv2d_5, input_tile_6 + pos_6_2_1, 0);
    }
    else
    {
        _1722 = vec4(0.0);
    }
    highp vec4 inp_6_2_1 = _1722;
    ivec2 pos_6_0_2 = base + ivec2(-1, 1);
    ivec2 param_121 = pos_6_0_2;
    ivec2 param_122 = input_logical_size;
    highp vec4 _1749;
    if (artcnn_in_bounds_i(param_121, param_122))
    {
        _1749 = texelFetch(conv2d, input_tile_6 + pos_6_0_2, 0) + texelFetch(conv2d_5, input_tile_6 + pos_6_0_2, 0);
    }
    else
    {
        _1749 = vec4(0.0);
    }
    highp vec4 inp_6_0_2 = _1749;
    ivec2 pos_6_1_2 = base + ivec2(0, 1);
    ivec2 param_123 = pos_6_1_2;
    ivec2 param_124 = input_logical_size;
    highp vec4 _1776;
    if (artcnn_in_bounds_i(param_123, param_124))
    {
        _1776 = texelFetch(conv2d, input_tile_6 + pos_6_1_2, 0) + texelFetch(conv2d_5, input_tile_6 + pos_6_1_2, 0);
    }
    else
    {
        _1776 = vec4(0.0);
    }
    highp vec4 inp_6_1_2 = _1776;
    ivec2 pos_6_2_2 = base + ivec2(1);
    ivec2 param_125 = pos_6_2_2;
    ivec2 param_126 = input_logical_size;
    highp vec4 _1803;
    if (artcnn_in_bounds_i(param_125, param_126))
    {
        _1803 = texelFetch(conv2d, input_tile_6 + pos_6_2_2, 0) + texelFetch(conv2d_5, input_tile_6 + pos_6_2_2, 0);
    }
    else
    {
        _1803 = vec4(0.0);
    }
    highp vec4 inp_6_2_2 = _1803;
    ivec2 input_tile_7 = ivec2(3, 1) * input_logical_size;
    ivec2 pos_7_0_0 = base + ivec2(-1);
    ivec2 param_127 = pos_7_0_0;
    ivec2 param_128 = input_logical_size;
    highp vec4 _1834;
    if (artcnn_in_bounds_i(param_127, param_128))
    {
        _1834 = texelFetch(conv2d, input_tile_7 + pos_7_0_0, 0) + texelFetch(conv2d_5, input_tile_7 + pos_7_0_0, 0);
    }
    else
    {
        _1834 = vec4(0.0);
    }
    highp vec4 inp_7_0_0 = _1834;
    ivec2 pos_7_1_0 = base + ivec2(0, -1);
    ivec2 param_129 = pos_7_1_0;
    ivec2 param_130 = input_logical_size;
    highp vec4 _1861;
    if (artcnn_in_bounds_i(param_129, param_130))
    {
        _1861 = texelFetch(conv2d, input_tile_7 + pos_7_1_0, 0) + texelFetch(conv2d_5, input_tile_7 + pos_7_1_0, 0);
    }
    else
    {
        _1861 = vec4(0.0);
    }
    highp vec4 inp_7_1_0 = _1861;
    ivec2 pos_7_2_0 = base + ivec2(1, -1);
    ivec2 param_131 = pos_7_2_0;
    ivec2 param_132 = input_logical_size;
    highp vec4 _1888;
    if (artcnn_in_bounds_i(param_131, param_132))
    {
        _1888 = texelFetch(conv2d, input_tile_7 + pos_7_2_0, 0) + texelFetch(conv2d_5, input_tile_7 + pos_7_2_0, 0);
    }
    else
    {
        _1888 = vec4(0.0);
    }
    highp vec4 inp_7_2_0 = _1888;
    ivec2 pos_7_0_1 = base + ivec2(-1, 0);
    ivec2 param_133 = pos_7_0_1;
    ivec2 param_134 = input_logical_size;
    highp vec4 _1915;
    if (artcnn_in_bounds_i(param_133, param_134))
    {
        _1915 = texelFetch(conv2d, input_tile_7 + pos_7_0_1, 0) + texelFetch(conv2d_5, input_tile_7 + pos_7_0_1, 0);
    }
    else
    {
        _1915 = vec4(0.0);
    }
    highp vec4 inp_7_0_1 = _1915;
    ivec2 pos_7_1_1 = base + ivec2(0);
    ivec2 param_135 = pos_7_1_1;
    ivec2 param_136 = input_logical_size;
    highp vec4 _1942;
    if (artcnn_in_bounds_i(param_135, param_136))
    {
        _1942 = texelFetch(conv2d, input_tile_7 + pos_7_1_1, 0) + texelFetch(conv2d_5, input_tile_7 + pos_7_1_1, 0);
    }
    else
    {
        _1942 = vec4(0.0);
    }
    highp vec4 inp_7_1_1 = _1942;
    ivec2 pos_7_2_1 = base + ivec2(1, 0);
    ivec2 param_137 = pos_7_2_1;
    ivec2 param_138 = input_logical_size;
    highp vec4 _1969;
    if (artcnn_in_bounds_i(param_137, param_138))
    {
        _1969 = texelFetch(conv2d, input_tile_7 + pos_7_2_1, 0) + texelFetch(conv2d_5, input_tile_7 + pos_7_2_1, 0);
    }
    else
    {
        _1969 = vec4(0.0);
    }
    highp vec4 inp_7_2_1 = _1969;
    ivec2 pos_7_0_2 = base + ivec2(-1, 1);
    ivec2 param_139 = pos_7_0_2;
    ivec2 param_140 = input_logical_size;
    highp vec4 _1996;
    if (artcnn_in_bounds_i(param_139, param_140))
    {
        _1996 = texelFetch(conv2d, input_tile_7 + pos_7_0_2, 0) + texelFetch(conv2d_5, input_tile_7 + pos_7_0_2, 0);
    }
    else
    {
        _1996 = vec4(0.0);
    }
    highp vec4 inp_7_0_2 = _1996;
    ivec2 pos_7_1_2 = base + ivec2(0, 1);
    ivec2 param_141 = pos_7_1_2;
    ivec2 param_142 = input_logical_size;
    highp vec4 _2023;
    if (artcnn_in_bounds_i(param_141, param_142))
    {
        _2023 = texelFetch(conv2d, input_tile_7 + pos_7_1_2, 0) + texelFetch(conv2d_5, input_tile_7 + pos_7_1_2, 0);
    }
    else
    {
        _2023 = vec4(0.0);
    }
    highp vec4 inp_7_1_2 = _2023;
    ivec2 pos_7_2_2 = base + ivec2(1);
    ivec2 param_143 = pos_7_2_2;
    ivec2 param_144 = input_logical_size;
    highp vec4 _2050;
    if (artcnn_in_bounds_i(param_143, param_144))
    {
        _2050 = texelFetch(conv2d, input_tile_7 + pos_7_2_2, 0) + texelFetch(conv2d_5, input_tile_7 + pos_7_2_2, 0);
    }
    else
    {
        _2050 = vec4(0.0);
    }
    highp vec4 inp_7_2_2 = _2050;
    highp vec4 result = vec4(0.0);
    result = vec4(0.098787821829319000244140625, 0.094736538827419281005859375, 0.0986623466014862060546875, 0.095443360507488250732421875);
    result += (mat4(vec4(0.02184599451720714569091796875, 0.00923296995460987091064453125, -0.0146517790853977203369140625, -0.0005667969235219061374664306640625), vec4(-0.02334456704556941986083984375, -0.01833542995154857635498046875, -0.01160185225307941436767578125, -0.0020169015042483806610107421875), vec4(0.045326776802539825439453125, -0.032315172255039215087890625, 0.007078588940203189849853515625, -0.0206544660031795501708984375), vec4(-0.117033772170543670654296875, -0.01166484318673610687255859375, -0.02867887914180755615234375, 0.00164182670414447784423828125)) * inp_0_0_0);
    result += (mat4(vec4(-0.03040954284369945526123046875, -0.01275330968201160430908203125, 0.03163342177867889404296875, 0.00802320055663585662841796875), vec4(-0.006399254314601421356201171875, -0.02846050076186656951904296875, -0.0460628233850002288818359375, -0.046731375157833099365234375), vec4(0.013351812027394771575927734375, 0.02133462764322757720947265625, 0.011847752146422863006591796875, 0.0402233041822910308837890625), vec4(-0.0290407799184322357177734375, -0.100561730563640594482421875, -0.007062685675919055938720703125, -0.043144501745700836181640625)) * inp_0_1_0);
    result += (mat4(vec4(0.0039925132878124713897705078125, -0.013273887336254119873046875, 0.0243874751031398773193359375, 0.0318612754344940185546875), vec4(0.0086159445345401763916015625, 0.0074427924118936061859130859375, 0.008972938172519207000732421875, 0.0274609215557575225830078125), vec4(-0.0320013053715229034423828125, 0.00310681946575641632080078125, 0.009632848203182220458984375, 0.013365712948143482208251953125), vec4(-0.05892647802829742431640625, -0.1278950870037078857421875, -0.0061288201250135898590087890625, -0.01199777238070964813232421875)) * inp_0_2_0);
    result += (mat4(vec4(0.00917034409940242767333984375, -0.032407499849796295166015625, 0.004619318060576915740966796875, -0.034588158130645751953125), vec4(0.00183338415808975696563720703125, 0.0517186932265758514404296875, -0.0496462769806385040283203125, -0.0117841102182865142822265625), vec4(0.0023536249063909053802490234375, -0.001988640986382961273193359375, -0.011775939725339412689208984375, -0.02137156389653682708740234375), vec4(0.010874672792851924896240234375, 0.046233832836151123046875, 0.006187279708683490753173828125, 0.03068129159510135650634765625)) * inp_0_0_1);
    result += (mat4(vec4(0.013369006104767322540283203125, 0.01209931075572967529296875, 0.001175930141471326351165771484375, 0.0048387343995273113250732421875), vec4(-0.080406151711940765380859375, -0.00861193239688873291015625, 0.0546616055071353912353515625, 0.0458237864077091217041015625), vec4(-0.042669303715229034423828125, 0.0272938497364521026611328125, 0.015340368263423442840576171875, -0.076721511781215667724609375), vec4(0.23866997659206390380859375, 0.21135826408863067626953125, 0.2582032382488250732421875, 0.21249358355998992919921875)) * inp_0_1_1);
    result += (mat4(vec4(0.0068678366951644420623779296875, -0.0065826079808175563812255859375, -0.04242511093616485595703125, 0.0067600314505398273468017578125), vec4(0.04003407061100006103515625, 0.02359602414071559906005859375, -0.04086376726627349853515625, 0.00013780208246316760778427124023438), vec4(0.01131297461688518524169921875, -0.034471444785594940185546875, 0.001026440761052072048187255859375, 0.0457652471959590911865234375), vec4(0.0036205057986080646514892578125, -0.0430131144821643829345703125, -0.02083459682762622833251953125, -0.037008143961429595947265625)) * inp_0_2_1);
    result += (mat4(vec4(-0.006931655108928680419921875, -0.0037352391518652439117431640625, 0.00470420531928539276123046875, 0.0058647659607231616973876953125), vec4(0.00319396820850670337677001953125, -0.0227862410247325897216796875, 0.0603937469422817230224609375, 0.009342758916318416595458984375), vec4(-0.00696794129908084869384765625, -0.0140663646161556243896484375, -0.0020358473993837833404541015625, 0.0179027952253818511962890625), vec4(0.02122527919709682464599609375, 0.01848509348928928375244140625, -0.077970750629901885986328125, 0.01223548315465450286865234375)) * inp_0_0_2);
    result += (mat4(vec4(-0.0063601038418710231781005859375, 0.020608007907867431640625, -0.037814877927303314208984375, -0.02462867461144924163818359375), vec4(0.0543183945119380950927734375, 0.021033965051174163818359375, 0.01898423023521900177001953125, 0.01719005592167377471923828125), vec4(0.01643762178719043731689453125, 0.0072630853392183780670166015625, -0.007951118052005767822265625, 0.0204739384353160858154296875), vec4(0.0490107648074626922607421875, 0.0497022159397602081298828125, 0.0338001959025859832763671875, 0.014753147028386592864990234375)) * inp_0_1_2);
    result += (mat4(vec4(-0.011965985409915447235107421875, 0.027404882013797760009765625, 0.02935067005455493927001953125, 0.0021004485897719860076904296875), vec4(0.00221318262629210948944091796875, -0.02566784434020519256591796875, 0.0052434089593589305877685546875, -0.0394580028951168060302734375), vec4(-0.0074959867633879184722900390625, 0.02370943129062652587890625, -0.02232717163860797882080078125, -0.01971312798559665679931640625), vec4(0.01806028187274932861328125, -0.01748394407331943511962890625, -0.02181985415518283843994140625, -0.14553426206111907958984375)) * inp_0_2_2);
    result += (mat4(vec4(-0.02090944163501262664794921875, -0.00898911058902740478515625, -0.0021687713451683521270751953125, -0.0069194324314594268798828125), vec4(-0.040283523499965667724609375, -0.0257677920162677764892578125, -0.06180308759212493896484375, 0.0076894625090062618255615234375), vec4(-0.0386749319732189178466796875, 0.0261747501790523529052734375, -0.012287884019315242767333984375, 0.0139081664383411407470703125), vec4(0.0065556759946048259735107421875, -0.02504939399659633636474609375, 0.02146290056407451629638671875, -0.009989944286644458770751953125)) * inp_1_0_0);
    result += (mat4(vec4(0.0258296094834804534912109375, -0.0068905153311789035797119140625, 0.0002723014331422746181488037109375, 0.014628822915256023406982421875), vec4(0.0431601293385028839111328125, -0.015099008567631244659423828125, 0.005096961744129657745361328125, -0.02862216532230377197265625), vec4(0.0395680181682109832763671875, 0.029235221445560455322265625, -0.01218718476593494415283203125, -0.008831148035824298858642578125), vec4(0.02390249259769916534423828125, 0.013305333442986011505126953125, -0.00951893813908100128173828125, -0.010144944302737712860107421875)) * inp_1_1_0);
    result += (mat4(vec4(0.0104014985263347625732421875, 0.012121210806071758270263671875, -0.0093033425509929656982421875, 0.01304896362125873565673828125), vec4(-0.0325610302388668060302734375, 0.01994114555418491363525390625, 0.012937486171722412109375, 0.00806696712970733642578125), vec4(0.01246570236980915069580078125, -0.047337092459201812744140625, -0.00747954845428466796875, -0.011997536756098270416259765625), vec4(0.003888330422341823577880859375, -0.044082842767238616943359375, 0.02810123376548290252685546875, -0.02885224483907222747802734375)) * inp_1_2_0);
    result += (mat4(vec4(0.0061296080239117145538330078125, -0.0297610573470592498779296875, 0.02015660703182220458984375, -0.0039444179274141788482666015625), vec4(0.0535777173936367034912109375, 0.01172751374542713165283203125, 0.044621802866458892822265625, 0.01967984251677989959716796875), vec4(0.0378380753099918365478515625, 0.01674304902553558349609375, -0.025572009384632110595703125, 0.0075928778387606143951416015625), vec4(0.001775329350493848323822021484375, 0.033697545528411865234375, -0.009347553364932537078857421875, -0.015898145735263824462890625)) * inp_1_0_1);
    result += (mat4(vec4(0.01766015030443668365478515625, 0.00417694263160228729248046875, -0.0608724169433116912841796875, -0.0361496247351169586181640625), vec4(0.00335172167979180812835693359375, 0.05141417682170867919921875, 0.0072023966349661350250244140625, -0.0260978080332279205322265625), vec4(-0.0047821127809584140777587890625, -0.0477652251720428466796875, 0.0606390200555324554443359375, -0.0314262211322784423828125), vec4(0.072658650577068328857421875, 0.0481885410845279693603515625, 0.03093218244612216949462890625, 0.053911156952381134033203125)) * inp_1_1_1);
    result += (mat4(vec4(-0.02803506515920162200927734375, 0.012713049538433551788330078125, 0.0177708752453327178955078125, 0.0401356220245361328125), vec4(-0.0168899334967136383056640625, -0.04196940362453460693359375, -0.001332217012532055377960205078125, 0.022146843373775482177734375), vec4(-0.0294145643711090087890625, 0.01249468885362148284912109375, 0.0051135183311998844146728515625, 0.0229502879083156585693359375), vec4(-0.0579326413571834564208984375, -0.01467772014439105987548828125, 0.0044534862972795963287353515625, -0.0069829407148063182830810546875)) * inp_1_2_1);
    result += (mat4(vec4(-0.013476227410137653350830078125, -0.01022733561694622039794921875, 0.0357303358614444732666015625, -0.0076070851646363735198974609375), vec4(-0.00903708301484584808349609375, 0.011669305153191089630126953125, -0.0245951525866985321044921875, -0.02400078810751438140869140625), vec4(-0.013056290335953235626220703125, 0.010675440542399883270263671875, 0.06253166496753692626953125, 0.00583053566515445709228515625), vec4(-0.003539912402629852294921875, 0.013548699207603931427001953125, -0.017104633152484893798828125, -0.0251767374575138092041015625)) * inp_1_0_2);
    result += (mat4(vec4(-0.022659309208393096923828125, 0.0333752669394016265869140625, -0.0181537382304668426513671875, 0.03127558529376983642578125), vec4(0.01174568198621273040771484375, -0.0146012939512729644775390625, 0.002589513547718524932861328125, 0.02577677927911281585693359375), vec4(0.00338179455138742923736572265625, -0.0284640826284885406494140625, -0.03389467298984527587890625, 0.01621934585273265838623046875), vec4(-0.0514073856174945831298828125, -0.0254663936793804168701171875, -0.0440469719469547271728515625, -0.0138034187257289886474609375)) * inp_1_1_2);
    result += (mat4(vec4(0.02512435801327228546142578125, -0.006627566181123256683349609375, 0.01816547103226184844970703125, -0.04588757455348968505859375), vec4(-0.0133031718432903289794921875, 0.002335620112717151641845703125, 0.014297577552497386932373046875, -0.004453115165233612060546875), vec4(-0.007287620566785335540771484375, 0.02765679173171520233154296875, -0.0350925587117671966552734375, -0.014018424786627292633056640625), vec4(0.0042956136167049407958984375, -0.0003635887987911701202392578125, -0.0038194111548364162445068359375, 0.0557179711759090423583984375)) * inp_1_2_2);
    result += (mat4(vec4(-0.0452931262552738189697265625, -0.009507033042609691619873046875, -0.02095801196992397308349609375, 0.002874183468520641326904296875), vec4(-0.02889217250049114227294921875, -0.013422339223325252532958984375, -0.013759650290012359619140625, 0.015121976844966411590576171875), vec4(-0.0266273878514766693115234375, -0.02648295462131500244140625, -0.008803839795291423797607421875, 0.0181588642299175262451171875), vec4(0.01903999038040637969970703125, 0.0047557237558066844940185546875, -0.0044144489802420139312744140625, 0.0195424556732177734375)) * inp_2_0_0);
    result += (mat4(vec4(0.0476563088595867156982421875, 0.080739319324493408203125, 0.0471863485872745513916015625, 0.103140331804752349853515625), vec4(-0.0497484989464282989501953125, -0.0323365591466426849365234375, -0.052061937749385833740234375, 0.013144127093255519866943359375), vec4(-0.034823216497898101806640625, -0.01824886165559291839599609375, -0.011374392546713352203369140625, 0.010479363612830638885498046875), vec4(0.0494519136846065521240234375, -0.02718521654605865478515625, 0.0057518626563251018524169921875, -0.014667739160358905792236328125)) * inp_2_1_0);
    result += (mat4(vec4(0.068286396563053131103515625, 0.001472382456995546817779541015625, 0.01756478287279605865478515625, -0.02053483761847019195556640625), vec4(-0.007212914526462554931640625, -0.0333946533501148223876953125, -0.0231304652988910675048828125, -0.06629361212253570556640625), vec4(0.02075041271746158599853515625, 0.0292775221168994903564453125, 0.011851179413497447967529296875, -0.00380109925754368305206298828125), vec4(0.00731441192328929901123046875, 0.08797337114810943603515625, -0.01998235844075679779052734375, 0.01809862814843654632568359375)) * inp_2_2_0);
    result += (mat4(vec4(0.0596128962934017181396484375, 0.0481092669069766998291015625, 0.01582911424338817596435546875, -0.01632057689130306243896484375), vec4(-0.029167361557483673095703125, -0.085190646350383758544921875, -0.032262749969959259033203125, -0.0419803746044635772705078125), vec4(-0.060908086597919464111328125, -0.052325464785099029541015625, -0.070109523832798004150390625, -0.044936455786228179931640625), vec4(-0.020929731428623199462890625, 0.0429712235927581787109375, -0.00211508083157241344451904296875, 0.0029793526045978069305419921875)) * inp_2_0_1);
    result += (mat4(vec4(0.00591810047626495361328125, -0.1286884844303131103515625, -0.142889201641082763671875, -0.2081675827503204345703125), vec4(0.21199382841587066650390625, 0.136557102203369140625, 0.2573963701725006103515625, 0.13362871110439300537109375), vec4(0.0453918986022472381591796875, 0.16896046698093414306640625, 0.10884527862071990966796875, 0.07509095966815948486328125), vec4(0.10747505724430084228515625, -0.227618157863616943359375, 0.21628166735172271728515625, -0.054904781281948089599609375)) * inp_2_1_1);
    result += (mat4(vec4(0.036632142961025238037109375, 0.107282482087612152099609375, -0.012191512621939182281494140625, -0.02799077332019805908203125), vec4(-0.1321479380130767822265625, -0.0511817596852779388427734375, -0.107654087245464324951171875, 0.00035716636921279132366180419921875), vec4(0.04777534306049346923828125, -0.0345112718641757965087890625, -0.0006371163763105869293212890625, -0.0346368812024593353271484375), vec4(-0.074061341583728790283203125, -0.01193015091121196746826171875, -0.07452721893787384033203125, -0.01272611506283283233642578125)) * inp_2_2_1);
    result += (mat4(vec4(-0.01800685562193393707275390625, -0.02492705546319484710693359375, -0.0397794060409069061279296875, -0.0344243533909320831298828125), vec4(0.008507467806339263916015625, 0.0399062000215053558349609375, 0.00968348979949951171875, 0.0215819664299488067626953125), vec4(-0.011046537198126316070556640625, -0.00012341796536929905414581298828125, 0.02091856487095355987548828125, -0.0144728720188140869140625), vec4(0.024361960589885711669921875, 0.01379488408565521240234375, -0.00067718164063990116119384765625, 0.009589557535946369171142578125)) * inp_2_0_2);
    result += (mat4(vec4(0.020470805466175079345703125, 0.01985545642673969268798828125, -0.0434778518974781036376953125, -0.043963335454463958740234375), vec4(0.033492751419544219970703125, 0.043551377952098846435546875, -0.0069406288675963878631591796875, -0.085973657667636871337890625), vec4(-0.004405650310218334197998046875, -0.07239349186420440673828125, -0.057164669036865234375, -0.0008360462379641830921173095703125), vec4(-0.001578352414071559906005859375, 0.00075090653263032436370849609375, 0.060525901615619659423828125, -0.0529890321195125579833984375)) * inp_2_1_2);
    result += (mat4(vec4(-0.014607916586101055145263671875, -0.0067699938081204891204833984375, -0.00260607874952256679534912109375, -0.010657441802322864532470703125), vec4(-0.01866129599511623382568359375, 0.001287492341361939907073974609375, -0.0277699492871761322021484375, 0.041963838040828704833984375), vec4(0.02385578118264675140380859375, 0.006731540895998477935791015625, 0.0088453926146030426025390625, -0.007686196826398372650146484375), vec4(-0.040124870836734771728515625, -0.02294486947357654571533203125, -0.0439857430756092071533203125, 0.00118359341286122798919677734375)) * inp_2_2_2);
    result += (mat4(vec4(-0.021677352488040924072265625, -0.011740169487893581390380859375, 0.0045183561742305755615234375, -0.0096851848065853118896484375), vec4(0.0948345959186553955078125, 0.013126098550856113433837890625, 0.033670343458652496337890625, 0.00423177890479564666748046875), vec4(-0.02928341366350650787353515625, 0.012214747257530689239501953125, -0.0221377424895763397216796875, 0.01681856811046600341796875), vec4(0.0009562154300510883331298828125, -0.0145046710968017578125, 0.004523913376033306121826171875, 0.01129058189690113067626953125)) * inp_3_0_0);
    result += (mat4(vec4(0.02804712019860744476318359375, -0.0113771595060825347900390625, 0.007347933948040008544921875, -0.02765919268131256103515625), vec4(0.17502117156982421875, 0.1947229802608489990234375, 0.12392656505107879638671875, 0.14307262003421783447265625), vec4(-0.013111147098243236541748046875, 0.008779481984674930572509765625, -0.009959132410585880279541015625, 0.0057320990599691867828369140625), vec4(0.0284147076308727264404296875, -0.0443634502589702606201171875, 0.0113604925572872161865234375, -0.010027618147432804107666015625)) * inp_3_1_0);
    result += (mat4(vec4(-0.00383852608501911163330078125, 0.011423467658460140228271484375, -0.001149973482824862003326416015625, 0.02438438124954700469970703125), vec4(0.0988815128803253173828125, 0.15951113402843475341796875, 0.01350659690797328948974609375, -0.0023530689068138599395751953125), vec4(0.0612730197608470916748046875, -0.01456873677670955657958984375, -0.011889661662280559539794921875, -0.02375014685094356536865234375), vec4(-0.0261058546602725982666015625, 0.01895884983241558074951171875, 0.011877856217324733734130859375, 0.02267135120928287506103515625)) * inp_3_2_0);
    result += (mat4(vec4(-0.0187218487262725830078125, 0.0339406318962574005126953125, -0.0058633573353290557861328125, -0.000616729375906288623809814453125), vec4(0.187849104404449462890625, 0.0933631360530853271484375, 0.1812813282012939453125, 0.17116941511631011962890625), vec4(0.0124234892427921295166015625, -0.010392724536359310150146484375, 0.01900017261505126953125, -0.01691449992358684539794921875), vec4(-0.035966813564300537109375, 0.0048809838481247425079345703125, 0.011222432367503643035888671875, 0.02300874888896942138671875)) * inp_3_0_1);
    result += (mat4(vec4(0.0173267163336277008056640625, -0.03123717196285724639892578125, 0.0341006405651569366455078125, 0.044671513140201568603515625), vec4(0.151243984699249267578125, 0.21443019807338714599609375, 0.18934388458728790283203125, 0.18356955051422119140625), vec4(-0.000258618849329650402069091796875, 0.008206613361835479736328125, -0.00989242084324359893798828125, -0.010072149336338043212890625), vec4(0.079487942159175872802734375, -0.013292944990098476409912109375, -0.014529488049447536468505859375, 0.0087603144347667694091796875)) * inp_3_1_1);
    result += (mat4(vec4(-0.02995248325169086456298828125, 0.01242422126233577728271484375, -0.02191732265055179595947265625, 0.014153384603559970855712890625), vec4(0.010196945630013942718505859375, 0.054626263678073883056640625, 0.07610724866390228271484375, 0.15059758722782135009765625), vec4(-0.0482689477503299713134765625, 0.015187320299446582794189453125, 0.0039595370180904865264892578125, 0.0198825635015964508056640625), vec4(-0.0347281359136104583740234375, 0.02007861621677875518798828125, 0.02397060208022594451904296875, -0.054023765027523040771484375)) * inp_3_2_1);
    result += (mat4(vec4(0.0183749310672283172607421875, 0.0049652499146759510040283203125, -0.0217515714466571807861328125, -0.02593554556369781494140625), vec4(0.045111961662769317626953125, 0.0600745193660259246826171875, 0.11724878847599029541015625, 0.0545205660164356231689453125), vec4(0.00809709168970584869384765625, -0.009317495860159397125244140625, -0.0305226556956768035888671875, 0.0327385403215885162353515625), vec4(0.01287077367305755615234375, -0.022377662360668182373046875, -0.01836665533483028411865234375, 0.0335293076932430267333984375)) * inp_3_0_2);
    result += (mat4(vec4(0.0267731510102748870849609375, 0.009335391223430633544921875, 0.0232118405401706695556640625, -0.0072314254939556121826171875), vec4(0.19149239361286163330078125, 0.1543223857879638671875, 0.19257082045078277587890625, 0.111077092587947845458984375), vec4(0.02081409655511379241943359375, -0.0065054036676883697509765625, 0.02561042271554470062255859375, -0.007428263314068317413330078125), vec4(-0.01877771317958831787109375, 0.032589785754680633544921875, -0.007143549621105194091796875, -0.009558263234794139862060546875)) * inp_3_1_2);
    result += (mat4(vec4(-0.0161420404911041259765625, -0.01399571634829044342041015625, -0.0245569050312042236328125, -0.01094539463520050048828125), vec4(0.02578237093985080718994140625, 0.047156870365142822265625, 0.0522959567606449127197265625, 0.17307253181934356689453125), vec4(-0.012228171341121196746826171875, -0.00349747971631586551666259765625, 0.0362698100507259368896484375, -0.01724793948233127593994140625), vec4(-0.0063924933783710002899169921875, 0.01875243894755840301513671875, -0.02517914585769176483154296875, -0.023961834609508514404296875)) * inp_3_2_2);
    result += (mat4(vec4(0.0192337818443775177001953125, -0.01516505889594554901123046875, -0.03841404616832733154296875, 0.004495472647249698638916015625), vec4(0.01120425201952457427978515625, 0.0418958403170108795166015625, -0.02101404406130313873291015625, 0.0009775371290743350982666015625), vec4(0.0424233190715312957763671875, 0.012255438603460788726806640625, -0.00074494839645922183990478515625, 0.020523130893707275390625), vec4(0.0348509214818477630615234375, -0.012134074233472347259521484375, 0.0043893880210816860198974609375, -0.001490846392698585987091064453125)) * inp_4_0_0);
    result += (mat4(vec4(0.02878254465758800506591796875, 0.00947025604546070098876953125, -0.015419609844684600830078125, 0.015471757389605045318603515625), vec4(0.00977445207536220550537109375, -0.014652783982455730438232421875, 0.00074635748751461505889892578125, 0.0314514152705669403076171875), vec4(-0.07373566925525665283203125, -0.024669297039508819580078125, -0.01780203916132450103759765625, -0.038696371018886566162109375), vec4(-0.01354165188968181610107421875, -0.01647656224668025970458984375, 0.0235020406544208526611328125, 0.0055448296479880809783935546875)) * inp_4_1_0);
    result += (mat4(vec4(0.0055744461715221405029296875, -0.015607648529112339019775390625, -0.0120734907686710357666015625, 0.0217932164669036865234375), vec4(-0.02563844621181488037109375, -0.006481729447841644287109375, 0.0043253009207546710968017578125, 0.003241398371756076812744140625), vec4(0.01622576452791690826416015625, -0.01833948679268360137939453125, 0.00992094539105892181396484375, 0.04658623039722442626953125), vec4(0.036285005509853363037109375, -0.012757718563079833984375, 0.0166821293532848358154296875, -0.02554272301495075225830078125)) * inp_4_2_0);
    result += (mat4(vec4(0.009313833899796009063720703125, -0.02202371321618556976318359375, 0.0547407157719135284423828125, -0.00464494526386260986328125), vec4(-0.00383282639086246490478515625, -0.00473110377788543701171875, -0.0030217845924198627471923828125, -0.009901582263410091400146484375), vec4(-0.0414425693452358245849609375, 0.0039868545718491077423095703125, -0.00091578648425638675689697265625, -0.0236858911812305450439453125), vec4(-0.04189296066761016845703125, -0.008065431378781795501708984375, -0.001898616203106939792633056640625, 0.034864567220211029052734375)) * inp_4_0_1);
    result += (mat4(vec4(-0.0338507033884525299072265625, -0.0298195295035839080810546875, 0.0442034043371677398681640625, -0.051704250276088714599609375), vec4(-0.0191508717834949493408203125, 0.0388713181018829345703125, -0.01187168620526790618896484375, -0.01490651071071624755859375), vec4(0.087763309478759765625, 0.01040553487837314605712890625, -0.065304420888423919677734375, 0.1010923087596893310546875), vec4(-0.012478060089051723480224609375, 0.030118234455585479736328125, 0.01825592480599880218505859375, -0.0464498288929462432861328125)) * inp_4_1_1);
    result += (mat4(vec4(0.01336366496980190277099609375, 0.05365835130214691162109375, -0.008018861524760723114013671875, -0.045336149632930755615234375), vec4(-0.010505943559110164642333984375, -0.019319571554660797119140625, 0.0120857022702693939208984375, 0.0187469534575939178466796875), vec4(-0.03078921139240264892578125, 0.035555064678192138671875, 0.04863895475864410400390625, -0.060334958136081695556640625), vec4(0.030772030353546142578125, 0.033125720918178558349609375, -0.00359378196299076080322265625, 0.0294854380190372467041015625)) * inp_4_2_1);
    result += (mat4(vec4(0.005134529434144496917724609375, 0.02343607135117053985595703125, -0.0077538597397506237030029296875, 0.00296804844401776790618896484375), vec4(0.03121014125645160675048828125, -0.01614464819431304931640625, -0.0078041912056505680084228515625, -0.000638999976217746734619140625), vec4(0.0038666534237563610076904296875, 0.01305382885038852691650390625, 0.01908532716333866119384765625, 0.0064288252033293247222900390625), vec4(0.0150401778519153594970703125, 0.01105275563895702362060546875, -0.0061197294853627681732177734375, 0.0006443431484512984752655029296875)) * inp_4_0_2);
    result += (mat4(vec4(-0.0277745388448238372802734375, 0.0100804381072521209716796875, -0.00790466554462909698486328125, 0.02584329433739185333251953125), vec4(-0.001809348003007471561431884765625, -0.005256496369838714599609375, 0.01017131470143795013427734375, -0.036257602274417877197265625), vec4(0.007382935844361782073974609375, 0.000710883992724120616912841796875, 0.036759369075298309326171875, -0.054207988083362579345703125), vec4(-0.00330793787725269794464111328125, -0.00749285705387592315673828125, -0.03655135631561279296875, 0.03756262362003326416015625)) * inp_4_1_2);
    result += (mat4(vec4(-0.02029137127101421356201171875, -0.013506724499166011810302734375, -0.009745377115905284881591796875, 0.031590692698955535888671875), vec4(0.00907348655164241790771484375, -0.014500890858471393585205078125, 0.01760455407202243804931640625, 0.006615444086492061614990234375), vec4(-0.01081236638128757476806640625, -0.033496595919132232666015625, -0.03075703419744968414306640625, 0.0036234850995242595672607421875), vec4(-0.0455187745392322540283203125, -0.01831282675266265869140625, -0.01298423297703266143798828125, -0.0355793945491313934326171875)) * inp_4_2_2);
    result += (mat4(vec4(0.02139215357601642608642578125, -0.044811181724071502685546875, -0.025659792125225067138671875, -0.0181159786880016326904296875), vec4(-0.01623439975082874298095703125, -0.00311816786415874958038330078125, 0.004818315617740154266357421875, -0.012093688361346721649169921875), vec4(0.014172713272273540496826171875, 0.0528150685131549835205078125, 0.0442728735506534576416015625, 0.01509608514606952667236328125), vec4(0.030041329562664031982421875, 0.007811759598553180694580078125, -0.04029081761837005615234375, 0.011920343153178691864013671875)) * inp_5_0_0);
    result += (mat4(vec4(0.0039357622154057025909423828125, -0.01677228510379791259765625, 0.0074610407464206218719482421875, 0.02058039791882038116455078125), vec4(0.01278268732130527496337890625, -0.014274959452450275421142578125, -0.013686723075807094573974609375, 0.02012427151203155517578125), vec4(-0.026106528937816619873046875, -0.0620278902351856231689453125, -0.02880627848207950592041015625, 0.01761157624423503875732421875), vec4(-0.0063033686019480228424072265625, -0.009796388447284698486328125, 0.0176346711814403533935546875, 0.02170182205736637115478515625)) * inp_5_1_0);
    result += (mat4(vec4(-0.011269089765846729278564453125, 0.0204950012266635894775390625, 0.00253992690704762935638427734375, 0.00951630808413028717041015625), vec4(0.01024753786623477935791015625, -0.00063749589025974273681640625, -0.005510141141712665557861328125, 0.01015471480786800384521484375), vec4(-0.014088566415011882781982421875, 0.014521845616400241851806640625, -0.01183968596160411834716796875, 0.004684480838477611541748046875), vec4(0.004166807048022747039794921875, -0.01244483329355716705322265625, 0.0064241518266499042510986328125, -0.0235723517835140228271484375)) * inp_5_2_0);
    result += (mat4(vec4(0.04038800299167633056640625, -0.02988148294389247894287109375, -0.05730949342250823974609375, 0.0460869856178760528564453125), vec4(0.01991333253681659698486328125, 0.000706801074557006359100341796875, 0.00027581103495322167873382568359375, 0.04074312746524810791015625), vec4(0.0573937892913818359375, 0.006386735476553440093994140625, -0.02087025530636310577392578125, 0.02037760429084300994873046875), vec4(-0.0048641548492014408111572265625, 0.046745322644710540771484375, 0.009826212190091609954833984375, 0.02760338969528675079345703125)) * inp_5_0_1);
    result += (mat4(vec4(-0.02989213727414608001708984375, 0.01004092581570148468017578125, 0.02823738567531108856201171875, 0.0225973315536975860595703125), vec4(-0.064409144222736358642578125, 0.0589868165552616119384765625, 0.042260944843292236328125, -0.0625514984130859375), vec4(-0.050471894443035125732421875, 0.02182884514331817626953125, 0.0585647262632846832275390625, -0.0548119246959686279296875), vec4(0.0176538787782192230224609375, 0.0075353272259235382080078125, 0.0055531705729663372039794921875, -0.0228729546070098876953125)) * inp_5_1_1);
    result += (mat4(vec4(-0.009040554054081439971923828125, 0.033549360930919647216796875, -0.011932946741580963134765625, -0.0209664665162563323974609375), vec4(-0.0248179323971271514892578125, 0.014737553894519805908203125, 0.00048247390077449381351470947265625, -0.011072206310927867889404296875), vec4(0.0060642263852059841156005859375, -0.04165454208850860595703125, 0.0085063390433788299560546875, -0.0116498135030269622802734375), vec4(-0.0379730500280857086181640625, -0.0500290654599666595458984375, -0.012251582928001880645751953125, 0.010174025781452655792236328125)) * inp_5_2_1);
    result += (mat4(vec4(-0.02201589010655879974365234375, 0.029991172254085540771484375, 0.02581420727074146270751953125, 0.0199784003198146820068359375), vec4(-0.00203818106092512607574462890625, -0.0075192782096564769744873046875, -0.011738085187971591949462890625, -0.0076679163612425327301025390625), vec4(-0.0246288478374481201171875, 0.01716019026935100555419921875, 0.0042316145263612270355224609375, -0.022639743983745574951171875), vec4(-0.025593556463718414306640625, -0.03452576696872711181640625, 0.0214437954127788543701171875, -0.0377961806952953338623046875)) * inp_5_0_2);
    result += (mat4(vec4(-0.02333248592913150787353515625, 0.007570962421596050262451171875, 0.01614137552678585052490234375, -0.019768059253692626953125), vec4(0.01827179081737995147705078125, -0.0035395720042288303375244140625, 0.0181005038321018218994140625, -0.0037530842237174510955810546875), vec4(0.03887091577053070068359375, -0.0212047137320041656494140625, -0.0604587309062480926513671875, 0.022238068282604217529296875), vec4(-0.0024376069195568561553955078125, -0.00252545042894780635833740234375, -0.043418951332569122314453125, -0.010414947755634784698486328125)) * inp_5_1_2);
    result += (mat4(vec4(0.03054548241198062896728515625, -0.01088745705783367156982421875, 0.014306387864053249359130859375, -0.0598537512123584747314453125), vec4(0.0070323920808732509613037109375, -0.0074627553112804889678955078125, -0.0051349219866096973419189453125, -0.00212650350295007228851318359375), vec4(-0.001553447335027158260345458984375, 0.0135330222547054290771484375, 0.005196969024837017059326171875, 0.009838008321821689605712890625), vec4(0.025642193853855133056640625, 0.0471464879810810089111328125, 0.03517480194568634033203125, 0.0229221098124980926513671875)) * inp_5_2_2);
    result += (mat4(vec4(0.0489562116563320159912109375, 0.0334447063505649566650390625, 0.0221621058881282806396484375, 0.02669421397149562835693359375), vec4(0.002124585211277008056640625, -0.005840920843183994293212890625, 0.02209950424730777740478515625, 0.0002869935124181210994720458984375), vec4(0.0506745167076587677001953125, 0.02350269444286823272705078125, 0.02848752774298191070556640625, 0.0317461155354976654052734375), vec4(0.031489469110965728759765625, 0.0362487547099590301513671875, 0.02191245555877685546875, 0.0105715729296207427978515625)) * inp_6_0_0);
    result += (mat4(vec4(-0.0525910072028636932373046875, -0.00179533916525542736053466796875, -0.0504730008542537689208984375, -0.0314317978918552398681640625), vec4(-0.0171565711498260498046875, 0.000803323346190154552459716796875, -0.015072964131832122802734375, 0.01184510253369808197021484375), vec4(-0.09380732476711273193359375, -0.1011718809604644775390625, 0.0056610410101711750030517578125, -0.0040574246086180210113525390625), vec4(0.09849567711353302001953125, 0.046757481992244720458984375, 0.120100550353527069091796875, 0.103599615395069122314453125)) * inp_6_1_0);
    result += (mat4(vec4(-0.03765375912189483642578125, -0.02983298338949680328369140625, -0.011725054122507572174072265625, -0.012807198800146579742431640625), vec4(0.00813714228570461273193359375, 0.00316125922836363315582275390625, -0.01834563352167606353759765625, 0.0287668965756893157958984375), vec4(0.01990053988993167877197265625, -0.026210047304630279541015625, -0.00238328240811824798583984375, -0.02183861844241619110107421875), vec4(0.05705259740352630615234375, 0.0823803246021270751953125, 0.0165099687874317169189453125, 0.002374867908656597137451171875)) * inp_6_2_0);
    result += (mat4(vec4(-0.03115814737975597381591796875, -0.012876451946794986724853515625, 0.02456671185791492462158203125, -0.02507017552852630615234375), vec4(-0.005401919595897197723388671875, 0.04650305211544036865234375, -0.009721301496028900146484375, 0.012948773801326751708984375), vec4(0.0621195733547210693359375, 0.075426705181598663330078125, 0.100731216371059417724609375, 0.16079120337963104248046875), vec4(0.02989028207957744598388671875, 0.02908304147422313690185546875, -0.008166052401065826416015625, 0.0300112850964069366455078125)) * inp_6_0_1);
    result += (mat4(vec4(0.0519496761262416839599609375, 0.0026599355041980743408203125, 0.06839425861835479736328125, 0.03530387580394744873046875), vec4(0.0439278669655323028564453125, -0.02043808437883853912353515625, 0.02317267842590808868408203125, -0.011855767108500003814697265625), vec4(-0.2226860523223876953125, -0.22342284023761749267578125, -0.3383388817310333251953125, -0.348825633525848388671875), vec4(-0.2073769271373748779296875, -0.16748215258121490478515625, -0.149866521358489990234375, -0.15115590393543243408203125)) * inp_6_1_1);
    result += (mat4(vec4(-0.008782758377492427825927734375, 0.031245581805706024169921875, -0.067976109683513641357421875, 0.032580010592937469482421875), vec4(0.013847653754055500030517578125, -0.0512801744043827056884765625, -0.021121792495250701904296875, -0.02862982451915740966796875), vec4(-0.152712523937225341796875, -0.15525944530963897705078125, -0.095321618020534515380859375, -0.094599209725856781005859375), vec4(-0.01723569445312023162841796875, -0.02969184704124927520751953125, -0.0464027822017669677734375, -0.027108810842037200927734375)) * inp_6_2_1);
    result += (mat4(vec4(-0.0077052251435816287994384765625, 0.015624440275132656097412109375, -0.02705115638673305511474609375, 0.01964031159877777099609375), vec4(0.015288925729691982269287109375, 0.0095897614955902099609375, -0.0090826861560344696044921875, -0.0117775611579418182373046875), vec4(0.1119673550128936767578125, 0.101920835673809051513671875, 0.13098807632923126220703125, 0.115257851779460906982421875), vec4(0.02106845378875732421875, 0.01420357637107372283935546875, 0.010398688726127147674560546875, -0.012018552981317043304443359375)) * inp_6_0_2);
    result += (mat4(vec4(0.0025176252238452434539794921875, -0.02154707349836826324462890625, 0.05327944457530975341796875, 0.0363114289939403533935546875), vec4(-0.02947036363184452056884765625, -0.00987879931926727294921875, 0.0047456235624849796295166015625, 0.017005614936351776123046875), vec4(0.20778167247772216796875, 0.15229819715023040771484375, 0.18931435048580169677734375, 0.0252499394118785858154296875), vec4(-0.011741180904209613800048828125, -0.01857517659664154052734375, -0.017983138561248779296875, -0.01838720403611660003662109375)) * inp_6_1_2);
    result += (mat4(vec4(0.03319598734378814697265625, -0.01805482618510723114013671875, -0.008281453512609004974365234375, -0.082182027399539947509765625), vec4(-0.0319230742752552032470703125, 0.02726085484027862548828125, 0.0238960646092891693115234375, -0.01835244707763195037841796875), vec4(0.02097757160663604736328125, 0.0142076425254344940185546875, 0.01884883083403110504150390625, 0.035494029521942138671875), vec4(-0.012022380717098712921142578125, -0.009845198132097721099853515625, -0.00187492859549820423126220703125, -4.8127734771696850657463073730469e-05)) * inp_6_2_2);
    result += (mat4(vec4(0.00916547887027263641357421875, -0.00869895331561565399169921875, -0.02146274782717227935791015625, -0.0208488814532756805419921875), vec4(0.0169308483600616455078125, -0.001851999317295849323272705078125, -0.00262543815188109874725341796875, 0.009120888076722621917724609375), vec4(0.0601573027670383453369140625, -0.004048517905175685882568359375, 0.0052593438886106014251708984375, -0.00622680969536304473876953125), vec4(0.0153950117528438568115234375, -0.02080102823674678802490234375, 0.016654074192047119140625, -0.00918728671967983245849609375)) * inp_7_0_0);
    result += (mat4(vec4(-0.009528175927698612213134765625, -0.0460658185184001922607421875, 0.00282740802504122257232666015625, -0.007030944339931011199951171875), vec4(0.10304532945156097412109375, 0.06103916466236114501953125, 0.063341014087200164794921875, 0.072374083101749420166015625), vec4(0.0136013142764568328857421875, 0.0480850636959075927734375, -0.03105385787785053253173828125, -0.0233377031981945037841796875), vec4(0.02948484010994434356689453125, -0.016950078308582305908203125, 0.0133918263018131256103515625, -0.01912126503884792327880859375)) * inp_7_1_0);
    result += (mat4(vec4(0.032501600682735443115234375, -0.0077987429685890674591064453125, -0.022440113127231597900390625, 0.0121509470045566558837890625), vec4(-0.0329556278884410858154296875, -0.0342797301709651947021484375, -0.0153441615402698516845703125, -0.0426690094172954559326171875), vec4(0.0172208249568939208984375, 0.0221831500530242919921875, -0.011773896403610706329345703125, 0.001618143985979259014129638671875), vec4(-0.0072916434146463871002197265625, -0.005365289747714996337890625, -0.010072157718241214752197265625, 0.029030822217464447021484375)) * inp_7_2_0);
    result += (mat4(vec4(0.02521364577114582061767578125, 0.02245886065065860748291015625, 0.0395045243203639984130859375, -0.02509283460676670074462890625), vec4(0.15036894381046295166015625, 0.02328689210116863250732421875, 0.065974287688732147216796875, -0.0452874042093753814697265625), vec4(0.0167338065803050994873046875, 0.0051259030587971210479736328125, 0.07001157104969024658203125, -0.0315415225923061370849609375), vec4(-0.02124107070267200469970703125, 0.0174322761595249176025390625, -0.01241623423993587493896484375, 0.0007289886125363409519195556640625)) * inp_7_0_1);
    result += (mat4(vec4(-0.0477959699928760528564453125, -0.01853326521813869476318359375, 0.00222177407704293727874755859375, 0.06374125182628631591796875), vec4(0.376034677028656005859375, 0.425168335437774658203125, 0.235038340091705322265625, 0.3698627948760986328125), vec4(-0.2327803671360015869140625, -0.0566078387200832366943359375, 0.0492479167878627777099609375, 0.22647465765476226806640625), vec4(-0.01226315088570117950439453125, 0.0347192101180553436279296875, -0.03088406287133693695068359375, 0.003800560720264911651611328125)) * inp_7_1_1);
    result += (mat4(vec4(-0.0456131994724273681640625, 0.039163060486316680908203125, 0.00418000482022762298583984375, -0.0470364578068256378173828125), vec4(-0.14230324327945709228515625, -0.03966774046421051025390625, -0.1761093437671661376953125, -0.17105536162853240966796875), vec4(0.00477103888988494873046875, -0.082979857921600341796875, -0.001863717683590948581695556640625, -0.0291709415614604949951171875), vec4(-0.0343557409942150115966796875, 0.02194450609385967254638671875, 0.00717580877244472503662109375, -0.015327817760407924652099609375)) * inp_7_2_1);
    result += (mat4(vec4(0.0173491649329662322998046875, 0.0053192223422229290008544921875, -0.009119472466409206390380859375, -0.01632623560726642608642578125), vec4(-0.07863330841064453125, -0.06747533380985260009765625, 0.0182757042348384857177734375, -0.06250609457492828369140625), vec4(0.0290345139801502227783203125, 0.0228837095201015472412109375, -0.008628643117845058441162109375, -0.0024705012328922748565673828125), vec4(-0.009360699914395809173583984375, -0.0025804340839385986328125, 0.02038506232202053070068359375, 0.0037343464791774749755859375)) * inp_7_0_2);
    result += (mat4(vec4(0.010348635725677013397216796875, -0.0312758795917034149169921875, 0.022416286170482635498046875, 0.0429636538028717041015625), vec4(-0.1746719181537628173828125, -0.2233974039554595947265625, -0.0098505131900310516357421875, -0.0455652512609958648681640625), vec4(0.0482957102358341217041015625, 0.01756579242646694183349609375, -0.0865230858325958251953125, -0.071058578789234161376953125), vec4(0.0371506027877330780029296875, -0.01812640018761157989501953125, -0.0421580485999584197998046875, -0.001513898489065468311309814453125)) * inp_7_1_2);
    result += (mat4(vec4(0.010021618567407131195068359375, 0.044416822493076324462890625, -0.02041743509471416473388671875, -0.00114958919584751129150390625), vec4(-0.15771281719207763671875, -0.14838747680187225341796875, -0.17133443057537078857421875, -0.14307828247547149658203125), vec4(0.0427057854831218719482421875, 0.0288033299148082733154296875, 0.011857534758746623992919921875, -0.063277088105678558349609375), vec4(0.00283456477336585521697998046875, -0.011308451183140277862548828125, 0.0382706820964813232421875, 0.008408807218074798583984375)) * inp_7_2_2);
    FragColor = result;
}

