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
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp float video_scale;
    highp float border_texture_scale;
    highp float border_brightness;
    highp float top_x;
    highp float top_y;
    highp float bot_x;
    highp float bot_y;
    highp float flip_border_y;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D BORDER;

in highp vec2 vTexCoord;
in highp vec2 tex_border;
layout(location = 0) out highp vec4 FragColor;
highp vec2 middle;

void main()
{
    middle = vec2(0.5);
    highp vec2 border_scale = (vec2(3840.0, 2800.0) * params.video_scale) / vec2(params.border_texture_scale);
    highp vec2 ratio = border_scale / params.OutputSize.xy;
    highp vec2 top_offset = vec2(params.top_x, params.top_y) * ratio;
    highp vec2 bot_offset = vec2(params.bot_x, params.bot_y) * ratio;
    highp vec2 top_sample = vec2(vTexCoord.x - top_offset.x, vTexCoord.y - top_offset.y);
    highp vec2 bot_sample = vec2(vTexCoord.x - bot_offset.x, vTexCoord.y - bot_offset.y);
    highp vec4 frame = vec4(0.0);
    bool _98 = top_sample.x >= 0.0;
    bool _105;
    if (_98)
    {
        _105 = top_sample.x <= 1.0;
    }
    else
    {
        _105 = _98;
    }
    bool _111;
    if (_105)
    {
        _111 = top_sample.y >= 0.0;
    }
    else
    {
        _111 = _105;
    }
    bool _117;
    if (_111)
    {
        _117 = top_sample.y <= 0.5;
    }
    else
    {
        _117 = _111;
    }
    if (_117)
    {
        frame = texture(Source, top_sample);
    }
    else
    {
        bool _130 = bot_sample.x >= 0.0;
        bool _136;
        if (_130)
        {
            _136 = bot_sample.x <= 1.0;
        }
        else
        {
            _136 = _130;
        }
        bool _142;
        if (_136)
        {
            _142 = bot_sample.y > 0.5;
        }
        else
        {
            _142 = _136;
        }
        bool _148;
        if (_142)
        {
            _148 = bot_sample.y <= 1.0;
        }
        else
        {
            _148 = _142;
        }
        if (_148)
        {
            frame = texture(Source, bot_sample);
        }
    }
    highp vec2 final_tex_border = tex_border;
    if (params.flip_border_y > 0.5)
    {
        final_tex_border.y = 1.0 - final_tex_border.y;
    }
    highp vec4 border = texture(BORDER, final_tex_border);
    FragColor = mix(frame, border * params.border_brightness, vec4(border.w));
}

