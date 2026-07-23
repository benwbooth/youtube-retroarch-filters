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
};

uniform Push params;

uniform highp sampler2D artcnn_luma;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 artcnn_yuva_to_rgba(highp vec4 yuva)
{
    highp vec4 rgba = vec4(0.0);
    rgba.x = ((yuva.x * 1.0) + (yuva.y * 0.0)) + (yuva.z * 1.39999997615814208984375);
    rgba.y = ((yuva.x * 1.0) + (yuva.y * (-0.342999994754791259765625))) + (yuva.z * (-0.711000025272369384765625));
    rgba.z = ((yuva.x * 1.0) + (yuva.y * 1.76499998569488525390625)) + (yuva.z * 0.0);
    rgba.w = 1.0;
    return rgba;
}

void main()
{
    highp vec4 inputY = texture(artcnn_luma, vTexCoord);
    highp vec4 inputUV = texture(Source, vTexCoord);
    highp vec4 yuva = vec4(inputY.x, inputUV.y - 0.5, inputUV.z - 0.5, 1.0);
    highp vec4 param = yuva;
    FragColor = artcnn_yuva_to_rgba(param);
}

