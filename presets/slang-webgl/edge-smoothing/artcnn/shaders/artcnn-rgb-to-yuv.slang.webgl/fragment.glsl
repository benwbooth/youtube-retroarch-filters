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

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp vec4 artcnn_rgb_to_yuva(highp vec4 rgba)
{
    highp vec4 yuva = vec4(0.0);
    yuva.x = ((rgba.x * 0.2989999949932098388671875) + (rgba.y * 0.58700001239776611328125)) + (rgba.z * 0.114000000059604644775390625);
    yuva.y = (((rgba.x * (-0.1689999997615814208984375)) + (rgba.y * (-0.3310000002384185791015625))) + (rgba.z * 0.5)) + 0.5;
    yuva.z = (((rgba.x * 0.5) + (rgba.y * (-0.4189999997615814208984375))) + (rgba.z * (-0.0810000002384185791015625))) + 0.5;
    yuva.w = 1.0;
    return yuva;
}

void main()
{
    highp vec4 param = texture(Source, vTexCoord);
    FragColor = artcnn_rgb_to_yuva(param);
}

