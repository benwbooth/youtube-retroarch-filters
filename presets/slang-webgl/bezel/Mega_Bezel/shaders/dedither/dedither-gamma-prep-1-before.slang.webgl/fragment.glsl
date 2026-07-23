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
    highp float SGPT_BLEND_OPTION;
    highp float HSM_DEDITHER_BRIGHTNESS_BIAS;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
highp float SOURCE_MATTE_PREMULTIPLIED;
highp float SOURCE_MATTE_WHITE;
highp float SOURCE_MATTE_NONE;
highp float BLEND_MODE_OFF;
highp float BLEND_MODE_NORMAL;
highp float BLEND_MODE_ADD;
highp float BLEND_MODE_MULTIPLY;

highp vec4 HSM_ApplyGamma(highp vec4 in_color, highp float in_gamma)
{
    highp vec3 out_color = pow(in_color.xyz, vec3(1.0 / in_gamma));
    return vec4(out_color, in_color.w);
}

highp vec4 HSM_Linearize(highp vec4 in_color, highp float encoded_gamma)
{
    highp vec4 param = in_color;
    highp float param_1 = 1.0 / encoded_gamma;
    return HSM_ApplyGamma(param, param_1);
}

void main()
{
    SOURCE_MATTE_PREMULTIPLIED = 0.0;
    SOURCE_MATTE_WHITE = 1.0;
    SOURCE_MATTE_NONE = 2.0;
    BLEND_MODE_OFF = 0.0;
    BLEND_MODE_NORMAL = 1.0;
    BLEND_MODE_ADD = 2.0;
    BLEND_MODE_MULTIPLY = 3.0;
    FragColor = texture(Source, vTexCoord);
    if (params.SGPT_BLEND_OPTION > 0.5)
    {
        highp vec4 param = texture(Source, vTexCoord);
        highp float param_1 = params.HSM_DEDITHER_BRIGHTNESS_BIAS * 0.0130000002682209014892578125;
        FragColor = HSM_Linearize(param, param_1);
    }
}

