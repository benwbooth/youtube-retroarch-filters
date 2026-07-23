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
    highp float Displacement;
};

uniform Push params;

uniform highp sampler2D displacementMap;
uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp vec2 DisplacementLevel()
{
    return params.OutputSize.zw * params.Displacement;
}

highp vec2 CoordDisplacement(highp vec2 coord)
{
    return ((coord - ((texture(displacementMap, coord).xy - vec2(0.5)) * DisplacementLevel())) * 1.10000002384185791015625) - vec2(0.0500000007450580596923828125);
}

void main()
{
    highp vec2 param = vTexCoord;
    FragColor = vec4(texture(Source, CoordDisplacement(param)).xyz, 1.0);
}

