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
    highp float PRINT_RESOLUTION_TEXT_ON;
};

uniform Push params;

uniform highp sampler2D TextGeneratePass;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float PRINT_RESOLUTION_TEXT_ON;

highp vec4 PreMultAlphaBlend(highp vec4 color_under, highp vec4 color_over)
{
    highp vec4 out_color = vec4(color_over.xyz + (color_under.xyz * (1.0 - color_over.w)), clamp(color_under.w + color_over.w, 0.0, 1.0));
    return out_color;
}

void main()
{
    PRINT_RESOLUTION_TEXT_ON = params.PRINT_RESOLUTION_TEXT_ON;
    highp vec4 in_pass_color = texture(TextGeneratePass, vTexCoord);
    FragColor = in_pass_color;
    bool _69 = PRINT_RESOLUTION_TEXT_ON == 1.0;
    bool _83;
    if (_69)
    {
        _83 = vTexCoord.x > (params.OutputSize.z * 2.0);
    }
    else
    {
        _83 = _69;
    }
    bool _93;
    if (_83)
    {
        _93 = vTexCoord.y > (params.OutputSize.w * 2.0);
    }
    else
    {
        _93 = _83;
    }
    if (_93)
    {
        highp vec2 ps = params.OutputSize.zw;
        highp vec2 outline_offset_mult = ps;
        outline_offset_mult.x *= max(floor((params.OutputSize.x / 240.0) + 0.00999999977648258209228515625), 1.0);
        outline_offset_mult.y *= max(floor((params.OutputSize.y / 200.0) + 0.00999999977648258209228515625), 1.0);
        highp vec4 text_rgba = vec4(FragColor.w);
        highp vec4 _133 = text_rgba;
        highp vec3 _135 = _133.xyz * vec3(1.0, 1.0, 0.0);
        text_rgba.x = _135.x;
        text_rgba.y = _135.y;
        text_rgba.z = _135.z;
        text_rgba.w += texture(TextGeneratePass, vTexCoord + (outline_offset_mult * vec2(1.0, 0.0))).w;
        text_rgba.w += texture(TextGeneratePass, vTexCoord + (outline_offset_mult * vec2(0.0, 1.0))).w;
        text_rgba.w += texture(TextGeneratePass, vTexCoord + (outline_offset_mult * vec2(1.0))).w;
        text_rgba.w += texture(TextGeneratePass, vTexCoord + (outline_offset_mult * vec2(-1.0, 1.0))).w;
        text_rgba.w += texture(TextGeneratePass, vTexCoord + (outline_offset_mult * vec2(-1.0, 0.0))).w;
        text_rgba.w += texture(TextGeneratePass, vTexCoord + (outline_offset_mult * vec2(0.0, -1.0))).w;
        text_rgba.w += texture(TextGeneratePass, vTexCoord + (outline_offset_mult * vec2(-1.0))).w;
        text_rgba.w += texture(TextGeneratePass, vTexCoord + (outline_offset_mult * vec2(1.0, -1.0))).w;
        text_rgba = clamp(text_rgba, vec4(0.0), vec4(1.0));
        highp vec4 param = FragColor;
        highp vec4 param_1 = text_rgba;
        highp vec3 _248 = PreMultAlphaBlend(param, param_1).xyz;
        FragColor.x = _248.x;
        FragColor.y = _248.y;
        FragColor.z = _248.z;
    }
}

