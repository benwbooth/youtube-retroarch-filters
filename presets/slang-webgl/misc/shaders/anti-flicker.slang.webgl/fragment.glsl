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
    highp float THRESH;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D OriginalHistory1;
uniform highp sampler2D OriginalHistory2;
uniform highp sampler2D OriginalHistory3;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 current = texture(Source, vTexCoord);
    highp vec4 prev1 = texture(OriginalHistory1, vTexCoord);
    highp vec4 prev2 = texture(OriginalHistory2, vTexCoord);
    highp vec4 prev3 = texture(OriginalHistory3, vTexCoord);
    highp float cur_lum = dot(current.xyz, vec3(0.2125000059604644775390625, 0.7153999805450439453125, 0.07209999859333038330078125));
    highp float prev1_lum = dot(prev1.xyz, vec3(0.2125000059604644775390625, 0.7153999805450439453125, 0.07209999859333038330078125));
    highp float prev2_lum = dot(prev2.xyz, vec3(0.2125000059604644775390625, 0.7153999805450439453125, 0.07209999859333038330078125));
    highp float prev3_lum = dot(prev3.xyz, vec3(0.2125000059604644775390625, 0.7153999805450439453125, 0.07209999859333038330078125));
    bool _73 = abs(cur_lum - prev1_lum) > params.THRESH;
    bool _83;
    if (_73)
    {
        _83 = abs(cur_lum - prev2_lum) < params.THRESH;
    }
    else
    {
        _83 = _73;
    }
    bool _103;
    if (_83)
    {
        bool _92 = abs(prev1_lum - prev2_lum) > params.THRESH;
        bool _102;
        if (_92)
        {
            _102 = abs(prev1_lum - prev3_lum) < params.THRESH;
        }
        else
        {
            _102 = _92;
        }
        _103 = _102;
    }
    else
    {
        _103 = _83;
    }
    bool flicker = _103;
    highp vec4 blended = (pow(current, vec4(2.2000000476837158203125)) + pow(prev1, vec4(2.2000000476837158203125))) / vec4(2.0);
    blended = pow(blended, vec4(0.4545454680919647216796875));
    bvec4 _126 = bvec4(!flicker);
    FragColor = vec4(_126.x ? current.x : blended.x, _126.y ? current.y : blended.y, _126.z ? current.z : blended.z, _126.w ? current.w : blended.w);
}

