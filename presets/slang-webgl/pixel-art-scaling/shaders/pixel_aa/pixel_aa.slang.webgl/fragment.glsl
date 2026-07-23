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
    highp vec4 SourceSize;
    highp vec4 OutputSize;
    uint Rotation;
    highp float PIX_AA_SHARP;
    highp float PIX_AA_SUBPX;
    highp float PIX_AA_SUBPX_ORIENTATION;
};

uniform Push param;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 tx_coord;
in highp vec2 trans_lb;
in highp vec2 trans_ub;
in highp float trans_slope;
in highp vec2 sub_tx_offset;

highp vec2 slopestep(highp vec2 edge0, highp vec2 edge1, inout highp vec2 x, highp float slope)
{
    x = clamp((x - edge0) / (edge1 - edge0), vec2(0.0), vec2(1.0));
    highp vec2 s = sign(x - vec2(0.5));
    highp vec2 o = (vec2(1.0) + s) * 0.5;
    return o - ((s * 0.5) * pow((o - (s * x)) * 2.0, vec2(slope)));
}

highp vec3 pixel_aa(highp sampler2D tex, highp vec2 tx_coord_1, highp vec2 tx_to_uv, highp vec2 trans_lb_1, highp vec2 trans_ub_1, highp float trans_slope_1)
{
    highp vec2 period = floor(tx_coord_1 - vec2(0.5));
    highp vec2 phase = (tx_coord_1 - vec2(0.5)) - period;
    highp vec2 param_1 = trans_lb_1;
    highp vec2 param_2 = trans_ub_1;
    highp vec2 param_3 = phase;
    highp float param_4 = trans_slope_1;
    highp vec2 _100 = slopestep(param_1, param_2, param_3, param_4);
    highp vec2 offset = _100;
    return texture(tex, ((period + vec2(0.5)) + offset) * tx_to_uv).xyz;
}

highp vec3 pixel_aa_subpx(highp sampler2D tex, highp vec2 tx_coord_1, highp vec2 sub_tx_offset_1, highp vec2 tx_to_uv, highp vec2 trans_lb_1, highp vec2 trans_ub_1, highp float trans_slope_1)
{
    highp vec2 period = floor((tx_coord_1 - sub_tx_offset_1) - vec2(0.5));
    highp vec2 phase = ((tx_coord_1 - sub_tx_offset_1) - vec2(0.5)) - period;
    highp vec2 param_1 = trans_lb_1;
    highp vec2 param_2 = trans_ub_1;
    highp vec2 param_3 = phase;
    highp float param_4 = trans_slope_1;
    highp vec2 _138 = slopestep(param_1, param_2, param_3, param_4);
    highp vec2 offset = _138;
    highp vec3 res;
    res.x = texture(tex, ((period + vec2(0.5)) + offset) * tx_to_uv).x;
    period = floor(tx_coord_1 - vec2(0.5));
    phase = (tx_coord_1 - vec2(0.5)) - period;
    highp vec2 param_5 = trans_lb_1;
    highp vec2 param_6 = trans_ub_1;
    highp vec2 param_7 = phase;
    highp float param_8 = trans_slope_1;
    highp vec2 _171 = slopestep(param_5, param_6, param_7, param_8);
    offset = _171;
    res.y = texture(tex, ((period + vec2(0.5)) + offset) * tx_to_uv).y;
    period = floor((tx_coord_1 + sub_tx_offset_1) - vec2(0.5));
    phase = ((tx_coord_1 + sub_tx_offset_1) - vec2(0.5)) - period;
    highp vec2 param_9 = trans_lb_1;
    highp vec2 param_10 = trans_ub_1;
    highp vec2 param_11 = phase;
    highp float param_12 = trans_slope_1;
    highp vec2 _205 = slopestep(param_9, param_10, param_11, param_12);
    offset = _205;
    res.z = texture(tex, ((period + vec2(0.5)) + offset) * tx_to_uv).z;
    return res;
}

void main()
{
    highp vec3 _233;
    if (param.PIX_AA_SUBPX < 0.5)
    {
        highp vec2 param_1 = tx_coord;
        highp vec2 param_2 = param.SourceSize.zw;
        highp vec2 param_3 = trans_lb;
        highp vec2 param_4 = trans_ub;
        highp float param_5 = trans_slope;
        _233 = pixel_aa(Source, param_1, param_2, param_3, param_4, param_5);
    }
    else
    {
        highp vec2 param_6 = tx_coord;
        highp vec2 param_7 = sub_tx_offset;
        highp vec2 param_8 = param.SourceSize.zw;
        highp vec2 param_9 = trans_lb;
        highp vec2 param_10 = trans_ub;
        highp float param_11 = trans_slope;
        _233 = pixel_aa_subpx(Source, param_6, param_7, param_8, param_9, param_10, param_11);
    }
    FragColor.x = _233.x;
    FragColor.y = _233.y;
    FragColor.z = _233.z;
    highp vec4 _283 = FragColor;
    highp vec3 _287 = pow(_283.xyz, vec3(0.4545454680919647216796875));
    FragColor.x = _287.x;
    FragColor.y = _287.y;
    FragColor.z = _287.z;
}

