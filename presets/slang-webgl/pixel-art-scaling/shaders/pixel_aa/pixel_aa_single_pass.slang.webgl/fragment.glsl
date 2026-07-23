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

highp vec3 to_lin(highp vec3 x)
{
    return pow(x, vec3(2.2000000476837158203125));
}

highp vec3 to_srgb(highp vec3 x)
{
    return pow(x, vec3(0.4545454680919647216796875));
}

highp vec3 pixel_aa_gamma(highp sampler2D tex, highp vec2 tx_coord_1, highp vec2 tx_to_uv, highp vec2 trans_lb_1, highp vec2 trans_ub_1, highp float trans_slope_1)
{
    highp vec2 period = floor(tx_coord_1 - vec2(0.5));
    highp vec2 phase = (tx_coord_1 - vec2(0.5)) - period;
    highp vec2 param_1 = trans_lb_1;
    highp vec2 param_2 = trans_ub_1;
    highp vec2 param_3 = phase;
    highp float param_4 = trans_slope_1;
    highp vec2 _131 = slopestep(param_1, param_2, param_3, param_4);
    highp vec2 offset = _131;
    highp vec3 param_5 = texture(tex, (period + vec2(0.5)) * tx_to_uv).xyz;
    highp vec3 param_6 = texture(tex, (period + vec2(1.5, 0.5)) * tx_to_uv).xyz;
    highp vec3 param_7 = texture(tex, (period + vec2(0.5, 1.5)) * tx_to_uv).xyz;
    highp vec3 param_8 = texture(tex, (period + vec2(1.5)) * tx_to_uv).xyz;
    highp vec3 param_9 = mix(mix(to_lin(param_5), to_lin(param_6), vec3(offset.x)), mix(to_lin(param_7), to_lin(param_8), vec3(offset.x)), vec3(offset.y));
    return to_srgb(param_9);
}

highp vec4 to_lin(highp vec4 x)
{
    return pow(x, vec4(2.2000000476837158203125));
}

highp vec3 pixel_aa_subpx_gamma(highp sampler2D tex, highp vec2 tx_coord_1, highp vec2 sub_tx_offset_1, highp vec2 tx_to_uv, highp vec2 trans_lb_1, highp vec2 trans_ub_1, highp float trans_slope_1)
{
    highp vec2 period = floor((tx_coord_1 - sub_tx_offset_1) - vec2(0.5));
    highp vec2 phase = ((tx_coord_1 - sub_tx_offset_1) - vec2(0.5)) - period;
    highp vec2 param_1 = trans_lb_1;
    highp vec2 param_2 = trans_ub_1;
    highp vec2 param_3 = phase;
    highp float param_4 = trans_slope_1;
    highp vec2 _216 = slopestep(param_1, param_2, param_3, param_4);
    highp vec2 offset = _216;
    highp vec4 samples = vec4(texture(tex, (period + vec2(0.5)) * tx_to_uv).x, texture(tex, (period + vec2(1.5, 0.5)) * tx_to_uv).x, texture(tex, (period + vec2(0.5, 1.5)) * tx_to_uv).x, texture(tex, (period + vec2(1.5)) * tx_to_uv).x);
    highp vec4 param_5 = samples;
    samples = to_lin(param_5);
    highp vec3 res;
    res.x = mix(mix(samples.x, samples.y, offset.x), mix(samples.z, samples.w, offset.x), offset.y);
    period = floor(tx_coord_1 - vec2(0.5));
    phase = (tx_coord_1 - vec2(0.5)) - period;
    highp vec2 param_6 = trans_lb_1;
    highp vec2 param_7 = trans_ub_1;
    highp vec2 param_8 = phase;
    highp float param_9 = trans_slope_1;
    highp vec2 _290 = slopestep(param_6, param_7, param_8, param_9);
    offset = _290;
    samples = vec4(texture(tex, (period + vec2(0.5)) * tx_to_uv).y, texture(tex, (period + vec2(1.5, 0.5)) * tx_to_uv).y, texture(tex, (period + vec2(0.5, 1.5)) * tx_to_uv).y, texture(tex, (period + vec2(1.5)) * tx_to_uv).y);
    highp vec4 param_10 = samples;
    samples = to_lin(param_10);
    res.y = mix(mix(samples.x, samples.y, offset.x), mix(samples.z, samples.w, offset.x), offset.y);
    period = floor((tx_coord_1 + sub_tx_offset_1) - vec2(0.5));
    phase = ((tx_coord_1 + sub_tx_offset_1) - vec2(0.5)) - period;
    highp vec2 param_11 = trans_lb_1;
    highp vec2 param_12 = trans_ub_1;
    highp vec2 param_13 = phase;
    highp float param_14 = trans_slope_1;
    highp vec2 _364 = slopestep(param_11, param_12, param_13, param_14);
    offset = _364;
    samples = vec4(texture(tex, (period + vec2(0.5)) * tx_to_uv).z, texture(tex, (period + vec2(1.5, 0.5)) * tx_to_uv).z, texture(tex, (period + vec2(0.5, 1.5)) * tx_to_uv).z, texture(tex, (period + vec2(1.5)) * tx_to_uv).z);
    highp vec4 param_15 = samples;
    samples = to_lin(param_15);
    res.z = mix(mix(samples.x, samples.y, offset.x), mix(samples.z, samples.w, offset.x), offset.y);
    highp vec3 param_16 = res;
    return to_srgb(param_16);
}

void main()
{
    highp vec3 _434;
    if (param.PIX_AA_SUBPX < 0.5)
    {
        highp vec2 param_1 = tx_coord;
        highp vec2 param_2 = param.SourceSize.zw;
        highp vec2 param_3 = trans_lb;
        highp vec2 param_4 = trans_ub;
        highp float param_5 = trans_slope;
        _434 = pixel_aa_gamma(Source, param_1, param_2, param_3, param_4, param_5);
    }
    else
    {
        highp vec2 param_6 = tx_coord;
        highp vec2 param_7 = sub_tx_offset;
        highp vec2 param_8 = param.SourceSize.zw;
        highp vec2 param_9 = trans_lb;
        highp vec2 param_10 = trans_ub;
        highp float param_11 = trans_slope;
        _434 = pixel_aa_subpx_gamma(Source, param_6, param_7, param_8, param_9, param_10, param_11);
    }
    FragColor.x = _434.x;
    FragColor.y = _434.y;
    FragColor.z = _434.z;
}

