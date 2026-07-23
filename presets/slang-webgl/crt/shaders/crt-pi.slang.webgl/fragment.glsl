#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
};

uniform UBO global;

struct Push
{
    highp float CURVATURE_X;
    highp float CURVATURE_Y;
    highp float MASK_BRIGHTNESS;
    highp float SCANLINE_WEIGHT;
    highp float SCANLINE_GAP_BRIGHTNESS;
    highp float BLOOM_FACTOR;
    highp float INPUT_GAMMA;
    highp float OUTPUT_GAMMA;
};

uniform Push param;

uniform highp sampler2D Source;

in highp float filterWidth;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp vec2 CURVATURE_DISTORTION;
highp vec2 barrelScale;

highp vec2 Distort(inout highp vec2 coord)
{
    coord -= vec2(0.5);
    highp float rsq = (coord.x * coord.x) + (coord.y * coord.y);
    coord += (coord * (CURVATURE_DISTORTION * rsq));
    coord *= barrelScale;
    bool _75 = abs(coord.x) >= 0.5;
    bool _83;
    if (!_75)
    {
        _83 = abs(coord.y) >= 0.5;
    }
    else
    {
        _83 = _75;
    }
    if (_83)
    {
        coord = vec2(-1.0);
    }
    else
    {
        coord += vec2(0.5);
    }
    return coord;
}

highp float CalcScanLineWeight(highp float dist)
{
    return max(1.0 - ((dist * dist) * param.SCANLINE_WEIGHT), param.SCANLINE_GAP_BRIGHTNESS);
}

highp float CalcScanLine(highp float dy)
{
    highp float param_1 = dy;
    highp float scanLineWeight = CalcScanLineWeight(param_1);
    highp float param_2 = dy - filterWidth;
    scanLineWeight += CalcScanLineWeight(param_2);
    highp float param_3 = dy + filterWidth;
    scanLineWeight += CalcScanLineWeight(param_3);
    scanLineWeight *= 0.333333313465118408203125;
    return scanLineWeight;
}

void main()
{
    CURVATURE_DISTORTION = vec2(param.CURVATURE_X, param.CURVATURE_Y);
    barrelScale = vec2(1.0) - (CURVATURE_DISTORTION * 0.23000000417232513427734375);
    highp vec2 texcoord = vTexCoord;
    highp vec2 param_1 = texcoord;
    highp vec2 _140 = Distort(param_1);
    texcoord = _140;
    if (texcoord.x < 0.0)
    {
        FragColor = vec4(0.0);
        return;
    }
    highp vec2 texcoordInPixels = texcoord * global.SourceSize.xy;
    highp float tempCoord = floor(texcoordInPixels.y) + 0.5;
    highp float coord = tempCoord * global.SourceSize.w;
    highp float deltas = texcoordInPixels.y - tempCoord;
    highp float param_2 = deltas;
    highp float scanLineWeight = CalcScanLine(param_2);
    highp float signs = sign(deltas);
    deltas = abs(deltas) * 2.0;
    deltas = (deltas * deltas) * deltas;
    deltas *= ((0.5 * global.SourceSize.w) * signs);
    highp vec2 tc = vec2(texcoord.x, coord + deltas);
    highp vec3 colour = texture(Source, tc).xyz;
    scanLineWeight *= param.BLOOM_FACTOR;
    colour *= scanLineWeight;
    highp float whichMask = fract((vTexCoord.x * global.OutputSize.x) * 0.333333313465118408203125);
    highp vec3 mask = vec3(param.MASK_BRIGHTNESS);
    if (whichMask < 0.333333313465118408203125)
    {
        mask.x = 1.0;
    }
    else
    {
        if (whichMask < 0.66666662693023681640625)
        {
            mask.y = 1.0;
        }
        else
        {
            mask.z = 1.0;
        }
    }
    colour *= mask;
    FragColor = vec4(colour, 1.0);
}

