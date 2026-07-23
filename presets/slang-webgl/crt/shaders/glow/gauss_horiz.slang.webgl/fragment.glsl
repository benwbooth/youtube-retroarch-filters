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

uniform highp sampler2D Source;

in highp float data_pix_no;
in highp vec2 vTexCoord;
in highp float data_one;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp float texel = floor(data_pix_no);
    highp float phase = data_pix_no - texel;
    highp float base_phase = phase - 0.5;
    highp vec2 tex = vec2((texel + 0.5) * global.SourceSize.z, vTexCoord.y);
    highp vec3 col = vec3(0.0);
    for (int i = -2; i <= 2; i++)
    {
        highp float phase_1 = base_phase - float(i);
        highp float g = (0.37999999523162841796875 * exp((((-0.5) * phase_1) * phase_1) / 0.25)) / 0.5;
        col += (texture(Source, tex + vec2(float(i) * data_one, 0.0)).xyz * g);
    }
    FragColor = vec4(col, 1.0);
}

