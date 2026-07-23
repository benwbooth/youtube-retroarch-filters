#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalHistorySize1;
    highp vec4 OriginalHistorySize2;
    highp vec4 OriginalHistorySize3;
    highp vec4 OriginalHistorySize4;
    highp vec4 OriginalHistorySize5;
    highp float RESSWITCH_ENABLE;
    highp float RESSWITCH_GLITCH_TRESHOLD;
    highp float RESSWITCH_GLITCH_BAR_STR;
    highp float RESSWITCH_GLITCH_BAR_SIZE;
    highp float RESSWITCH_GLITCH_BAR_SMOOTH;
    highp float RESSWITCH_GLITCH_SHAKE_MAX;
    highp float RESSWITCH_GLITCH_ROT_MAX;
    highp float RESSWITCH_GLITCH_WOB_MAX;
    uint FrameCount;
};

uniform UBO global;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp float vSwitchres_bar_size;
in highp float vSwitchres_show_bar;
layout(location = 0) out highp vec4 FragColor;
in highp float vWobblyAmp;
in highp float vWobPhase;

void main()
{
    highp vec2 co = vTexCoord;
    highp float switchresglitch = 0.0;
    highp float sin_formula1 = sin((3.1415927410125732421875 * (co.y - 1.0)) / vSwitchres_bar_size);
    highp float sin_formula2 = -sin((3.1415927410125732421875 * co.y) / vSwitchres_bar_size);
    if (co.y > 1.0)
    {
        if (co.y < (1.0 + vSwitchres_bar_size))
        {
            switchresglitch = pow(sin_formula1, global.RESSWITCH_GLITCH_BAR_SMOOTH) * vSwitchres_show_bar;
        }
    }
    else
    {
        if (co.y < 0.0)
        {
            if (co.y > (-vSwitchres_bar_size))
            {
                switchresglitch = pow(sin_formula2, global.RESSWITCH_GLITCH_BAR_SMOOTH) * vSwitchres_show_bar;
            }
        }
    }
    FragColor = texture(Source, co) + vec4(switchresglitch * vSwitchres_show_bar);
    highp float wobbly = 0.0;
    if (vWobblyAmp > 0.0)
    {
        wobbly = sin((co.y * 20.0) + vWobPhase) * vWobblyAmp;
        co.x += wobbly;
    }
    FragColor = texture(Source, co) + vec4(switchresglitch * vSwitchres_show_bar);
}

