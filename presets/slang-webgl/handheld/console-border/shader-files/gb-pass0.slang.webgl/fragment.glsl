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
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp vec4 OriginalHistorySize1;
    highp float baseline_alpha;
    highp float grey_balance;
    highp float response_time;
    highp float video_scale;
};

uniform Push registers;

uniform highp sampler2D Source;
uniform highp sampler2D OriginalHistory1;
uniform highp sampler2D OriginalHistory2;
uniform highp sampler2D OriginalHistory3;
uniform highp sampler2D OriginalHistory4;
uniform highp sampler2D OriginalHistory5;
uniform highp sampler2D OriginalHistory6;
uniform highp sampler2D OriginalHistory7;
uniform highp sampler2D COLOR_PALETTE;

in highp vec2 vTexCoord;
in highp vec2 dot_size;
in highp vec2 one_texel;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp float is_on_dot = 0.0;
    bool _26 = mod(vTexCoord.x, dot_size.x) > one_texel.x;
    bool _40;
    if (_26)
    {
        _40 = mod(vTexCoord.y, dot_size.y * 1.00010001659393310546875) > one_texel.y;
    }
    else
    {
        _40 = _26;
    }
    if (_40)
    {
        is_on_dot = 1.0;
    }
    highp vec3 input_rgb = abs(vec3(1.0) - texture(Source, vTexCoord).xyz);
    input_rgb += ((abs(vec3(1.0) - texture(OriginalHistory1, vTexCoord).xyz) - input_rgb) * registers.response_time);
    input_rgb += ((abs(vec3(1.0) - texture(OriginalHistory2, vTexCoord).xyz) - input_rgb) * pow(registers.response_time, 2.0));
    input_rgb += ((abs(vec3(1.0) - texture(OriginalHistory3, vTexCoord).xyz) - input_rgb) * pow(registers.response_time, 3.0));
    input_rgb += ((abs(vec3(1.0) - texture(OriginalHistory4, vTexCoord).xyz) - input_rgb) * pow(registers.response_time, 4.0));
    input_rgb += ((abs(vec3(1.0) - texture(OriginalHistory5, vTexCoord).xyz) - input_rgb) * pow(registers.response_time, 5.0));
    input_rgb += ((abs(vec3(1.0) - texture(OriginalHistory6, vTexCoord).xyz) - input_rgb) * pow(registers.response_time, 6.0));
    input_rgb += ((abs(vec3(1.0) - texture(OriginalHistory7, vTexCoord).xyz) - input_rgb) * pow(registers.response_time, 7.0));
    highp float rgb_to_alpha = (((input_rgb.x + input_rgb.y) + input_rgb.z) / registers.grey_balance) + (is_on_dot * registers.baseline_alpha);
    highp vec4 out_color = vec4(texture(COLOR_PALETTE, vec2(0.75, 0.5)).xyz, rgb_to_alpha);
    out_color.w *= is_on_dot;
    FragColor = out_color;
}

