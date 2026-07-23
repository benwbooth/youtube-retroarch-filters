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
    highp float FINEMASK;
    highp float WARP;
    highp float sharp;
    highp float chroma_gain;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 invDims;
in highp vec2 vTexCoord;
in highp vec2 maskpos;
in highp float maskFade;
layout(location = 0) out highp vec4 FragColor;

highp vec2 Warp(inout highp vec2 pos)
{
    pos = (pos * 2.0) - vec2(1.0);
    pos *= vec2(1.0 + ((pos.y * pos.y) * params.WARP), 1.0 + (((pos.x * pos.x) * params.WARP) * 1.5));
    return (pos * 0.5) + vec2(0.5);
}

highp vec3 RGB_to_YIQ(highp vec3 rgb)
{
    highp float R = rgb.x;
    highp float G = rgb.y;
    highp float B = rgb.z;
    highp float I_tmp = ((-0.273999989032745361328125) * G) - (0.3219999969005584716796875 * B);
    highp float Q_tmp = ((-0.5230000019073486328125) * G) + (0.3120000064373016357421875 * B);
    highp float Y = ((0.2989999949932098388671875 * R) + (0.58700001239776611328125 * G)) + (0.114000000059604644775390625 * B);
    highp float I = (0.596000015735626220703125 * R) + I_tmp;
    highp float Q = (0.2109999954700469970703125 * R) + Q_tmp;
    return vec3(Y, I, Q);
}

highp vec3 YIQ_to_RGB(highp vec3 yiq)
{
    highp float Y = yiq.x;
    highp float I = yiq.y;
    highp float Q = yiq.z;
    highp float R = (Y + (0.95599997043609619140625 * I)) + (0.620999991893768310546875 * Q);
    highp float G = (Y - (0.272000014781951904296875 * I)) - (0.647000014781951904296875 * Q);
    highp float B = (Y - (1.10599994659423828125 * I)) + (1.70299994945526123046875 * Q);
    return vec3(R, G, B);
}

void main()
{
    highp vec2 dx = vec2(invDims.x, 0.0);
    highp vec2 _185;
    if (params.OriginalSize.y > 300.0)
    {
        _185 = vTexCoord + (vec2(0.0, params.SourceSize.w) * mod(float(params.FrameCount), 2.0));
    }
    else
    {
        _185 = vTexCoord;
    }
    highp vec2 ilace_pos = _185;
    highp vec2 param = ilace_pos;
    highp vec2 _209 = Warp(param);
    highp vec2 pos = _209;
    highp vec2 corn = min(pos, vec2(1.0) - pos);
    corn.x = 9.9999997473787516355514526367188e-06 / corn.x;
    highp vec2 p = pos * params.SourceSize.xy;
    highp vec2 i = floor(p) + vec2(0.5);
    highp vec2 f = p - i;
    p = (i + (((f * 4.0) * f) * f)) * invDims;
    p.x = mix(p.x, pos.x, params.BLURSCALEX);
    highp float _261;
    if (params.OriginalSize.y > 300.0)
    {
        _261 = ((pos.y * params.SourceSize.y) * 0.5) - (floor((pos.y * params.SourceSize.y) * 0.5) + 0.5);
    }
    else
    {
        _261 = f.y;
    }
    highp float f_laced = _261;
    highp float Y = f_laced * f_laced;
    highp float YY = Y * Y;
    highp float mask = 0.0;
    if (params.FINEMASK == 0.0)
    {
        highp float whichmask = fract(floor(maskpos.x) * (-0.4999000132083892822265625));
        mask = 1.0 + (float(whichmask < 0.5) * (-params.MASK_DARK));
    }
    else
    {
        highp float whichmask_1 = fract(floor(maskpos.x) * (-0.33329999446868896484375));
        mask = 1.0 + (float(whichmask_1 <= 0.3333300054073333740234375) * (-params.MASK_DARK));
    }
    highp vec3 param_1 = texture(Source, p).xyz;
    highp vec3 res = RGB_to_YIQ(param_1);
    highp vec3 param_2 = texture(Source, p - dx).xyz;
    highp vec3 res01 = RGB_to_YIQ(param_2);
    highp vec3 param_3 = texture(Source, p - (dx * 2.0)).xyz;
    highp vec3 res02 = RGB_to_YIQ(param_3);
    highp vec3 param_4 = texture(Source, p + dx).xyz;
    highp vec3 res10 = RGB_to_YIQ(param_4);
    highp vec3 param_5 = texture(Source, p + (dx * 2.0)).xyz;
    highp vec3 res20 = RGB_to_YIQ(param_5);
    highp float Yfinal = (((params.sharp * res.x) + res01.x) + res10.x) * (1.0 / (params.sharp + 2.0));
    highp float I = (((res.y + res01.y) + res10.y) * 0.33329999446868896484375) * 1.2000000476837158203125;
    highp float Q = (((((res.z + res01.z) + res10.z) + res02.z) + res20.z) * 0.20000000298023223876953125) * 0.800000011920928955078125;
    highp vec3 param_6 = vec3(Yfinal, I * params.chroma_gain, Q * params.chroma_gain);
    highp vec3 colour = YIQ_to_RGB(param_6);
    highp float scanLineWeight = params.BRIGHTBOOST - (params.LOWLUMSCAN * (Y - (2.0499999523162841796875 * YY)));
    highp float scanLineWeightB = 1.0 - (params.HILUMSCAN * (YY - ((2.7999999523162841796875 * YY) * Y)));
    colour *= mix(scanLineWeight * mask, scanLineWeightB, dot(colour, vec3(maskFade)));
    bool _486 = params.WARP != 0.0;
    bool _494;
    if (_486)
    {
        _494 = corn.y < corn.x;
    }
    else
    {
        _494 = _486;
    }
    bool _507;
    if (!_494)
    {
        bool _500 = params.WARP != 0.0;
        bool _506;
        if (_500)
        {
            _506 = corn.x < 9.9999997473787516355514526367188e-06;
        }
        else
        {
            _506 = _500;
        }
        _507 = _506;
    }
    else
    {
        _507 = _494;
    }
    if (_507)
    {
        colour = vec3(0.0);
    }
    FragColor.x = colour.x;
    FragColor.y = colour.y;
    FragColor.z = colour.z;
}

