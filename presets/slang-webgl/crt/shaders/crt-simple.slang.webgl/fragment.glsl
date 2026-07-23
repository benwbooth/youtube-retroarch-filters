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
    highp float DISTORTION;
    highp float SCANLINE;
    highp float INPUTGAMMA;
    highp float OUTPUTGAMMA;
    highp float MASK;
    highp float SIZE;
    highp float DOWNSCALE;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec2 Distort(inout highp vec2 coord)
{
    highp vec2 CURVATURE_DISTORTION = vec2(params.DISTORTION, params.DISTORTION * 1.5);
    highp vec2 barrelScale = vec2(1.0) - (CURVATURE_DISTORTION * 0.23000000417232513427734375);
    coord *= (params.SourceSize.xy / params.OriginalSize.xy);
    coord -= vec2(0.5);
    highp float rsq = (coord.x * coord.x) + (coord.y * coord.y);
    coord += (coord * (CURVATURE_DISTORTION * rsq));
    coord *= barrelScale;
    bool _123 = abs(coord.x) >= 0.5;
    bool _131;
    if (!_123)
    {
        _131 = abs(coord.y) >= 0.5;
    }
    else
    {
        _131 = _123;
    }
    if (_131)
    {
        coord = vec2(-1.0);
    }
    else
    {
        coord += vec2(0.5);
        coord /= (params.SourceSize.xy / params.OriginalSize.xy);
    }
    return coord;
}

highp vec4 scanlineWeights(highp float _distance, highp vec4 color)
{
    highp vec4 wid = vec4(2.0) + (pow(color, vec4(4.0)) * 2.0);
    highp vec4 weights = vec4(_distance / params.SCANLINE);
    return (exp(-pow(weights * inversesqrt(wid * 0.5), wid)) * 1.39999997615814208984375) / (vec4(0.60000002384185791015625) + (wid * 0.20000000298023223876953125));
}

void main()
{
    highp vec2 abspos = ((vTexCoord * params.SourceSize.xy) * params.SourceSize.xy) / params.OriginalSize.xy;
    highp vec2 param = vTexCoord;
    highp vec2 _170 = Distort(param);
    highp vec2 xy = _170;
    highp float xblur = xy.x;
    highp vec2 ratio_scale = (xy * params.SourceSize.xy) - vec2(0.5);
    highp vec2 uv_ratio = fract(ratio_scale / vec2(params.DOWNSCALE));
    xy = (floor(ratio_scale) + vec2(0.5)) / params.SourceSize.xy;
    xy.x = xblur;
    highp vec4 col = texture(Source, xy);
    col = pow(col, vec4(params.INPUTGAMMA));
    highp vec4 col2 = texture(Source, xy + vec2(0.0, params.SourceSize.w));
    col2 = pow(col2, vec4(params.INPUTGAMMA));
    highp float param_1 = uv_ratio.y;
    highp vec4 param_2 = col;
    highp vec4 weights = scanlineWeights(param_1, param_2);
    highp float param_3 = 1.0 - uv_ratio.y;
    highp vec4 param_4 = col2;
    highp vec4 weights2 = scanlineWeights(param_3, param_4);
    highp vec3 mul_res = ((col * weights) + (col2 * weights2)).xyz;
    highp vec2 fragCoord = vTexCoord * params.OutputSize.xy;
    highp vec3 dotMaskWeights = mix(vec3(params.MASK), vec3(1.0), vec3(fract((fragCoord.x * 0.5) / params.SIZE)));
    mul_res *= dotMaskWeights;
    FragColor = vec4(pow(mul_res, vec3(1.0 / params.OUTPUTGAMMA)), 1.0);
}

