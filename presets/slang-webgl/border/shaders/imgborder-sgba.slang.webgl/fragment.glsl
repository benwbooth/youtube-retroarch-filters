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
    uint FrameCount;
    highp float box_scale;
    highp float location_x;
    highp float location_y;
    highp float in_res_x;
    highp float in_res_y;
    highp float border_on_top;
    highp float border_zoom_x;
    highp float border_zoom_y;
    highp float OS_MASK_TOP;
    highp float OS_MASK_BOTTOM;
    highp float OS_MASK_LEFT;
    highp float OS_MASK_RIGHT;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D BORDER;
uniform highp sampler2D Original;

in highp vec2 screen_coord;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 screen = texture(Source, screen_coord);
    highp vec4 background = texture(BORDER, vTexCoord);
    bool _42 = screen_coord.x < (0.99989998340606689453125 - params.OS_MASK_RIGHT);
    bool _53;
    if (_42)
    {
        _53 = screen_coord.x > (9.9999997473787516355514526367188e-05 + params.OS_MASK_LEFT);
    }
    else
    {
        _53 = _42;
    }
    bool _64;
    if (_53)
    {
        _64 = screen_coord.y < (0.99989998340606689453125 - params.OS_MASK_BOTTOM);
    }
    else
    {
        _64 = _53;
    }
    bool _74;
    if (_64)
    {
        _74 = screen_coord.y > (9.9999997473787516355514526367188e-05 + params.OS_MASK_TOP);
    }
    else
    {
        _74 = _64;
    }
    bool _82;
    if (_74)
    {
        _82 = params.border_on_top > 0.5;
    }
    else
    {
        _82 = _74;
    }
    if (_82)
    {
        background.w *= 0.0;
    }
    FragColor = mix(screen, background, vec4(background.w));
}

