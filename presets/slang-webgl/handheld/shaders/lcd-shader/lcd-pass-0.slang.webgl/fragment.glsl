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
    highp float response_time;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D OriginalHistory1;
uniform highp sampler2D OriginalHistory2;
uniform highp sampler2D OriginalHistory3;
uniform highp sampler2D OriginalHistory4;
uniform highp sampler2D OriginalHistory5;
uniform highp sampler2D OriginalHistory6;
uniform highp sampler2D OriginalHistory7;

in highp vec2 vTexCoord;
in highp float cell_height;
in highp float texel_height;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 input_rgb = texture(Source, vTexCoord).xyz;
    input_rgb += ((texture(OriginalHistory1, vTexCoord).xyz - input_rgb) * params.response_time);
    input_rgb += ((texture(OriginalHistory2, vTexCoord).xyz - input_rgb) * pow(params.response_time, 2.0));
    input_rgb += ((texture(OriginalHistory3, vTexCoord).xyz - input_rgb) * pow(params.response_time, 3.0));
    input_rgb += ((texture(OriginalHistory4, vTexCoord).xyz - input_rgb) * pow(params.response_time, 4.0));
    input_rgb += ((texture(OriginalHistory5, vTexCoord).xyz - input_rgb) * pow(params.response_time, 5.0));
    input_rgb += ((texture(OriginalHistory6, vTexCoord).xyz - input_rgb) * pow(params.response_time, 6.0));
    input_rgb += ((texture(OriginalHistory7, vTexCoord).xyz - input_rgb) * pow(params.response_time, 7.0));
    highp vec4 out_color = vec4(input_rgb, 1.0);
    bool is_on_line = mod(vTexCoord.y, cell_height) > texel_height;
    FragColor = vec4(out_color.xyz * float(is_on_line), out_color.w - (0.5 * float(!is_on_line)));
}

