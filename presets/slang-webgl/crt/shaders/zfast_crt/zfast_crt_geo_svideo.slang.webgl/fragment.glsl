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
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float SCANLINE_WEIGHT;
    highp float MASK_DARK;
    highp float blurx;
    highp float blury;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 invDims;

highp vec2 Warp(inout highp vec2 pos)
{
    pos = (pos * 2.0) - vec2(1.0);
    pos *= vec2(1.0 + ((pos.y * pos.y) * 0.02759999968111515045166015625), 1.0 + ((pos.x * pos.x) * 0.04140000045299530029296875));
    return (pos * 0.5) + vec2(0.5);
}

highp vec3 inv_gamma(inout highp vec3 col, highp vec3 power)
{
    highp vec3 cir = col - vec3(1.0);
    cir *= cir;
    col = mix(sqrt(col), sqrt(vec3(1.0) - cir), power);
    return col;
}

void main()
{
    highp vec2 vpos = vTexCoord;
    highp vec2 param = vpos;
    highp vec2 _81 = Warp(param);
    highp vec2 xy = _81;
    highp vec2 corn = min(xy, vec2(1.0) - xy);
    corn.x = 9.9999997473787516355514526367188e-05 / corn.x;
    highp vec2 sample1 = texture(Source, vec2(xy.x + (vec2(params.blurx, params.blury) / (params.SourceSize.xy * 2.0)).x, xy.y - (vec2(params.blurx, params.blury) / (params.SourceSize.xy * 2.0)).y)).xy;
    highp vec3 sample2 = texture(Source, xy).xyz;
    highp vec2 sample3 = texture(Source, vec2(xy.x - (vec2(params.blurx, params.blury) / (params.SourceSize.xy * 2.0)).x, xy.y + (vec2(params.blurx, params.blury) / (params.SourceSize.xy * 2.0)).y)).yz;
    highp vec3 colour = vec3(sample1.x * 0.5, (sample1.y * 0.25) + (sample3.x * 0.25), sample3.y * 0.5) + (sample2 * 0.5);
    vpos *= (vec2(1.0) - vpos);
    highp float vig = (vpos.x * vpos.y) * 46.0;
    vig = min(sqrt(vig), 1.0);
    highp float ratio_scale = vTexCoord.y * params.SourceSize.y;
    highp float f = ratio_scale - (floor(ratio_scale) + 0.5);
    highp float Y = f * f;
    highp float whichmask = floor(vTexCoord.x * params.OutputSize.x) * (-((params.OutputSize.y > 1499.0) ? 0.33329999446868896484375 : 0.5));
    highp float mask = 1.0 + (float(fract(whichmask) < ((params.OutputSize.y > 1499.0) ? 0.33329999446868896484375 : 0.5)) * (-params.MASK_DARK));
    colour = max((colour * colour) * (mat3(vec3(0.92060387134552001953125, 0.069309853017330169677734375, -0.0516451187431812286376953125), vec3(0.087028317153453826904296875, 0.9494526386260986328125, -0.0078606642782688140869140625), vec3(0.013233962468802928924560546875, 0.118294127285480499267578125, 1.02324199676513671875)) * vig), vec3(0.0));
    highp float scanLineWeight = 1.5 - (params.SCANLINE_WEIGHT * (Y - (Y * Y)));
    bool _301 = corn.y <= corn.x;
    bool _308;
    if (!_301)
    {
        _308 = corn.x < 9.9999997473787516355514526367188e-05;
    }
    else
    {
        _308 = _301;
    }
    if (_308)
    {
        colour = vec3(0.0);
    }
    highp vec3 param_1 = colour * mix(scanLineWeight * mask, 1.0, ((colour.x * 0.2666699886322021484375) + (colour.y * 0.2666699886322021484375)) + (colour.z * 0.2666699886322021484375));
    highp vec3 param_2 = vec3((1.0 / ((((-0.0324999988079071044921875) * params.SCANLINE_WEIGHT) + 1.0) * (((-0.31099998950958251953125) * params.MASK_DARK) + 1.0))) - 1.2000000476837158203125);
    highp vec3 _350 = inv_gamma(param_1, param_2);
    FragColor = vec4(_350, 1.0);
}

