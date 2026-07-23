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
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec2 invDims;
layout(location = 0) out highp vec4 FragColor;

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
    vpos *= (vec2(1.0) - vpos);
    highp float vig = (vpos.x * vpos.y) * 46.0;
    vig = min(sqrt(vig), 1.0);
    highp float ratio_scale = (xy.y * params.SourceSize.y) - 0.5;
    highp float i = floor(ratio_scale) + 0.5;
    highp float f = ratio_scale - i;
    highp float Y = f * f;
    highp float p = (i + ((4.0 * Y) * f)) * invDims.y;
    highp float whichmask = floor(vTexCoord.x * params.OutputSize.x) * (-((params.OutputSize.y > 1499.0) ? 0.33329999446868896484375 : 0.5));
    highp float mask = 1.0 + (float(fract(whichmask) < ((params.OutputSize.y > 1499.0) ? 0.33329999446868896484375 : 0.5)) * (-params.MASK_DARK));
    highp vec3 colour = texture(Source, vec2(xy.x, p)).xyz;
    colour = max((colour * colour) * (mat3(vec3(1.0, 0.0, -0.0617300011217594146728515625), vec3(0.071110002696514129638671875, 0.968869984149932861328125, -0.011359999887645244598388671875), vec3(0.0, 0.081969998776912689208984375, 1.07280004024505615234375)) * vig), vec3(0.0));
    highp float scanLineWeight = 1.5 - (params.SCANLINE_WEIGHT * (Y - (Y * Y)));
    bool _228 = corn.y <= corn.x;
    bool _235;
    if (!_228)
    {
        _235 = corn.x < 9.9999997473787516355514526367188e-05;
    }
    else
    {
        _235 = _228;
    }
    if (_235)
    {
        colour = vec3(0.0);
    }
    highp vec3 param_1 = colour * mix(scanLineWeight * mask, 1.0, ((colour.x * 0.2666699886322021484375) + (colour.y * 0.2666699886322021484375)) + (colour.z * 0.2666699886322021484375));
    highp vec3 param_2 = vec3((1.0 / ((((-0.0324999988079071044921875) * params.SCANLINE_WEIGHT) + 1.0) * (((-0.31099998950958251953125) * params.MASK_DARK) + 1.0))) - 1.2000000476837158203125);
    highp vec3 _277 = inv_gamma(param_1, param_2);
    FragColor = vec4(_277, 1.0);
}

