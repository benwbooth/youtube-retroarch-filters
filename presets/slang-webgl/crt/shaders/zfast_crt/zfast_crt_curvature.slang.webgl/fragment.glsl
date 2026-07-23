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
    highp float BLURSCALEX;
    highp float LOWLUMSCAN;
    highp float HILUMSCAN;
    highp float BRIGHTBOOST;
    highp float MASK_DARK;
    highp float MASK_FADE;
    highp float CURVE;
    highp float CORNER;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec2 invDims;
in highp float cornerConst;
layout(location = 0) out highp vec4 FragColor;
in highp float maskFade;

highp vec2 warp(inout highp vec2 pos)
{
    pos = vec2(-1.0) + (pos * 2.0);
    highp vec2 p = pos * pos;
    pos *= vec2(1.0 + ((1.33329999446868896484375 * params.CURVE) * p.y), 1.0 + (params.CURVE * p.x));
    return clamp((pos * 0.5) + vec2(0.5), vec2(0.0), vec2(1.0));
}

void main()
{
    highp vec2 param = vTexCoord;
    highp vec2 _68 = warp(param);
    highp vec2 curved_coord = _68;
    highp vec2 p = curved_coord * params.SourceSize.xy;
    highp vec2 i = floor(p) + vec2(0.5);
    highp vec2 f = p - i;
    p = (i + (((f * 4.0) * f) * f)) * invDims;
    p.x = mix(p.x, curved_coord.x, params.BLURSCALEX);
    highp float Y = f.y * f.y;
    highp float YY = Y * Y;
    highp float whichmask = fract(floor((vTexCoord.x * params.OutputSize.x) * (-0.4999000132083892822265625)));
    highp float mask = 1.0 + (float(whichmask < 0.5) * (-params.MASK_DARK));
    highp vec3 colour = texture(Source, p).xyz;
    highp float scanLineWeight = params.BRIGHTBOOST - (params.LOWLUMSCAN * (Y - (2.0499999523162841796875 * YY)));
    highp float scanLineWeightB = 1.0 - (params.HILUMSCAN * (YY - ((2.7999999523162841796875 * YY) * Y)));
    highp vec2 corn = min(curved_coord, vec2(1.0) - curved_coord);
    corn.x = cornerConst / corn.x;
    if (corn.y <= corn.x)
    {
        colour = vec3(0.0);
    }
    highp vec3 _211 = colour * mix(scanLineWeight * mask, scanLineWeightB, dot(colour, vec3(maskFade)));
    FragColor.x = _211.x;
    FragColor.y = _211.y;
    FragColor.z = _211.z;
}

