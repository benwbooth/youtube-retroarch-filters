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
    highp vec4 ds_hybrid_view_refpassSize;
    highp vec4 OutputSize;
    highp float screen_toggle;
    highp float show_both_screens;
    highp float filter_small;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D ds_hybrid_view_refpass;

in highp float HalfScaledScreenGap;
in highp float ScaledScreenGap;
in highp vec2 vTexCoord;
in highp float VerticalAlignmentAdjustment;
layout(location = 0) out highp vec4 FragColor;

highp vec2 ignoreScreenGap(highp vec2 coord)
{
    highp vec2 _29;
    if (coord.y > (0.5 - HalfScaledScreenGap))
    {
        _29 = coord + vec2(0.0, ScaledScreenGap);
    }
    else
    {
        _29 = coord;
    }
    return _29;
}

highp float showWhichScreens(highp float yCoord)
{
    highp float _53;
    if (params.show_both_screens > 0.5)
    {
        _53 = 1.0;
    }
    else
    {
        highp float _62;
        if (params.screen_toggle > 0.5)
        {
            _62 = ceil((0.5 - HalfScaledScreenGap) - yCoord);
        }
        else
        {
            _62 = floor((0.5 + HalfScaledScreenGap) + yCoord);
        }
        _53 = _62;
    }
    return _53;
}

void main()
{
    highp float _87;
    if (params.screen_toggle > 0.5)
    {
        _87 = 0.5 + HalfScaledScreenGap;
    }
    else
    {
        _87 = 0.0;
    }
    highp vec2 bigCoord = vTexCoord + vec2(0.0, _87);
    highp vec2 smallCoord = (vTexCoord * vec2(3.0)) + vec2(-3.0, VerticalAlignmentAdjustment);
    FragColor = texture(Source, bigCoord);
    highp vec4 _120;
    if (params.filter_small > 0.5)
    {
        highp vec2 param = smallCoord;
        _120 = texture(Source, ignoreScreenGap(param));
    }
    else
    {
        highp vec2 param_1 = smallCoord;
        _120 = texture(ds_hybrid_view_refpass, ignoreScreenGap(param_1));
    }
    highp float param_2 = smallCoord.y;
    FragColor += (_120 * vec4(showWhichScreens(param_2)));
}

