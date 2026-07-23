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
    result = vec4(0.089471466839313507080078125, 0.085281752049922943115234375, 0.091438971459865570068359375, 0.088739715516567230224609375);
    result += (mat4(vec4(-0.03000459261238574981689453125, -0.001573147601447999477386474609375, -0.02915460802614688873291015625, -0.003900435753166675567626953125), vec4(-0.062711097300052642822265625, -0.0355052538216114044189453125, -0.0342159532010555267333984375, -0.0227489769458770751953125), vec4(0.07005210220813751220703125, -0.015362207777798175811767578125, 0.02759041078388690948486328125, -0.02064736746251583099365234375), vec4(-0.1199124157428741455078125, -0.0122782550752162933349609375, -0.0359040535986423492431640625, 0.004582784138619899749755859375)) * inp_0_0_0);
    result += (mat4(vec4(-0.005811996757984161376953125, 0.006544976495206356048583984375, 0.040359534323215484619140625, 0.0410606376826763153076171875), vec4(0.03984735906124114990234375, -0.000801212037913501262664794921875, -0.0172830708324909210205078125, -0.02166009508073329925537109375), vec4(0.004455645568668842315673828125, 0.010959069244563579559326171875, 0.007816643454134464263916015625, 0.0521177984774112701416015625), vec4(-0.03104832582175731658935546875, -0.088039398193359375, -0.00384330726228654384613037109375, -0.03119965828955173492431640625)) * inp_0_1_0);
    result += (mat4(vec4(0.00023577544197905808687210083007812, -0.013563566841185092926025390625, 0.0362644605338573455810546875, 0.0357907004654407501220703125), vec4(-0.00445470400154590606689453125, -0.02065762691199779510498046875, 0.007147329859435558319091796875, 0.00655157864093780517578125), vec4(-0.0171710066497325897216796875, 0.0040801600553095340728759765625, 0.015145936049520969390869140625, 0.0040100035257637500762939453125), vec4(-0.06372798979282379150390625, -0.114486582577228546142578125, -0.0091114155948162078857421875, -0.010646396316587924957275390625)) * inp_0_2_0);
    result += (mat4(vec4(0.0322535745799541473388671875, -0.01423404552042484283447265625, 0.0418392084538936614990234375, -0.0158660225570201873779296875), vec4(0.009826364926993846893310546875, 0.042421527206897735595703125, -0.0606820918619632720947265625, -0.01841671578586101531982421875), vec4(-0.0232053101062774658203125, 0.017201416194438934326171875, -0.02471816726028919219970703125, 0.014000974595546722412109375), vec4(-0.00340076722204685211181640625, 0.0400629937648773193359375, -0.00168742355890572071075439453125, 0.03364701569080352783203125)) * inp_0_0_1);
    result += (mat4(vec4(0.02241647429764270782470703125, -0.005477607250213623046875, -0.03901748359203338623046875, -0.02597216330468654632568359375), vec4(-0.1134684085845947265625, 0.030732162296772003173828125, 0.054749675095081329345703125, 0.05176399648189544677734375), vec4(-0.0566101484000682830810546875, 0.0355735532939434051513671875, 0.0465254001319408416748046875, -0.083303846418857574462890625), vec4(0.21980492770671844482421875, 0.20747880637645721435546875, 0.2375286519527435302734375, 0.2171056270599365234375)) * inp_0_1_1);
    result += (mat4(vec4(-0.00828533805906772613525390625, -0.03040992282330989837646484375, -0.055990159511566162109375, -0.02005938626825809478759765625), vec4(0.02544464357197284698486328125, 0.017813868820667266845703125, -0.014549556188285350799560546875, 0.0324420630931854248046875), vec4(0.0083887614309787750244140625, -0.0838162899017333984375, -0.001609352068044245243072509765625, 0.0131145007908344268798828125), vec4(-0.0006469828658737242221832275390625, -0.02840504236519336700439453125, -0.0204089768230915069580078125, -0.016582667827606201171875)) * inp_0_2_1);
    result += (mat4(vec4(-0.00875199772417545318603515625, -0.004238978959619998931884765625, 0.01928975619375705718994140625, 0.013751824386417865753173828125), vec4(0.0456531383097171783447265625, -0.006700067780911922454833984375, 0.114347346127033233642578125, 0.037455685436725616455078125), vec4(-0.0282762087881565093994140625, -0.018014557659626007080078125, -0.0391377098858356475830078125, 0.020905874669551849365234375), vec4(0.011642546392977237701416015625, 0.02039049006998538970947265625, -0.08799903094768524169921875, 0.0021931533701717853546142578125)) * inp_0_0_2);
    result += (mat4(vec4(-0.015526485629379749298095703125, 0.02794571220874786376953125, -0.05748678743839263916015625, -0.026817478239536285400390625), vec4(0.03072939254343509674072265625, -0.0214913673698902130126953125, -0.0443052947521209716796875, -0.02061589993536472320556640625), vec4(0.0400974713265895843505859375, 0.03104873932898044586181640625, 0.00283493124879896640777587890625, 0.02206426672637462615966796875), vec4(0.0479533113539218902587890625, 0.0631479918956756591796875, 0.02467119507491588592529296875, 0.02221779711544513702392578125)) * inp_0_1_2);
    result += (mat4(vec4(0.014568868093192577362060546875, 0.03196687996387481689453125, 0.0467223189771175384521484375, 0.0040951645933091640472412109375), vec4(0.012573304586112499237060546875, -0.00384778925217688083648681640625, 0.00512544251978397369384765625, -0.03141434490680694580078125), vec4(0.0015838607214391231536865234375, 0.01992151699960231781005859375, -0.027218975126743316650390625, -0.048833064734935760498046875), vec4(0.01543158106505870819091796875, -0.008320842869579792022705078125, -0.03107868693768978118896484375, -0.1259067952632904052734375)) * inp_0_2_2);
    result += (mat4(vec4(-0.0330698750913143157958984375, -0.02130022831261157989501953125, -0.0065187686122953891754150390625, -0.00994980335235595703125), vec4(-0.0567273981869220733642578125, -0.0381852127611637115478515625, -0.0933867990970611572265625, -0.0252855718135833740234375), vec4(-0.08906452357769012451171875, -0.008913687430322170257568359375, -0.0540489740669727325439453125, -0.013139341957867145538330078125), vec4(0.02559007145464420318603515625, -0.0240320861339569091796875, 0.0224589593708515167236328125, -0.016094036400318145751953125)) * inp_1_0_0);
    result += (mat4(vec4(0.01965732872486114501953125, -0.030300803482532501220703125, 0.005920781753957271575927734375, -0.00120023102499544620513916015625), vec4(0.02407048456370830535888671875, -0.0428439266979694366455078125, -0.02971685118973255157470703125, -0.03886257112026214599609375), vec4(0.063531450927257537841796875, 0.071281373500823974609375, -0.010882280766963958740234375, 0.00990661419928073883056640625), vec4(0.07798312604427337646484375, 0.049421928822994232177734375, 0.000943963997997343540191650390625, -0.02330141700804233551025390625)) * inp_1_1_0);
    result += (mat4(vec4(0.0167588181793689727783203125, 0.038578949868679046630859375, -0.0158915221691131591796875, 0.01971105299890041351318359375), vec4(-0.00948983617126941680908203125, 0.0601021833717823028564453125, 0.0305379964411258697509765625, 0.0214889608323574066162109375), vec4(0.0041876132600009441375732421875, -0.0373268425464630126953125, -0.0144893713295459747314453125, -0.015368507243692874908447265625), vec4(-0.019683472812175750732421875, -0.09663282334804534912109375, 0.02046945504844188690185546875, -0.074413217604160308837890625)) * inp_1_2_0);
    result += (mat4(vec4(-0.0033885813318192958831787109375, -0.0259599499404430389404296875, 0.014750893227756023406982421875, -0.008582585491240024566650390625), vec4(0.07623414695262908935546875, -0.000685252249240875244140625, 0.091273359954357147216796875, 0.0232906229794025421142578125), vec4(0.065328158438205718994140625, -0.001775839948095381259918212890625, -0.02377736382186412811279296875, -0.0212952792644500732421875), vec4(-0.03090121038258075714111328125, 0.0028729760088026523590087890625, -0.039347998797893524169921875, -0.0307717658579349517822265625)) * inp_1_0_1);
    result += (mat4(vec4(0.0424208901822566986083984375, 0.01316819153726100921630859375, -0.085432581603527069091796875, -0.0464684478938579559326171875), vec4(0.02453170157968997955322265625, 0.085784666240215301513671875, 0.02623346261680126190185546875, 0.007708397693932056427001953125), vec4(4.6293622290249913930892944335938e-05, -0.0689819157123565673828125, 0.1185321509838104248046875, -0.00368036446161568164825439453125), vec4(0.0542502291500568389892578125, 0.0586393214762210845947265625, 0.001600030693225562572479248046875, 0.056664638221263885498046875)) * inp_1_1_1);
    result += (mat4(vec4(-0.02986605279147624969482421875, 0.0143289007246494293212890625, 0.0460473857820034027099609375, 0.072515152394771575927734375), vec4(-0.020787842571735382080078125, -0.06943963468074798583984375, -0.01805937848985195159912109375, 0.001742784283123910427093505859375), vec4(-0.01936064846813678741455078125, 0.0118170715868473052978515625, 0.001782098435796797275543212890625, 0.012173173017799854278564453125), vec4(-0.0429398603737354278564453125, 0.02635039575397968292236328125, 0.01664430089294910430908203125, 0.0391174815595149993896484375)) * inp_1_2_1);
    result += (mat4(vec4(0.019943140447139739990234375, 0.00283487397246062755584716796875, 0.068743936717510223388671875, 0.009670533239841461181640625), vec4(-0.0306189619004726409912109375, 0.001108278636820614337921142578125, -0.00844968669116497039794921875, -0.0236794911324977874755859375), vec4(0.02491906844079494476318359375, 0.0275562219321727752685546875, 0.112390823662281036376953125, 0.02777690626680850982666015625), vec4(-0.010388381779193878173828125, 0.008914328180253505706787109375, -0.01715432107448577880859375, -0.02186850644648075103759765625)) * inp_1_0_2);
    result += (mat4(vec4(-0.0460128076374530792236328125, 0.0268299616873264312744140625, -0.07673378288745880126953125, 0.0061430302448570728302001953125), vec4(0.00892028398811817169189453125, 0.00952053628861904144287109375, 0.0036837756633758544921875, 0.06804431974887847900390625), vec4(-0.011016729287803173065185546875, -0.02504799701273441314697265625, -0.04778969287872314453125, 0.00180507753975689411163330078125), vec4(-0.0451301299035549163818359375, -0.0181291736662387847900390625, 0.02149771712720394134521484375, 0.0314537249505519866943359375)) * inp_1_1_2);
    result += (mat4(vec4(0.0168295986950397491455078125, -0.009190647862851619720458984375, 0.02493864856660366058349609375, -0.0334746949374675750732421875), vec4(-0.012181541882455348968505859375, -0.00696296989917755126953125, -0.00462359748780727386474609375, -0.0405531488358974456787109375), vec4(-0.007550618611276149749755859375, 0.02452303655445575714111328125, -0.0550126396119594573974609375, -0.04703639447689056396484375), vec4(-0.01516141556203365325927734375, -0.012657382525503635406494140625, -0.01675429753959178924560546875, 0.04227173328399658203125)) * inp_1_2_2);
    result += (mat4(vec4(-0.061303444206714630126953125, -0.0466129444539546966552734375, -0.0044034072197973728179931640625, -0.012718833982944488525390625), vec4(-0.0006514919805340468883514404296875, -0.01949307881295680999755859375, 0.0112570263445377349853515625, 0.02354098856449127197265625), vec4(-0.051233433187007904052734375, -0.0489810965955257415771484375, -0.035455368459224700927734375, -0.0061424667946994304656982421875), vec4(-0.0063429153524339199066162109375, 0.01593084074556827545166015625, -0.02596925385296344757080078125, 0.015219801105558872222900390625)) * inp_2_0_0);
    result += (mat4(vec4(-0.066970527172088623046875, -0.01865489594638347625732421875, 0.014841176569461822509765625, 0.0671598017215728759765625), vec4(-0.035441212356090545654296875, -0.032564453780651092529296875, -0.06103901565074920654296875, -0.002078399993479251861572265625), vec4(0.0392485558986663818359375, 0.040309734642505645751953125, -0.00114846206270158290863037109375, 0.0276442430913448333740234375), vec4(0.077349357306957244873046875, 0.01050586439669132232666015625, 0.00219793780706822872161865234375, -0.0043682153336703777313232421875)) * inp_2_1_0);
    result += (mat4(vec4(0.01638557948172092437744140625, -0.0557547770440578460693359375, 0.0025129714049398899078369140625, -0.02292790822684764862060546875), vec4(-0.02293035201728343963623046875, -0.006136692129075527191162109375, -0.01869987510144710540771484375, -0.03512434661388397216796875), vec4(0.0221594609320163726806640625, 0.034975238144397735595703125, 0.019061081111431121826171875, 0.000551717239432036876678466796875), vec4(0.023221381008625030517578125, 0.107212729752063751220703125, -0.01491654850542545318603515625, 0.028449617326259613037109375)) * inp_2_2_0);
    result += (mat4(vec4(0.0303790532052516937255859375, 0.0373634509742259979248046875, 0.057160563766956329345703125, 0.01064181886613368988037109375), vec4(0.098208270967006683349609375, -0.0218569338321685791015625, 0.0814452469348907470703125, -0.001858155825175344944000244140625), vec4(-0.013343655504286289215087890625, -0.04418681561946868896484375, -0.0098746903240680694580078125, -0.0178918503224849700927734375), vec4(-0.081915564835071563720703125, 0.02763872779905796051025390625, -0.0352164208889007568359375, 0.0012080851010978221893310546875)) * inp_2_0_1);
    result += (mat4(vec4(0.0365141518414020538330078125, -0.12772016227245330810546875, -0.02261582203209400177001953125, -0.10011278092861175537109375), vec4(0.1316848099231719970703125, 0.01716103218495845794677734375, 0.16832812130451202392578125, 0.00370559538714587688446044921875), vec4(-0.0317037105560302734375, 0.12676365673542022705078125, 0.0364642404019832611083984375, 0.008009451441466808319091796875), vec4(0.093230508267879486083984375, -0.23666603863239288330078125, 0.218922078609466552734375, -0.0553032718598842620849609375)) * inp_2_1_1);
    result += (mat4(vec4(0.040133200585842132568359375, 0.085334889590740203857421875, 0.06287609040737152099609375, 0.0446793697774410247802734375), vec4(-0.09481298923492431640625, 0.02349982596933841705322265625, -0.101405791938304901123046875, 0.06478996574878692626953125), vec4(0.0251635350286960601806640625, -0.0174153111875057220458984375, -0.034384287893772125244140625, -0.0130697190761566162109375), vec4(-0.077890507876873016357421875, 0.01981684379279613494873046875, -0.073962204158306121826171875, 0.02121429145336151123046875)) * inp_2_2_1);
    result += (mat4(vec4(-0.01631989143788814544677734375, -0.0158390961587429046630859375, -0.02775838039815425872802734375, -0.02830739133059978485107421875), vec4(0.0345713011920452117919921875, 0.0338288731873035430908203125, 0.0517279691994190216064453125, 0.012289901264011859893798828125), vec4(-0.004635584540665149688720703125, 0.001004229299724102020263671875, 0.0163741409778594970703125, -0.0087922848761081695556640625), vec4(0.008044105954468250274658203125, 0.013964931480586528778076171875, -0.0322337113320827484130859375, 0.0119394771754741668701171875)) * inp_2_0_2);
    result += (mat4(vec4(0.0114667378365993499755859375, -0.00265092984773218631744384765625, -0.0621484406292438507080078125, -0.041826032102108001708984375), vec4(-0.0057522612623870372772216796875, -0.0004082489176653325557708740234375, -0.0172416754066944122314453125, -0.099167525768280029296875), vec4(0.02221773378551006317138671875, -0.074440412223339080810546875, 0.0057829194702208042144775390625, 0.015180029906332492828369140625), vec4(-0.015362615697085857391357421875, 0.01534940488636493682861328125, 0.054561935365200042724609375, -0.02060885913670063018798828125)) * inp_2_1_2);
    result += (mat4(vec4(-0.0154699869453907012939453125, -0.009818769060075283050537109375, -0.014161549508571624755859375, -0.023090012371540069580078125), vec4(-0.01628779061138629913330078125, 0.034321449697017669677734375, -0.0436260588467121124267578125, 0.065233789384365081787109375), vec4(0.0058474130928516387939453125, -0.01584874279797077178955078125, 0.0023719849996268749237060546875, -0.00699114240705966949462890625), vec4(-0.0348952449858188629150390625, 0.0043146871030330657958984375, -0.039997927844524383544921875, 0.0333858542144298553466796875)) * inp_2_2_2);
    result += (mat4(vec4(-0.0361653231084346771240234375, -0.0070419241674244403839111328125, -0.012538892216980457305908203125, -0.0143449045717716217041015625), vec4(0.09652535617351531982421875, 0.02022203989326953887939453125, 0.0381578244268894195556640625, 0.011500813066959381103515625), vec4(-0.0436819456517696380615234375, 0.0024758838117122650146484375, -0.0302429012954235076904296875, 0.00990244559943675994873046875), vec4(0.0013969582505524158477783203125, -0.013335811905562877655029296875, -0.010550402104854583740234375, -0.0056430525146424770355224609375)) * inp_3_0_0);
    result += (mat4(vec4(0.0448997914791107177734375, 0.0271130464971065521240234375, 0.012969342060387134552001953125, -0.01127886585891246795654296875), vec4(0.17044413089752197265625, 0.1890238821506500244140625, 0.11825375258922576904296875, 0.137087345123291015625), vec4(0.00378215522505342960357666015625, -0.0008746408275328576564788818359375, -0.0143598429858684539794921875, -0.00029987792368046939373016357421875), vec4(0.074933134019374847412109375, -0.0074290335178375244140625, 0.01571000181138515472412109375, 0.014258210547268390655517578125)) * inp_3_1_0);
    result += (mat4(vec4(0.000975324655883014202117919921875, 0.012448786757886409759521484375, 0.0047032781876623630523681640625, 0.018259100615978240966796875), vec4(0.097864784300327301025390625, 0.15578515827655792236328125, 0.01851832866668701171875, 0.005361248739063739776611328125), vec4(0.0339789651334285736083984375, -0.0493916757404804229736328125, -0.028283081948757171630859375, -0.0438130684196949005126953125), vec4(-0.005883154459297657012939453125, 0.03838348388671875, 0.0375242345035076141357421875, 0.037464939057826995849609375)) * inp_3_2_0);
    result += (mat4(vec4(-0.093746714293956756591796875, 0.02935120649635791778564453125, -0.0564971528947353363037109375, 0.000544477603398263454437255859375), vec4(0.18207563459873199462890625, 0.09325329959392547607421875, 0.17777274549007415771484375, 0.16558535397052764892578125), vec4(0.047255270183086395263671875, 0.0022366070188581943511962890625, 0.043609641492366790771484375, -0.01830098591744899749755859375), vec4(-0.0369345508515834808349609375, -0.006384060718119144439697265625, 0.011455245316028594970703125, 0.02954513020813465118408203125)) * inp_3_0_1);
    result += (mat4(vec4(0.001697492203675210475921630859375, -0.01478601060807704925537109375, 0.011212849058210849761962890625, 0.082628905773162841796875), vec4(0.1498167216777801513671875, 0.2104624807834625244140625, 0.18583412468433380126953125, 0.18128295242786407470703125), vec4(0.0207475014030933380126953125, 0.0232758782804012298583984375, -0.00214586243964731693267822265625, -0.01013971678912639617919921875), vec4(0.0740793645381927490234375, -0.062292613089084625244140625, -0.0601265318691730499267578125, -0.075115680694580078125)) * inp_3_1_1);
    result += (mat4(vec4(-0.0211522616446018218994140625, 0.01147956214845180511474609375, -0.0237575955688953399658203125, 0.010842078365385532379150390625), vec4(0.0179884321987628936767578125, 0.0591028667986392974853515625, 0.079509727656841278076171875, 0.14663898944854736328125), vec4(-0.04628501832485198974609375, 0.0526390112936496734619140625, 0.0476851575076580047607421875, 0.103422500193119049072265625), vec4(-0.0522779263556003570556640625, 0.00234703533351421356201171875, 0.0374898016452789306640625, -0.060948945581912994384765625)) * inp_3_2_1);
    result += (mat4(vec4(0.014617149718105792999267578125, 0.00375834410078823566436767578125, -0.0348002426326274871826171875, -0.01819138228893280029296875), vec4(0.051374591886997222900390625, 0.0591091252863407135009765625, 0.115898676216602325439453125, 0.0570159889757633209228515625), vec4(-0.02485217154026031494140625, -0.0201362408697605133056640625, -0.06466160714626312255859375, -0.002626794390380382537841796875), vec4(-0.0066716703586280345916748046875, -0.0203240774571895599365234375, -0.02377729676663875579833984375, 0.03043025173246860504150390625)) * inp_3_0_2);
    result += (mat4(vec4(0.0336007811129093170166015625, 0.02069177292287349700927734375, 0.01567752100527286529541015625, -0.005567044951021671295166015625), vec4(0.18286733329296112060546875, 0.1482587158679962158203125, 0.18732561171054840087890625, 0.1117538511753082275390625), vec4(0.0041101365350186824798583984375, -0.0090033002197742462158203125, 0.02341108582913875579833984375, 0.00839555449783802032470703125), vec4(-0.0268677212297916412353515625, 0.0548325292766094207763671875, 0.0018874821253120899200439453125, 0.041893661022186279296875)) * inp_3_1_2);
    result += (mat4(vec4(-0.0055411043576896190643310546875, 0.0019479878246784210205078125, -0.01927944831550121307373046875, -0.0177124254405498504638671875), vec4(0.0299967825412750244140625, 0.0542807690799236297607421875, 0.0566292591392993927001953125, 0.16965425014495849609375), vec4(0.0006010009092278778553009033203125, -0.007452190853655338287353515625, 0.028911598026752471923828125, -0.0435114391148090362548828125), vec4(-0.01113425195217132568359375, 0.01681262068450450897216796875, -0.0170178711414337158203125, -0.012195507995784282684326171875)) * inp_3_2_2);
    result += (mat4(vec4(0.034483484923839569091796875, 0.010692716576159000396728515625, -0.03650791943073272705078125, -0.001535345450975000858306884765625), vec4(-0.02379641495645046234130859375, 0.04809571802616119384765625, -0.0321626029908657073974609375, 0.006914163939654827117919921875), vec4(0.015162789262831211090087890625, 0.02523688971996307373046875, -0.014931390993297100067138671875, 0.0331079624593257904052734375), vec4(0.08933790028095245361328125, 0.02369417250156402587890625, 0.02401299588382244110107421875, 0.00622494705021381378173828125)) * inp_4_0_0);
    result += (mat4(vec4(0.027237065136432647705078125, -0.010939725674688816070556640625, -0.03436575829982757568359375, 0.013434254564344882965087890625), vec4(0.0344536006450653076171875, 0.00320197944529354572296142578125, 0.00029479511431418359279632568359375, 0.0478714741766452789306640625), vec4(0.00461232475936412811279296875, 0.015037928707897663116455078125, 0.0004991102614440023899078369140625, -0.0182770788669586181640625), vec4(-0.033583663403987884521484375, -0.02444968931376934051513671875, 0.0179796330630779266357421875, 0.0131839103996753692626953125)) * inp_4_1_0);
    result += (mat4(vec4(-0.01750232838094234466552734375, -0.033693782985210418701171875, -0.01786790974438190460205078125, 0.02930080331861972808837890625), vec4(-0.00037265589344315230846405029296875, 0.02593484334647655487060546875, 0.011428065598011016845703125, 0.0191652588546276092529296875), vec4(0.02741367556154727935791015625, -0.0372074209153652191162109375, 0.029354907572269439697265625, 0.0387666039168834686279296875), vec4(0.01258371211588382720947265625, -0.0556303746998310089111328125, -0.0046680993400514125823974609375, -0.048373572528362274169921875)) * inp_4_2_0);
    result += (mat4(vec4(-0.0078953020274639129638671875, -0.025103814899921417236328125, 0.0399232469499111175537109375, -0.0050146258436143398284912109375), vec4(0.02553031779825687408447265625, 0.011537633836269378662109375, 0.02019718475639820098876953125, -0.02065388672053813934326171875), vec4(-0.01707406155765056610107421875, 0.013401350937783718109130859375, 0.0373919308185577392578125, -0.01688984222710132598876953125), vec4(-0.04913119971752166748046875, -0.00704379566013813018798828125, 0.00210361345671117305755615234375, 0.05542550981044769287109375)) * inp_4_0_1);
    result += (mat4(vec4(-0.01629316620528697967529296875, -0.02022413723170757293701171875, 0.102200977504253387451171875, -0.0523860156536102294921875), vec4(-0.080085836350917816162109375, 0.007965962402522563934326171875, -0.0606145076453685760498046875, -0.0616904981434345245361328125), vec4(0.0222350396215915679931640625, -0.05592165887355804443359375, -0.155311167240142822265625, 0.0679090917110443115234375), vec4(-0.06450690329074859619140625, 0.0398811586201190948486328125, 0.0191074497997760772705078125, -0.086219869554042816162109375)) * inp_4_1_1);
    result += (mat4(vec4(0.001473172684200108051300048828125, 0.0523237697780132293701171875, -0.02158461511135101318359375, -0.0331381261348724365234375), vec4(0.0110650025308132171630859375, -0.0336893685162067413330078125, 0.0299635343253612518310546875, -0.00135852419771254062652587890625), vec4(-0.06470263004302978515625, 0.0385583974421024322509765625, 0.052104689180850982666015625, -0.085672914981842041015625), vec4(0.0479826070368289947509765625, 0.0556320883333683013916015625, 0.0304051078855991363525390625, 0.0568742267787456512451171875)) * inp_4_2_1);
    result += (mat4(vec4(0.0058477637358009815216064453125, 0.02038677595555782318115234375, -0.0183674581348896026611328125, -0.014743663370609283447265625), vec4(0.0341982543468475341796875, 0.001584384008310735225677490234375, -0.016737110912799835205078125, -0.004983511753380298614501953125), vec4(0.001900407136417925357818603515625, 0.00917093642055988311767578125, 0.01046025194227695465087890625, 0.008635298348963260650634765625), vec4(0.02792668156325817108154296875, 0.01577295362949371337890625, -0.007222645916044712066650390625, -0.001850809087045490741729736328125)) * inp_4_0_2);
    result += (mat4(vec4(-0.034553706645965576171875, 0.00240631704218685626983642578125, -0.01637334935367107391357421875, 0.00798114575445652008056640625), vec4(0.008640141226351261138916015625, -0.0273617319762706756591796875, 0.0360823981463909149169921875, -0.015166279859840869903564453125), vec4(0.034238196909427642822265625, 0.014237741939723491668701171875, 0.0818499028682708740234375, -0.03055083751678466796875), vec4(0.004837471060454845428466796875, 0.0007894918671809136867523193359375, -0.068123318254947662353515625, 0.00818827934563159942626953125)) * inp_4_1_2);
    result += (mat4(vec4(0.0050553656183183193206787109375, -0.0013708374463021755218505859375, 0.00989136286079883575439453125, 0.056835420429706573486328125), vec4(-0.000590577139519155025482177734375, -0.014443357475101947784423828125, 0.00416531227529048919677734375, 0.010177810676395893096923828125), vec4(-0.0071776811964809894561767578125, -0.02693656273186206817626953125, -0.0366188585758209228515625, -0.0134464241564273834228515625), vec4(-0.02956952154636383056640625, -0.01638835854828357696533203125, -0.01391021348536014556884765625, -0.0540407262742519378662109375)) * inp_4_2_2);
    result += (mat4(vec4(0.071549020707607269287109375, -0.00351426634006202220916748046875, -0.00223970715887844562530517578125, -0.01370052993297576904296875), vec4(-0.0234022103250026702880859375, -0.012321921996772289276123046875, 0.012614970095455646514892578125, -0.00799689255654811859130859375), vec4(0.0172939412295818328857421875, 0.07922266423702239990234375, 0.06979192793369293212890625, 0.071843855082988739013671875), vec4(0.0613440237939357757568359375, 0.0553520359098911285400390625, -0.02162182889878749847412109375, 0.0244988091289997100830078125)) * inp_5_0_0);
    result += (mat4(vec4(0.011578063480556011199951171875, -0.0224518440663814544677734375, -0.03291781246662139892578125, -0.001367631251923739910125732421875), vec4(0.01590058766305446624755859375, -0.010899378918111324310302734375, -0.01747643388807773590087890625, 0.021382041275501251220703125), vec4(-0.0099862776696681976318359375, -0.074813820421695709228515625, -0.02168942429125308990478515625, 0.015004522167146205902099609375), vec4(-0.02340154536068439483642578125, -0.0277389474213123321533203125, 0.0007025316008366644382476806640625, 0.009733802638947963714599609375)) * inp_5_1_0);
    result += (mat4(vec4(-0.012057947926223278045654296875, -0.00270228669978678226470947265625, 0.010208420455455780029296875, 0.0035411827266216278076171875), vec4(0.010888135991990566253662109375, -0.0027013123035430908203125, -0.0064119785092771053314208984375, 0.00312527664937078952789306640625), vec4(0.00326660671271383762359619140625, 0.0318790338933467864990234375, -0.00040985047235153615474700927734375, 0.0239130146801471710205078125), vec4(-0.013626652769744396209716796875, -0.027109347283840179443359375, 0.0067444699816405773162841796875, -0.02758007682859897613525390625)) * inp_5_2_0);
    result += (mat4(vec4(0.064113311469554901123046875, -0.01356275193393230438232421875, -0.0581044256687164306640625, 0.0230656974017620086669921875), vec4(0.01733925379812717437744140625, 0.0060453950427472591400146484375, -0.0231145583093166351318359375, 0.03989474475383758544921875), vec4(0.0539180375635623931884765625, 0.01932423375546932220458984375, -0.0382616259157657623291015625, 0.019687928259372711181640625), vec4(-0.0240473784506320953369140625, 0.03134013712406158447265625, -0.009763680398464202880859375, 0.02009073831140995025634765625)) * inp_5_0_1);
    result += (mat4(vec4(-0.060450576245784759521484375, -0.0519533269107341766357421875, 0.014853510074317455291748046875, -0.0098852254450321197509765625), vec4(-0.060130797326564788818359375, 0.083986602723598480224609375, 0.0636800825595855712890625, -0.09528563916683197021484375), vec4(-0.076922841370105743408203125, -0.00784688629209995269775390625, 0.044162236154079437255859375, -0.106367848813533782958984375), vec4(-0.0052158837206661701202392578125, -0.0072596096433699131011962890625, 0.0066762664355337619781494140625, -0.0072892867028713226318359375)) * inp_5_1_1);
    result += (mat4(vec4(-0.0134728364646434783935546875, 0.073883153498172760009765625, 0.0225871764123439788818359375, 0.046937249600887298583984375), vec4(-0.024526722729206085205078125, 0.017449028789997100830078125, 0.009889797307550907135009765625, -0.01733149029314517974853515625), vec4(-0.004850399680435657501220703125, -0.0378980971872806549072265625, -0.00048300737398676574230194091796875, -0.02120442502200603485107421875), vec4(-0.0122127346694469451904296875, -0.01576747186481952667236328125, -0.02559028379619121551513671875, 0.0307050831615924835205078125)) * inp_5_2_1);
    result += (mat4(vec4(-0.0265515856444835662841796875, 0.032488994300365447998046875, 0.02628774382174015045166015625, 0.0175882391631603240966796875), vec4(-0.005529499612748622894287109375, -0.012822945602238178253173828125, -0.0006608731928281486034393310546875, -0.004565612412989139556884765625), vec4(-0.01033962704241275787353515625, 0.0066284225322306156158447265625, 0.01402177847921848297119140625, -0.0197954662144184112548828125), vec4(0.00378515175543725490570068359375, -0.02261343784630298614501953125, 0.065070979297161102294921875, -0.00164486491121351718902587890625)) * inp_5_0_2);
    result += (mat4(vec4(-0.0334548056125640869140625, 0.00293188099749386310577392578125, 0.0057532736100256443023681640625, -0.0286856591701507568359375), vec4(0.013428233563899993896484375, -0.0008317615720443427562713623046875, 0.0058062276802957057952880859375, 0.01718847267329692840576171875), vec4(0.02028828300535678863525390625, -0.0268290378153324127197265625, -0.078964762389659881591796875, 0.013014097698032855987548828125), vec4(-0.0052191927097737789154052734375, -0.038850121200084686279296875, -0.0372268445789813995361328125, -0.02162173204123973846435546875)) * inp_5_1_2);
    result += (mat4(vec4(0.000359352561645209789276123046875, -0.01459137909114360809326171875, 0.01625766046345233917236328125, -0.0386382676661014556884765625), vec4(0.0046386369504034519195556640625, -0.0043432600796222686767578125, -0.0098234005272388458251953125, 0.000554746831767261028289794921875), vec4(0.010048366151750087738037109375, 0.0166858732700347900390625, 0.006638283841311931610107421875, 0.005538103170692920684814453125), vec4(0.02896010316908359527587890625, 0.03093128092586994171142578125, 0.01159675419330596923828125, -0.010172887705266475677490234375)) * inp_5_2_2);
    result += (mat4(vec4(0.0707395076751708984375, 0.05417956411838531494140625, 0.0418812222778797149658203125, 0.049408622086048126220703125), vec4(-0.00269605941139161586761474609375, -0.012131777592003345489501953125, 0.038560055196285247802734375, 0.01367525570094585418701171875), vec4(0.02626832760870456695556640625, 0.031768269836902618408203125, 0.010732896625995635986328125, 0.03401835262775421142578125), vec4(0.0008558220579288899898529052734375, 0.01352642290294170379638671875, 0.02101539075374603271484375, 0.0083884298801422119140625)) * inp_6_0_0);
    result += (mat4(vec4(0.0385150797665119171142578125, 0.072212748229503631591796875, -0.00099767954088747501373291015625, -0.0094524659216403961181640625), vec4(-0.011144624091684818267822265625, 0.0307116024196147918701171875, 0.00166061497293412685394287109375, 0.0375269018113613128662109375), vec4(-0.111281670629978179931640625, -0.084225706756114959716796875, -0.018789432942867279052734375, -0.010027051903307437896728515625), vec4(0.0595445521175861358642578125, 0.014200705103576183319091796875, 0.113389410078525543212890625, 0.10331942141056060791015625)) * inp_6_1_0);
    result += (mat4(vec4(-0.080950297415256500244140625, -0.099901802837848663330078125, -0.02833598665893077850341796875, -0.065283156931400299072265625), vec4(0.0223719067871570587158203125, 0.02356898225843906402587890625, -0.01277788914740085601806640625, 0.0282584019005298614501953125), vec4(0.010432892479002475738525390625, -0.01849639974534511566162109375, -0.00627403892576694488525390625, -0.0071548004634678363800048828125), vec4(0.0358098447322845458984375, 0.0614351965487003326416015625, 0.029869429767131805419921875, 0.0205002911388874053955078125)) * inp_6_2_0);
    result += (mat4(vec4(-0.02449664287269115447998046875, -0.02460257522761821746826171875, 0.0324086882174015045166015625, -0.0312536619603633880615234375), vec4(-0.01692454330623149871826171875, 0.0430510677397251129150390625, -0.0167899616062641143798828125, 0.024534620344638824462890625), vec4(0.02896984852850437164306640625, 0.0817973315715789794921875, 0.03066732548177242279052734375, 0.1307099163532257080078125), vec4(-0.006830279715359210968017578125, 0.0207249037921428680419921875, -0.0049064219929277896881103515625, 0.0367029495537281036376953125)) * inp_6_0_1);
    result += (mat4(vec4(0.012566977180540561676025390625, -0.0209208689630031585693359375, 0.009105578996241092681884765625, -0.043079517781734466552734375), vec4(-0.0027505927719175815582275390625, -0.059201717376708984375, 0.001485066837631165981292724609375, -0.03054625727236270904541015625), vec4(-0.223470866680145263671875, -0.16320504248142242431640625, -0.367850482463836669921875, -0.3264255523681640625), vec4(-0.23342780768871307373046875, -0.1782948672771453857421875, -0.1174648702144622802734375, -0.109296493232250213623046875)) * inp_6_1_1);
    result += (mat4(vec4(0.010402138344943523406982421875, 0.0545225925743579864501953125, -0.0304508320987224578857421875, 0.115654475986957550048828125), vec4(0.001358736190013587474822998046875, -0.075423367321491241455078125, -0.02905527316033840179443359375, -0.0077189258299767971038818359375), vec4(-0.130364477634429931640625, -0.1088618338108062744140625, -0.10166777670383453369140625, -0.084403209388256072998046875), vec4(-0.01881585456430912017822265625, -0.045792065560817718505859375, -0.0341614298522472381591796875, -0.00347756431438028812408447265625)) * inp_6_2_1);
    result += (mat4(vec4(-0.02538597770035266876220703125, -0.006614915095269680023193359375, -0.06206910312175750732421875, -0.01711849868297576904296875), vec4(0.0166752971708774566650390625, 0.0282482095062732696533203125, -0.02383098565042018890380859375, -0.008855554275214672088623046875), vec4(0.09669576585292816162109375, 0.092177428305149078369140625, 0.087099336087703704833984375, 0.102088630199432373046875), vec4(0.00043391450890339910984039306640625, 0.0181907825171947479248046875, -4.756855196319520473480224609375e-05, -0.0031788176856935024261474609375)) * inp_6_0_2);
    result += (mat4(vec4(0.00912011228501796722412109375, -0.009640940465033054351806640625, 0.056022308766841888427734375, 0.0547481887042522430419921875), vec4(-0.0045264777727425098419189453125, -0.00115928403101861476898193359375, 0.02040206082165241241455078125, 0.01871205866336822509765625), vec4(0.182007253170013427734375, 0.16026051342487335205078125, 0.124416746199131011962890625, 0.02781883068382740020751953125), vec4(-0.02144256420433521270751953125, -0.013129326514899730682373046875, -0.01599336601793766021728515625, -0.0018760398961603641510009765625)) * inp_6_1_2);
    result += (mat4(vec4(0.006108275614678859710693359375, -0.01132061891257762908935546875, -0.01204355619847774505615234375, -0.069031842052936553955078125), vec4(0.015436201356351375579833984375, 0.013368523679673671722412109375, 0.01849516294896602630615234375, -0.085220538079738616943359375), vec4(0.02416363544762134552001953125, 0.05651186406612396240234375, -0.008702638559043407440185546875, 0.034555114805698394775390625), vec4(-0.0182012505829334259033203125, -0.02842761389911174774169921875, -0.00040173818706534802913665771484375, -0.002433613874018192291259765625)) * inp_6_2_2);
    result += (mat4(vec4(0.024064220488071441650390625, 0.008850735612213611602783203125, -0.0040336917154490947723388671875, -0.0178344585001468658447265625), vec4(0.0291064083576202392578125, 0.010515548288822174072265625, 0.001778225298039615154266357421875, 0.00712366402149200439453125), vec4(0.057989798486232757568359375, -0.00044918860658071935176849365234375, 0.006108635105192661285400390625, -0.009491628967225551605224609375), vec4(0.007215305231511592864990234375, -0.0157724134624004364013671875, 0.0049563762731850147247314453125, -0.013585190288722515106201171875)) * inp_7_0_0);
    result += (mat4(vec4(-0.0500771962106227874755859375, -0.087776698172092437744140625, -0.01410385780036449432373046875, -0.03557656705379486083984375), vec4(0.07848228514194488525390625, 0.081504918634891510009765625, 0.0429609380662441253662109375, 0.089516334235668182373046875), vec4(0.02683387883007526397705078125, 0.062627114355564117431640625, -0.046409331262111663818359375, -0.04297094047069549560546875), vec4(0.084308736026287078857421875, 0.0066560744307935237884521484375, 0.0361750461161136627197265625, -0.014317176304757595062255859375)) * inp_7_1_0);
    result += (mat4(vec4(0.0326726995408535003662109375, -0.014104145579040050506591796875, -0.011262507177889347076416015625, 0.016295604407787322998046875), vec4(-0.032848529517650604248046875, -0.012160939164459705352783203125, -0.00605597160756587982177734375, -0.0059643569402396678924560546875), vec4(0.01882552541792392730712890625, 0.0354112684726715087890625, -0.0112955905497074127197265625, 0.004673314280807971954345703125), vec4(0.01552448980510234832763671875, 0.028770588338375091552734375, -0.003924568183720111846923828125, 0.0322157181799411773681640625)) * inp_7_2_0);
    result += (mat4(vec4(0.0056505282409489154815673828125, 0.01886114291846752166748046875, 0.02453049458563327789306640625, -0.0223678387701511383056640625), vec4(0.137047290802001953125, 0.019812665879726409912109375, 0.074478261172771453857421875, -0.0337910316884517669677734375), vec4(0.0265042819082736968994140625, -0.0044378000311553478240966796875, 0.09555165469646453857421875, -0.03071367554366588592529296875), vec4(-0.015589241869747638702392578125, 0.022151090204715728759765625, -0.008316748775541782379150390625, 0.0187384523451328277587890625)) * inp_7_0_1);
    result += (mat4(vec4(-0.044298954308032989501953125, 0.00096787861548364162445068359375, 0.0372810773551464080810546875, 0.13191510736942291259765625), vec4(0.3216183185577392578125, 0.4176981747150421142578125, 0.19521464407444000244140625, 0.3677931725978851318359375), vec4(-0.257101356983184814453125, -0.0792822539806365966796875, 0.048788033425807952880859375, 0.252145349979400634765625), vec4(0.04417924582958221435546875, 0.0594779960811138153076171875, -0.0400961525738239288330078125, -0.00279333605431020259857177734375)) * inp_7_1_1);
    result += (mat4(vec4(-0.033922918140888214111328125, 0.027277283370494842529296875, 0.02053719572722911834716796875, -0.0562863834202289581298828125), vec4(-0.13069765269756317138671875, 0.01628161780536174774169921875, -0.14455626904964447021484375, -0.0939562618732452392578125), vec4(0.0002268927055411040782928466796875, -0.077031664550304412841796875, -0.00368771865032613277435302734375, -0.0158048011362552642822265625), vec4(-0.06346146762371063232421875, -0.0469986461102962493896484375, -0.01345166005194187164306640625, -0.0606517903506755828857421875)) * inp_7_2_1);
    result += (mat4(vec4(0.01276682503521442413330078125, 0.01300714723765850067138671875, -0.03002730570733547210693359375, -0.0192848742008209228515625), vec4(-0.09485675394535064697265625, -0.072050981223583221435546875, 0.02313839457929134368896484375, -0.0351383723318576812744140625), vec4(0.0168664343655109405517578125, 0.007341052405536174774169921875, -0.007265035994350910186767578125, -0.00373568572103977203369140625), vec4(0.0044795717112720012664794921875, 0.00215235515497624874114990234375, 0.014826313592493534088134765625, 0.0138131491839885711669921875)) * inp_7_0_2);
    result += (mat4(vec4(0.034667707979679107666015625, -0.009423443116247653961181640625, 0.01934852637350559234619140625, 0.042988933622837066650390625), vec4(-0.19185411930084228515625, -0.190045833587646484375, 0.0074844774790108203887939453125, 0.02342700958251953125), vec4(0.05280189216136932373046875, 0.02356582321226596832275390625, -0.087170504033565521240234375, -0.052786327898502349853515625), vec4(-0.01914305053651332855224609375, -0.0540270842611789703369140625, -0.093627326190471649169921875, -0.03716911375522613525390625)) * inp_7_1_2);
    result += (mat4(vec4(0.0158102251589298248291015625, 0.0382792763411998748779296875, -0.044465072453022003173828125, -0.0365387685596942901611328125), vec4(-0.15560407936573028564453125, -0.12545008957386016845703125, -0.15969598293304443359375, -0.090855248272418975830078125), vec4(0.04273925721645355224609375, 0.0252027101814746856689453125, 0.01519675739109516143798828125, -0.05503810942173004150390625), vec4(0.0224351026117801666259765625, 0.00761636905372142791748046875, 0.049236558377742767333984375, 0.02699000574648380279541015625)) * inp_7_2_2);
    FragColor = result;
}

