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
    result = vec4(0.080624826252460479736328125, 0.0759379863739013671875, 0.08153219521045684814453125, 0.080970704555511474609375);
    result += (mat4(vec4(-0.01569478213787078857421875, 0.0027984506450593471527099609375, -0.0242136307060718536376953125, -0.00278748129494488239288330078125), vec4(-0.06901563704013824462890625, -0.0472790487110614776611328125, -0.052588649094104766845703125, -0.0397497899830341339111328125), vec4(0.068894527852535247802734375, -0.032260261476039886474609375, 0.02065206877887248992919921875, -0.0383643619716167449951171875), vec4(-0.111187256872653961181640625, -0.01610732637345790863037109375, -0.03024940192699432373046875, 0.0044153868220746517181396484375)) * inp_0_0_0);
    result += (mat4(vec4(-0.03803646564483642578125, -0.0051797074265778064727783203125, 0.02985495142638683319091796875, 0.0256539694964885711669921875), vec4(0.014543795026838779449462890625, -0.01961890049278736114501953125, -0.02613708935678005218505859375, -0.0513283945620059967041015625), vec4(0.01331786997616291046142578125, -0.0032242997549474239349365234375, -0.000930048874579370021820068359375, 0.039514176547527313232421875), vec4(-0.0319650731980800628662109375, -0.08203451335430145263671875, -0.001813101582229137420654296875, -0.0226995609700679779052734375)) * inp_0_1_0);
    result += (mat4(vec4(0.0125724039971828460693359375, -0.02329575084149837493896484375, 0.043874852359294891357421875, 0.033668406307697296142578125), vec4(-0.0042276023887097835540771484375, -0.008066597394645214080810546875, 0.005697793327271938323974609375, 0.010132454335689544677734375), vec4(-0.0046677715145051479339599609375, 0.0241429395973682403564453125, 0.0186405815184116363525390625, 0.00242131762206554412841796875), vec4(-0.0574898160994052886962890625, -0.106680624186992645263671875, -0.011181370355188846588134765625, -0.02514116466045379638671875)) * inp_0_2_0);
    result += (mat4(vec4(0.042177982628345489501953125, -0.01387272775173187255859375, 0.046051256358623504638671875, -0.0122911743819713592529296875), vec4(0.01789895631372928619384765625, 0.039637409150600433349609375, -0.0587015263736248016357421875, -0.013734211213886737823486328125), vec4(-0.02641157992184162139892578125, 0.01698261313140392303466796875, -0.04163610935211181640625, -0.011891915462911128997802734375), vec4(-0.011935279704630374908447265625, 0.02693191729485988616943359375, -0.00284292991273105144500732421875, 0.0292683430016040802001953125)) * inp_0_0_1);
    result += (mat4(vec4(0.0312098227441310882568359375, -0.01806109584867954254150390625, -0.031653665006160736083984375, -0.0490888245403766632080078125), vec4(-0.1159064769744873046875, 0.011412485502660274505615234375, 0.04298071563243865966796875, 0.056303180754184722900390625), vec4(-0.000899645616300404071807861328125, 0.0464050360023975372314453125, 0.054669819772243499755859375, -0.07809661328792572021484375), vec4(0.2106654942035675048828125, 0.2026770114898681640625, 0.2234756946563720703125, 0.2234916985034942626953125)) * inp_0_1_1);
    result += (mat4(vec4(0.004530809819698333740234375, -0.012778992764651775360107421875, -0.0614040195941925048828125, -0.008382764644920825958251953125), vec4(0.038561046123504638671875, 0.00013937809853814542293548583984375, -0.01623102463781833648681640625, 0.045473895967006683349609375), vec4(-0.0190504752099514007568359375, -0.08255334198474884033203125, 0.012290838174521923065185546875, 0.0464433915913105010986328125), vec4(-0.000942758633755147457122802734375, -0.02739557065069675445556640625, -0.01662234403192996978759765625, -0.00980877317488193511962890625)) * inp_0_2_1);
    result += (mat4(vec4(-0.02470924891531467437744140625, -0.0027139014564454555511474609375, -0.0118143074214458465576171875, 0.01545481383800506591796875), vec4(0.070131890475749969482421875, 0.0192970074713230133056640625, 0.13200224936008453369140625, 0.0621792487800121307373046875), vec4(-0.048179782927036285400390625, -0.0028287419117987155914306640625, -0.04407130181789398193359375, 0.02603839151561260223388671875), vec4(0.00295755336992442607879638671875, 0.0174711532890796661376953125, -0.09469892084598541259765625, -0.00413758121430873870849609375)) * inp_0_0_2);
    result += (mat4(vec4(-0.0036395345814526081085205078125, 0.0321861319243907928466796875, -0.0404674746096134185791015625, -0.0130174495279788970947265625), vec4(0.0444813184440135955810546875, 0.01655767858028411865234375, -0.048001579940319061279296875, -0.00884714536368846893310546875), vec4(0.03310655057430267333984375, 0.01525975205004215240478515625, 0.0201221443712711334228515625, 0.02196507342159748077392578125), vec4(0.0488401167094707489013671875, 0.06864394247531890869140625, 0.017042286694049835205078125, 0.02587349154055118560791015625)) * inp_0_1_2);
    result += (mat4(vec4(-0.0076815546490252017974853515625, 0.0398340858519077301025390625, 0.0492928512394428253173828125, 0.01175749115645885467529296875), vec4(0.00305254966951906681060791015625, -0.0065432204864919185638427734375, 0.0204864628612995147705078125, -0.06116278469562530517578125), vec4(-0.00684082508087158203125, 0.0249794684350490570068359375, -0.04353304207324981689453125, -0.0350983776152133941650390625), vec4(0.01332134567201137542724609375, -0.0176003240048885345458984375, -0.0300502218306064605712890625, -0.111782051622867584228515625)) * inp_0_2_2);
    result += (mat4(vec4(-0.0460103340446949005126953125, -0.01501302979886531829833984375, -0.010515757836401462554931640625, 0.001121307839639484882354736328125), vec4(-0.0556429661810398101806640625, -0.050521947443485260009765625, -0.119932152330875396728515625, -0.0494676269590854644775390625), vec4(-0.061786793172359466552734375, 0.0001330256345681846141815185546875, -0.044816724956035614013671875, -0.0001283696037717163562774658203125), vec4(0.02258720807731151580810546875, -0.0383052788674831390380859375, 0.021097838878631591796875, -0.022312648594379425048828125)) * inp_1_0_0);
    result += (mat4(vec4(0.03342710435390472412109375, -0.0326701588928699493408203125, 0.0161960236728191375732421875, 0.011793539859354496002197265625), vec4(0.0020700949244201183319091796875, -0.0461600832641124725341796875, -0.0350621007382869720458984375, -0.0605053193867206573486328125), vec4(0.060393393039703369140625, 0.0816709697246551513671875, -0.02531124092638492584228515625, -0.002272636629641056060791015625), vec4(0.076665468513965606689453125, 0.05155520141124725341796875, 0.0085857845842838287353515625, -0.024108938872814178466796875)) * inp_1_1_0);
    result += (mat4(vec4(0.016282387077808380126953125, 0.028426706790924072265625, -0.010502564720809459686279296875, 0.02580733038485050201416015625), vec4(-0.03008921444416046142578125, 0.034623615443706512451171875, 0.008034485392272472381591796875, 0.01792723871767520904541015625), vec4(0.0043493392877280712127685546875, -0.0509693138301372528076171875, -0.010430329479277133941650390625, -0.0269678533077239990234375), vec4(-0.03871910274028778076171875, -0.113370679318904876708984375, 0.01444286666810512542724609375, -0.078111059963703155517578125)) * inp_1_2_0);
    result += (mat4(vec4(0.0056283003650605678558349609375, -0.0396741144359111785888671875, 0.010664788074791431427001953125, -0.007585466839373111724853515625), vec4(0.0946883857250213623046875, 0.02661243639886379241943359375, 0.11574788391590118408203125, 0.0614015199244022369384765625), vec4(0.08739386498928070068359375, 0.01516290567815303802490234375, -0.0115118585526943206787109375, -0.005265184678137302398681640625), vec4(-0.001403367961756885051727294921875, 0.013589528389275074005126953125, -0.0360057242214679718017578125, -0.02591632492840290069580078125)) * inp_1_0_1);
    result += (mat4(vec4(0.0336226411163806915283203125, 0.028528653085231781005859375, -0.07993490993976593017578125, -0.046238481998443603515625), vec4(0.02563720010221004486083984375, 0.099486529827117919921875, 0.04734759032726287841796875, 0.0111956857144832611083984375), vec4(-0.02710042335093021392822265625, -0.09669528901576995849609375, 0.101576633751392364501953125, -0.001939066336490213871002197265625), vec4(0.02464453317224979400634765625, 0.057714529335498809814453125, -0.0101376883685588836669921875, 0.0574619807302951812744140625)) * inp_1_1_1);
    result += (mat4(vec4(-0.0397848188877105712890625, 0.02623949013650417327880859375, 0.04161788523197174072265625, 0.06516264379024505615234375), vec4(-0.012816007249057292938232421875, -0.0346616767346858978271484375, -0.02023475430905818939208984375, 0.026541374623775482177734375), vec4(-0.0323192439973354339599609375, -0.00974286533892154693603515625, -0.001010144478641450405120849609375, -0.004244647920131683349609375), vec4(-0.032919414341449737548828125, 0.044180117547512054443359375, 0.0026209391653537750244140625, 0.0473157502710819244384765625)) * inp_1_2_1);
    result += (mat4(vec4(0.015907622873783111572265625, -0.0051920753903687000274658203125, 0.078690387308597564697265625, 0.012747295200824737548828125), vec4(-0.0359798409044742584228515625, -0.005703978240489959716796875, -0.009526015259325504302978515625, -0.03196680545806884765625), vec4(0.013329942710697650909423828125, 0.026573441922664642333984375, 0.10629956424236297607421875, 0.04638932645320892333984375), vec4(-0.010341010987758636474609375, 0.00263146101497113704681396484375, -0.023609571158885955810546875, -0.0332999117672443389892578125)) * inp_1_0_2);
    result += (mat4(vec4(-0.0238787233829498291015625, 0.0373980067670345306396484375, -0.06484366953372955322265625, 0.010876834392547607421875), vec4(0.011837120167911052703857421875, -0.00729829259216785430908203125, 0.02397502027451992034912109375, 0.054710440337657928466796875), vec4(0.005134540610015392303466796875, -0.0223966352641582489013671875, -0.0322539843618869781494140625, -0.0170853175222873687744140625), vec4(-0.039209119975566864013671875, -0.02300686948001384735107421875, 0.014672341756522655487060546875, 0.03682847321033477783203125)) * inp_1_1_2);
    result += (mat4(vec4(0.007918246090412139892578125, -0.03118848986923694610595703125, 0.009666915051639080047607421875, -0.06397564709186553955078125), vec4(-0.01731838844716548919677734375, -0.008853298611938953399658203125, -0.0052150120027363300323486328125, -0.03323900699615478515625), vec4(-0.008607259951531887054443359375, 0.0417095720767974853515625, -0.063752822577953338623046875, -0.02201297692954540252685546875), vec4(-0.0061720698140561580657958984375, -0.012168684042990207672119140625, 0.008006111718714237213134765625, 0.0638508498668670654296875)) * inp_1_2_2);
    result += (mat4(vec4(-0.06188802421092987060546875, -0.0545761547982692718505859375, -0.0055244048126041889190673828125, -0.0055283498950302600860595703125), vec4(0.01284281723201274871826171875, -0.0045421388931572437286376953125, 0.03752090036869049072265625, 0.0447475649416446685791015625), vec4(-0.044146753847599029541015625, -0.0430929362773895263671875, -0.0477185137569904327392578125, 0.00024245628446806222200393676757812), vec4(-0.0201981365680694580078125, 0.00873080082237720489501953125, -0.0367932021617889404296875, 0.01482395641505718231201171875)) * inp_2_0_0);
    result += (mat4(vec4(-0.07207892835140228271484375, -0.009919309057295322418212890625, 0.02393241040408611297607421875, 0.07650911808013916015625), vec4(-0.02516105212271213531494140625, -0.01579833216965198516845703125, -0.063558675348758697509765625, -0.0041625951416790485382080078125), vec4(0.02681873552501201629638671875, 0.0561246238648891448974609375, -0.00972770713269710540771484375, 0.02589374966919422149658203125), vec4(0.07903052866458892822265625, 0.0040227021090686321258544921875, -0.0055220737121999263763427734375, -0.0107533633708953857421875)) * inp_2_1_0);
    result += (mat4(vec4(0.01397560350596904754638671875, -0.0506484098732471466064453125, -0.00309674092568457126617431640625, -0.0180597044527530670166015625), vec4(-0.03887863457202911376953125, -0.014867146499454975128173828125, -0.0290589220821857452392578125, -0.0417048074305057525634765625), vec4(-0.0001890503917820751667022705078125, 0.03093143738806247711181640625, 0.005508276633918285369873046875, -0.00208512437529861927032470703125), vec4(0.01023628376424312591552734375, 0.101947434246540069580078125, -0.022671282291412353515625, 0.01583676226437091827392578125)) * inp_2_2_0);
    result += (mat4(vec4(0.013251061551272869110107421875, 0.0337066464126110076904296875, 0.0651557445526123046875, 0.0314351618289947509765625), vec4(0.06986193358898162841796875, -0.047408573329448699951171875, 0.0606376938521862030029296875, -0.0193891786038875579833984375), vec4(-0.020070783793926239013671875, -0.0522109679877758026123046875, -0.02580517344176769256591796875, -0.030004657804965972900390625), vec4(-0.094385527074337005615234375, 0.02690791152417659759521484375, -0.0454058945178985595703125, -0.011626637540757656097412109375)) * inp_2_0_1);
    result += (mat4(vec4(-0.0240242145955562591552734375, -0.15341065824031829833984375, -0.02054920606315135955810546875, -0.0957114696502685546875), vec4(0.18762667477130889892578125, 0.03520582616329193115234375, 0.19959385693073272705078125, 0.036761991679668426513671875), vec4(-0.02125838212668895721435546875, 0.13038925826549530029296875, 0.0510476119816303253173828125, 0.02431200444698333740234375), vec4(0.1134645044803619384765625, -0.23684479296207427978515625, 0.23486603796482086181640625, -0.06053651869297027587890625)) * inp_2_1_1);
    result += (mat4(vec4(0.0075529967434704303741455078125, 0.025691278278827667236328125, 0.060687683522701263427734375, 0.0244986228644847869873046875), vec4(-0.103043325245380401611328125, 0.02344237454235553741455078125, -0.105375252664089202880859375, 0.0580026693642139434814453125), vec4(0.0510463155806064605712890625, -0.01977919973433017730712890625, -0.02388397417962551116943359375, -0.006798989139497280120849609375), vec4(-0.061955280601978302001953125, 0.0536232702434062957763671875, -0.064886189997196197509765625, 0.0424707792699337005615234375)) * inp_2_2_1);
    result += (mat4(vec4(-0.013816587626934051513671875, -0.0241033919155597686767578125, -0.0375445224344730377197265625, -0.0296243913471698760986328125), vec4(0.0528994686901569366455078125, 0.02337936870753765106201171875, 0.058422505855560302734375, 0.0070199421606957912445068359375), vec4(-0.02234895527362823486328125, -0.01281671412289142608642578125, 0.016321003437042236328125, -0.03858004510402679443359375), vec4(0.011045859195291996002197265625, 0.01723670773208141326904296875, -0.0388046167790889739990234375, 0.02179464139044284820556640625)) * inp_2_0_2);
    result += (mat4(vec4(0.008563726209104061126708984375, 0.00354639929719269275665283203125, -0.091330610215663909912109375, -0.04427953064441680908203125), vec4(0.0054252869449555873870849609375, 0.01451228372752666473388671875, 0.00073302187956869602203369140625, -0.064983166754245758056640625), vec4(0.015091289766132831573486328125, -0.075142540037631988525390625, 0.0267441459000110626220703125, 0.01406265795230865478515625), vec4(-0.01634665764868259429931640625, 0.010460316203534603118896484375, 0.05112017691135406494140625, -0.0278093107044696807861328125)) * inp_2_1_2);
    result += (mat4(vec4(-0.02605307102203369140625, -0.02881316840648651123046875, -0.01165269501507282257080078125, -0.0568311773240566253662109375), vec4(-0.0167317427694797515869140625, 0.0257092826068401336669921875, -0.0341621451079845428466796875, 0.0625712573528289794921875), vec4(0.018474809825420379638671875, -0.0033557661809027194976806640625, 0.013304942287504673004150390625, -0.00286014215089380741119384765625), vec4(-0.035926409065723419189453125, 0.00346813909709453582763671875, -0.0417220853269100189208984375, 0.0243182741105556488037109375)) * inp_2_2_2);
    result += (mat4(vec4(-0.0384009666740894317626953125, -0.015297927893698215484619140625, -0.01914916001260280609130859375, -0.01982912234961986541748046875), vec4(0.09696018695831298828125, 0.02550141513347625732421875, 0.0432136915624141693115234375, 0.01944454945623874664306640625), vec4(-0.0518807806074619293212890625, 0.01544819772243499755859375, -0.0235794670879840850830078125, 0.02297189272940158843994140625), vec4(-0.01777283288538455963134765625, -0.005822067148983478546142578125, 0.0003865407197736203670501708984375, 0.008730084635317325592041015625)) * inp_3_0_0);
    result += (mat4(vec4(0.0612806789577007293701171875, 0.03692780435085296630859375, 0.009261601604521274566650390625, -0.0283891260623931884765625), vec4(0.1624459326267242431640625, 0.182978928089141845703125, 0.111735694110393524169921875, 0.13201999664306640625), vec4(0.0045009884051978588104248046875, 0.0014839605428278446197509765625, 0.00997666083276271820068359375, -0.001373088569380342960357666015625), vec4(0.0623475015163421630859375, -0.0263571999967098236083984375, 0.02227887324988842010498046875, 0.00208906759507954120635986328125)) * inp_3_1_0);
    result += (mat4(vec4(0.0004593270714394748210906982421875, 0.00909654796123504638671875, 0.015347617678344249725341796875, 0.02166805975139141082763671875), vec4(0.098393656313419342041015625, 0.1483293473720550537109375, 0.02517394721508026123046875, 0.0140859372913837432861328125), vec4(0.0363187454640865325927734375, -0.0569010861217975616455078125, -0.01617184095084667205810546875, -0.0392659418284893035888671875), vec4(-0.01937703602015972137451171875, 0.0328092835843563079833984375, 0.0208380483090877532958984375, 0.0400510691106319427490234375)) * inp_3_2_0);
    result += (mat4(vec4(-0.10034193098545074462890625, 0.01341462694108486175537109375, -0.0537200011312961578369140625, -0.00108519592322409152984619140625), vec4(0.17464591562747955322265625, 0.09297840297222137451171875, 0.16841475665569305419921875, 0.15655957162380218505859375), vec4(0.0455341972410678863525390625, 0.001881091273389756679534912109375, 0.0323458723723888397216796875, -0.014544802717864513397216796875), vec4(-0.023351125419139862060546875, 0.00374796800315380096435546875, 0.01610217429697513580322265625, 0.02698541991412639617919921875)) * inp_3_0_1);
    result += (mat4(vec4(0.01103194616734981536865234375, -0.02456601522862911224365234375, 0.013464647345244884490966796875, 0.098925389349460601806640625), vec4(0.1461457312107086181640625, 0.20704288780689239501953125, 0.18375575542449951171875, 0.17733822762966156005859375), vec4(-0.0197711400687694549560546875, 0.006344274617731571197509765625, -0.01444264687597751617431640625, -0.001036872039549052715301513671875), vec4(0.0898539125919342041015625, -0.043393649160861968994140625, -0.066733539104461669921875, -0.083627641201019287109375)) * inp_3_1_1);
    result += (mat4(vec4(-0.015101310797035694122314453125, 0.02943312563002109527587890625, -0.01828129030764102935791015625, 0.01232358999550342559814453125), vec4(0.02636371366679668426513671875, 0.063125349581241607666015625, 0.083104409277439117431640625, 0.13859264552593231201171875), vec4(-0.02249170839786529541015625, 0.0469378419220447540283203125, 0.0385574065148830413818359375, 0.084708631038665771484375), vec4(-0.036204516887664794921875, 0.010280595161020755767822265625, 0.02299758233129978179931640625, -0.0498406589031219482421875)) * inp_3_2_1);
    result += (mat4(vec4(0.00867285765707492828369140625, -0.004271226935088634490966796875, -0.055568747222423553466796875, -0.0223636142909526824951171875), vec4(0.054125539958477020263671875, 0.0585175566375255584716796875, 0.111708380281925201416015625, 0.0571697615087032318115234375), vec4(-0.00909200869500637054443359375, 0.0037470771931111812591552734375, -0.0668011605739593505859375, 0.0029258537106215953826904296875), vec4(-0.008782894350588321685791015625, -0.003533671610057353973388671875, -0.01821507327258586883544921875, 0.02638884074985980987548828125)) * inp_3_0_2);
    result += (mat4(vec4(0.0330005772411823272705078125, 0.02311328612267971038818359375, 0.0303166098892688751220703125, -0.00847431086003780364990234375), vec4(0.1752315461635589599609375, 0.14018835127353668212890625, 0.18049316108226776123046875, 0.111770384013652801513671875), vec4(-0.0013588629662990570068359375, -0.01567967422306537628173828125, 0.00037790313945151865482330322265625, -0.00498897396028041839599609375), vec4(-0.044987089931964874267578125, 0.02678562887012958526611328125, 0.00681756623089313507080078125, 0.015628047287464141845703125)) * inp_3_1_2);
    result += (mat4(vec4(-0.0138289816677570343017578125, -0.00337251578457653522491455078125, -0.02402845583856105804443359375, -0.008424562402069568634033203125), vec4(0.033175162971019744873046875, 0.058305300772190093994140625, 0.05766807496547698974609375, 0.1599714457988739013671875), vec4(0.00120138586498796939849853515625, 0.001340697403065860271453857421875, 0.0482618100941181182861328125, -0.04718632996082305908203125), vec4(-0.0057363458909094333648681640625, 0.01814676634967327117919921875, 0.00022737155086360871791839599609375, 0.0073551158420741558074951171875)) * inp_3_2_2);
    result += (mat4(vec4(0.02722440101206302642822265625, 0.006307457573711872100830078125, -0.0428774021565914154052734375, -0.010894079692661762237548828125), vec4(-0.0182055123150348663330078125, 0.061835758388042449951171875, -0.02133344300091266632080078125, 0.006512136198580265045166015625), vec4(0.03518219292163848876953125, 0.02640569023787975311279296875, -0.0194486491382122039794921875, 0.0271136052906513214111328125), vec4(0.0635602772235870361328125, 0.0140982307493686676025390625, 0.02225595526397228240966796875, 0.0046042851172387599945068359375)) * inp_4_0_0);
    result += (mat4(vec4(0.03713147342205047607421875, 0.00200308510102331638336181640625, -0.02898834459483623504638671875, 0.0160530470311641693115234375), vec4(0.03067930601537227630615234375, -0.001629925332963466644287109375, 0.01066089607775211334228515625, 0.0435042344033718109130859375), vec4(-0.0579431056976318359375, 0.0192944295704364776611328125, -0.011360260657966136932373046875, -0.0215558707714080810546875), vec4(-0.00229232315905392169952392578125, -0.0401898324489593505859375, 0.0337304063141345977783203125, -0.00780749879777431488037109375)) * inp_4_1_0);
    result += (mat4(vec4(-0.025998316705226898193359375, -0.02845014072954654693603515625, -0.02218897081911563873291015625, 0.02989807911217212677001953125), vec4(-0.0145098380744457244873046875, 0.01340775005519390106201171875, 0.02735207788646221160888671875, 0.009899966418743133544921875), vec4(0.01323761977255344390869140625, -0.07467879354953765869140625, 0.0320301614701747894287109375, 0.0391700565814971923828125), vec4(0.01582007296383380889892578125, -0.0322807133197784423828125, -0.0051010265015065670013427734375, -0.0500749647617340087890625)) * inp_4_2_0);
    result += (mat4(vec4(-0.00921730138361454010009765625, -0.02436620928347110748291015625, 0.024107538163661956787109375, -0.00347337708808481693267822265625), vec4(0.039826549589633941650390625, 0.01915804482996463775634765625, 0.02499483525753021240234375, -0.0051386062987148761749267578125), vec4(-0.043199501931667327880859375, -0.00193811790086328983306884765625, 0.02006337605416774749755859375, -0.011217868886888027191162109375), vec4(-0.05139230191707611083984375, -0.01302388869225978851318359375, -0.00202015438117086887359619140625, 0.0433778725564479827880859375)) * inp_4_0_1);
    result += (mat4(vec4(-0.013219450600445270538330078125, -0.058527581393718719482421875, 0.099649906158447265625, -0.072588913142681121826171875), vec4(-0.0563815496861934661865234375, 0.025138176977634429931640625, -0.045323945581912994384765625, -0.0289658196270465850830078125), vec4(0.06764066219329833984375, -0.017722137272357940673828125, -0.13748060166835784912109375, 0.07476739585399627685546875), vec4(-0.00151186599396169185638427734375, 0.0621966235339641571044921875, 0.0485773868858814239501953125, -0.01820392720401287078857421875)) * inp_4_1_1);
    result += (mat4(vec4(0.014797505922615528106689453125, 0.070399232208728790283203125, -0.0058429460041224956512451171875, -0.0367656014859676361083984375), vec4(-0.013423363678157329559326171875, -0.066841550171375274658203125, 0.02729724533855915069580078125, 0.01753323338925838470458984375), vec4(-0.012682284228503704071044921875, 0.0636452138423919677734375, 0.04196004569530487060546875, -0.08208610117435455322265625), vec4(0.03504870831966400146484375, 0.0242560096085071563720703125, 0.01758359558880329132080078125, 0.063788466155529022216796875)) * inp_4_2_1);
    result += (mat4(vec4(0.002384056337177753448486328125, 0.02271675504744052886962890625, -0.0336142443120479583740234375, -0.0008642123430036008358001708984375), vec4(0.0289598368108272552490234375, 0.0037310081534087657928466796875, -0.03054270334541797637939453125, -0.008585728704929351806640625), vec4(0.011831934563815593719482421875, 0.00231746095232665538787841796875, 0.0170954056084156036376953125, 0.0058002048172056674957275390625), vec4(0.0158388502895832061767578125, 0.00645316950976848602294921875, -0.0070489309728145599365234375, -0.01281303353607654571533203125)) * inp_4_0_2);
    result += (mat4(vec4(-0.02455512620508670806884765625, 0.00940380431711673736572265625, 0.002709749154746532440185546875, 0.01452881656587123870849609375), vec4(-0.0067531168460845947265625, -0.0438884198665618896484375, -0.009794302284717559814453125, -0.05419881641864776611328125), vec4(0.0140089690685272216796875, -0.0075297723524272441864013671875, 0.0869391262531280517578125, -0.0367125160992145538330078125), vec4(-0.0179002024233341217041015625, -0.0058936807326972484588623046875, -0.07895053923130035400390625, 0.01111406646668910980224609375)) * inp_4_1_2);
    result += (mat4(vec4(-0.010756671428680419921875, -0.000650964677333831787109375, 0.010855237953364849090576171875, 0.064706511795520782470703125), vec4(0.012677825987339019775390625, -0.006566789932548999786376953125, 0.01710407435894012451171875, 0.01801688969135284423828125), vec4(-0.0154588036239147186279296875, -0.0205607004463672637939453125, -0.0311728417873382568359375, 0.003842144273221492767333984375), vec4(-0.0395654626190662384033203125, -0.008114232681691646575927734375, -0.0280207432806491851806640625, -0.056430958211421966552734375)) * inp_4_2_2);
    result += (mat4(vec4(0.0872872769832611083984375, -0.03080497495830059051513671875, 0.00267902319319546222686767578125, -0.0378779470920562744140625), vec4(-0.0248358435928821563720703125, -0.010950190015137195587158203125, 0.0219385735690593719482421875, -0.002334023825824260711669921875), vec4(0.00851405970752239227294921875, 0.07992626726627349853515625, 0.094944335520267486572265625, 0.081131912767887115478515625), vec4(0.065883986651897430419921875, 0.048091150820255279541015625, -0.018180169165134429931640625, 0.008360642008483409881591796875)) * inp_5_0_0);
    result += (mat4(vec4(0.01776917092502117156982421875, -0.0181961543858051300048828125, -0.00361687946133315563201904296875, 0.0175579376518726348876953125), vec4(0.02567948400974273681640625, -0.02396970055997371673583984375, -0.006815084256231784820556640625, 0.01980053819715976715087890625), vec4(-0.0058165914379060268402099609375, -0.104481555521488189697265625, -0.010301028378307819366455078125, 0.0219875238835811614990234375), vec4(-0.0361840166151523590087890625, -0.01700021512806415557861328125, 0.0045723342336714267730712890625, 0.00848773680627346038818359375)) * inp_5_1_0);
    result += (mat4(vec4(-0.02821199782192707061767578125, 0.00302962888963520526885986328125, 0.00367453019134700298309326171875, 0.00622457079589366912841796875), vec4(0.0171012319624423980712890625, 0.00310865254141390323638916015625, 0.00696039386093616485595703125, 0.01972938515245914459228515625), vec4(0.00166721153073012828826904296875, 0.029549531638622283935546875, -0.008848763071000576019287109375, 0.02661099843680858612060546875), vec4(-0.0227491743862628936767578125, -0.0454330332577228546142578125, -0.00317356665618717670440673828125, -0.04005171358585357666015625)) * inp_5_2_0);
    result += (mat4(vec4(0.0546104945242404937744140625, -0.00103374384343624114990234375, -0.04088433086872100830078125, 0.02292437851428985595703125), vec4(0.0369291417300701141357421875, 0.012763707898557186126708984375, -0.0192701704800128936767578125, 0.0390791185200214385986328125), vec4(0.0540826804935932159423828125, 0.0062397639267146587371826171875, -0.085048638284206390380859375, 0.00383863761089742183685302734375), vec4(-0.033044539391994476318359375, 0.042288176715373992919921875, -0.010379473678767681121826171875, 0.03086018748581409454345703125)) * inp_5_0_1);
    result += (mat4(vec4(-0.09084974229335784912109375, -0.0354078896343708038330078125, 0.02082989923655986785888671875, 0.0606750063598155975341796875), vec4(-0.0716610252857208251953125, 0.079369150102138519287109375, 0.0352463312447071075439453125, -0.058033533394336700439453125), vec4(-0.108254216611385345458984375, 0.00041183619759976863861083984375, 0.0434992276132106781005859375, -0.110853947699069976806640625), vec4(0.015691094100475311279296875, -0.00261848955415189266204833984375, -0.0024282387457787990570068359375, -0.0101555772125720977783203125)) * inp_5_1_1);
    result += (mat4(vec4(0.001274211681447923183441162109375, 0.082426406443119049072265625, -0.014293071813881397247314453125, 0.01919527538120746612548828125), vec4(-0.01635689102113246917724609375, 0.01155553199350833892822265625, -0.001897032256238162517547607421875, -0.036553680896759033203125), vec4(0.0264795012772083282470703125, -0.009372123517096042633056640625, 0.0176317505538463592529296875, -0.024018399417400360107421875), vec4(-0.01650092564523220062255859375, -0.008853242732584476470947265625, -0.02230891399085521697998046875, 0.04563014209270477294921875)) * inp_5_2_1);
    result += (mat4(vec4(-0.035190857946872711181640625, 0.015644602477550506591796875, 0.01419864036142826080322265625, 0.0326120443642139434814453125), vec4(-0.01179935596883296966552734375, -0.009746454656124114990234375, -0.0061687990091741085052490234375, -0.0076720644719898700714111328125), vec4(-0.007722518406808376312255859375, -0.0050982423126697540283203125, 0.02127347886562347412109375, -0.025914944708347320556640625), vec4(-0.02334402315318584442138671875, -0.0499749369919300079345703125, 0.065112881362438201904296875, -0.007063613273203372955322265625)) * inp_5_0_2);
    result += (mat4(vec4(-0.010338819585740566253662109375, 0.0086392499506473541259765625, -0.001362871495075523853302001953125, -0.07007066905498504638671875), vec4(0.0117015279829502105712890625, -0.01122541911900043487548828125, 0.0056247371248900890350341796875, 0.0077986479736864566802978515625), vec4(0.0394257791340351104736328125, -0.014488254673779010772705078125, -0.081248916685581207275390625, 0.01370792090892791748046875), vec4(0.012991226278245449066162109375, -0.009342794306576251983642578125, -0.0365142524242401123046875, -0.01715276204049587249755859375)) * inp_5_1_2);
    result += (mat4(vec4(0.0048228004015982151031494140625, -0.02190444432199001312255859375, 0.02131859399378299713134765625, -0.0554315745830535888671875), vec4(0.0052957613952457904815673828125, -0.013873913325369358062744140625, -0.010850154794752597808837890625, -0.0026140357367694377899169921875), vec4(0.00029307100339792668819427490234375, 0.01847839169204235076904296875, 0.0037935669533908367156982421875, 0.0157884545624256134033203125), vec4(0.02820000611245632171630859375, 0.035865701735019683837890625, 0.0331211872398853302001953125, -0.00887786038219928741455078125)) * inp_5_2_2);
    result += (mat4(vec4(0.0428059883415699005126953125, 0.0771290361881256103515625, 0.0412563122808933258056640625, 0.0560129396617412567138671875), vec4(0.005491164512932300567626953125, 0.00257636443711817264556884765625, 0.045468591153621673583984375, 0.035288684070110321044921875), vec4(0.02263878844678401947021484375, 0.0225858204066753387451171875, 0.0076958998106420040130615234375, 0.0321933887898921966552734375), vec4(0.0124913491308689117431640625, 0.02596615813672542572021484375, 0.02085662074387073516845703125, 0.01668893359601497650146484375)) * inp_6_0_0);
    result += (mat4(vec4(0.010881702415645122528076171875, 0.02143165282905101776123046875, -0.04042248427867889404296875, -0.03282199800014495849609375), vec4(-0.00880170427262783050537109375, 0.0382491685450077056884765625, -0.0052108145318925380706787109375, 0.0411198101937770843505859375), vec4(-0.115239210426807403564453125, -0.07374270260334014892578125, -0.0175674445927143096923828125, -0.02019863389432430267333984375), vec4(0.06314335763454437255859375, 0.01091334410011768341064453125, 0.1225502490997314453125, 0.09774900972843170166015625)) * inp_6_1_0);
    result += (mat4(vec4(-0.083623945713043212890625, -0.079194389283657073974609375, -0.016129337251186370849609375, -0.05759261548519134521484375), vec4(0.00818532519042491912841796875, 0.02797715924680233001708984375, -0.01374571584165096282958984375, 0.0466209240257740020751953125), vec4(-0.00312401540577411651611328125, -0.034476496279239654541015625, -0.013716545887291431427001953125, -0.01014728657901287078857421875), vec4(0.0308440625667572021484375, 0.0583868324756622314453125, 0.0246834121644496917724609375, 0.01925472915172576904296875)) * inp_6_2_0);
    result += (mat4(vec4(-0.012459126301109790802001953125, -0.0346234142780303955078125, 0.011595972813665866851806640625, -0.051216356456279754638671875), vec4(-0.013720241375267505645751953125, 0.048272944986820220947265625, -0.02672898769378662109375, 0.02648293972015380859375), vec4(0.0082483179867267608642578125, 0.06864796578884124755859375, 0.0194788686931133270263671875, 0.103171758353710174560546875), vec4(-0.02080660872161388397216796875, 0.01727114431560039520263671875, -0.0062673478387296199798583984375, 0.042536981403827667236328125)) * inp_6_0_1);
    result += (mat4(vec4(0.0603828020393848419189453125, 0.0326641760766506195068359375, 0.0414241589605808258056640625, -0.021853961050510406494140625), vec4(0.0412091501057147979736328125, -0.06324781477451324462890625, 0.0483480654656887054443359375, -0.027418322861194610595703125), vec4(-0.2234942615032196044921875, -0.14454090595245361328125, -0.3687957227230072021484375, -0.3055885136127471923828125), vec4(-0.24273908138275146484375, -0.1807064712047576904296875, -0.10684777796268463134765625, -0.0949313342571258544921875)) * inp_6_1_1);
    result += (mat4(vec4(-0.0028041857294738292694091796875, 0.0558328740298748016357421875, -0.0371027849614620208740234375, 0.121840693056583404541015625), vec4(-0.00212629674933850765228271484375, -0.069504462182521820068359375, -0.03102726675570011138916015625, -0.0103461556136608123779296875), vec4(-0.117879278957843780517578125, -0.110787399113178253173828125, -0.095293782651424407958984375, -0.093897752463817596435546875), vec4(-0.03117965161800384521484375, -0.063009344041347503662109375, -0.03082160092890262603759765625, -0.004812308587133884429931640625)) * inp_6_2_1);
    result += (mat4(vec4(-0.01850303448736667633056640625, 0.00130633474327623844146728515625, -0.0377714075148105621337890625, -0.014643274247646331787109375), vec4(0.014593402855098247528076171875, 0.00875504314899444580078125, -0.0337269864976406097412109375, -0.01961792446672916412353515625), vec4(0.098692826926708221435546875, 0.095323376357555389404296875, 0.084463067352771759033203125, 0.107532031834125518798828125), vec4(0.0113506056368350982666015625, 0.01524613797664642333984375, -0.00219374080188572406768798828125, -0.00185286998748779296875)) * inp_6_0_2);
    result += (mat4(vec4(0.0055918158032000064849853515625, -0.01805030368268489837646484375, 0.073187001049518585205078125, 0.0570735149085521697998046875), vec4(-0.03333832323551177978515625, -0.00328229553997516632080078125, -0.0027819313108921051025390625, 0.015201170928776264190673828125), vec4(0.1522028148174285888671875, 0.13423840701580047607421875, 0.0798601806163787841796875, 0.0263440944254398345947265625), vec4(-0.0218832008540630340576171875, -0.005528165958821773529052734375, -0.03098421357572078704833984375, 0.0043999548070132732391357421875)) * inp_6_1_2);
    result += (mat4(vec4(0.006118512712419033050537109375, -0.0397960506379604339599609375, -0.009951780550181865692138671875, -0.093404121696949005126953125), vec4(-0.00256212055683135986328125, 0.00528988800942897796630859375, 0.02069726027548313140869140625, -0.111327491700649261474609375), vec4(0.02310094796121120452880859375, 0.0494136773049831390380859375, -0.015248753130435943603515625, 0.0182004310190677642822265625), vec4(-0.00425359420478343963623046875, -0.01883110590279102325439453125, 0.0009874147363007068634033203125, -0.0199379436671733856201171875)) * inp_6_2_2);
    result += (mat4(vec4(0.03005279414355754852294921875, 0.010352619923651218414306640625, -0.0028822342865169048309326171875, -0.0184382237493991851806640625), vec4(0.0418243147432804107666015625, 0.01637586019933223724365234375, 0.0053564570844173431396484375, 0.010197081603109836578369140625), vec4(0.0750037729740142822265625, -0.012366087175905704498291015625, 0.009356775321066379547119140625, -0.0159110724925994873046875), vec4(-0.0052733258344233036041259765625, -0.0365278385579586029052734375, -0.0066323135979473590850830078125, -0.01602120883762836456298828125)) * inp_7_0_0);
    result += (mat4(vec4(-0.054528705775737762451171875, -0.05146931111812591552734375, 0.00871202535927295684814453125, -0.0183160267770290374755859375), vec4(0.07739783823490142822265625, 0.10553301870822906494140625, 0.0421597324311733245849609375, 0.0902672708034515380859375), vec4(0.0348781086504459381103515625, 0.098147816956043243408203125, -0.0397968254983425140380859375, -0.0235872603952884674072265625), vec4(0.038298763334751129150390625, -0.004718371666967868804931640625, 0.0392412878572940826416015625, -0.00813957117497920989990234375)) * inp_7_1_0);
    result += (mat4(vec4(0.02500318549573421478271484375, -0.0369074679911136627197265625, 0.0016937735490500926971435546875, 0.01366415061056613922119140625), vec4(-0.043681018054485321044921875, -0.01800868473947048187255859375, -0.011148440651595592498779296875, -0.01693745143711566925048828125), vec4(0.010985529981553554534912109375, 0.0357544459402561187744140625, -0.01305817626416683197021484375, 0.008777089416980743408203125), vec4(0.01256156899034976959228515625, -0.001180312712676823139190673828125, 0.011522383429110050201416015625, 0.0498874522745609283447265625)) * inp_7_2_0);
    result += (mat4(vec4(-0.00267823156900703907012939453125, 0.037811569869518280029296875, 0.0431103073060512542724609375, -0.006993307732045650482177734375), vec4(0.157487392425537109375, 0.0315571539103984832763671875, 0.0867888927459716796875, -0.02030418254435062408447265625), vec4(2.7150330424774438142776489257812e-05, -0.0065343393944203853607177734375, 0.10165305435657501220703125, -0.0224694125354290008544921875), vec4(-0.0310185216367244720458984375, 0.01452057622373104095458984375, -0.026857785880565643310546875, 0.008386620320379734039306640625)) * inp_7_0_1);
    result += (mat4(vec4(-0.05373026430606842041015625, 0.0050318292342126369476318359375, 0.0329960882663726806640625, 0.13951204717159271240234375), vec4(0.2957425415515899658203125, 0.41569364070892333984375, 0.20012223720550537109375, 0.3806968033313751220703125), vec4(-0.248211383819580078125, -0.065559290349483489990234375, 0.062292993068695068359375, 0.25441455841064453125), vec4(0.089019395411014556884765625, 0.1050566732883453369140625, -0.02401998825371265411376953125, 0.002112406305968761444091796875)) * inp_7_1_1);
    result += (mat4(vec4(-0.0271153710782527923583984375, 0.02164157666265964508056640625, 0.0059523866511881351470947265625, -0.077038921415805816650390625), vec4(-0.129258632659912109375, 0.0164073072373867034912109375, -0.1274609267711639404296875, -0.07720248401165008544921875), vec4(0.00296872784383594989776611328125, -0.080125875771045684814453125, -0.004832494072616100311279296875, -0.02759414352476596832275390625), vec4(-0.069550335407257080078125, -0.02906800247728824615478515625, -0.0059212408959865570068359375, -0.076675496995449066162109375)) * inp_7_2_1);
    result += (mat4(vec4(0.012836159206926822662353515625, 0.009362633340060710906982421875, -0.02696168981492519378662109375, -0.011232103221118450164794921875), vec4(-0.084095776081085205078125, -0.06843028962612152099609375, 0.03533937036991119384765625, -0.0319785140454769134521484375), vec4(0.033475108444690704345703125, 0.016926370561122894287109375, -0.003576709888875484466552734375, 0.001023410703055560588836669921875), vec4(-0.0062344386242330074310302734375, 0.00303140492178499698638916015625, 0.0317560136318206787109375, 0.0169621817767620086669921875)) * inp_7_0_2);
    result += (mat4(vec4(0.008978896774351596832275390625, -0.0076125650666654109954833984375, 0.00298752612434327602386474609375, 0.01281965710222721099853515625), vec4(-0.1591086089611053466796875, -0.16312555968761444091796875, 0.0314790196716785430908203125, 0.0468475818634033203125), vec4(0.02754689753055572509765625, 0.005972656421363353729248046875, -0.1108415126800537109375, -0.070378862321376800537109375), vec4(-0.012980756349861621856689453125, -0.033751003444194793701171875, -0.069006092846393585205078125, -0.0126285962760448455810546875)) * inp_7_1_2);
    result += (mat4(vec4(0.010006696917116641998291015625, 0.03273279964923858642578125, -0.0468017756938934326171875, -0.035235464572906494140625), vec4(-0.12791584432125091552734375, -0.1162712574005126953125, -0.16093741357326507568359375, -0.096156947314739227294921875), vec4(0.040230624377727508544921875, 0.02275229431688785552978515625, 0.02027641423046588897705078125, -0.055750168859958648681640625), vec4(0.0103721059858798980712890625, -0.009365253150463104248046875, 0.0378934480249881744384765625, 0.01415652595460414886474609375)) * inp_7_2_2);
    FragColor = result;
}

