#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 SourceSize;
    vec4 OriginalHistorySize1;
    vec4 OriginalHistorySize2;
    vec4 OriginalHistorySize3;
    vec4 OriginalHistorySize4;
    vec4 OriginalHistorySize5;
    float RESSWITCH_ENABLE;
    float RESSWITCH_GLITCH_TRESHOLD;
    float RESSWITCH_GLITCH_BAR_STR;
    float RESSWITCH_GLITCH_BAR_SIZE;
    float RESSWITCH_GLITCH_BAR_SMOOTH;
    float RESSWITCH_GLITCH_SHAKE_MAX;
    float RESSWITCH_GLITCH_ROT_MAX;
    float RESSWITCH_GLITCH_WOB_MAX;
    uint FrameCount;
};

uniform UBO global;

out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float vWobblyAmp;
out float vSwitchres_show_bar;
out float vWobPhase;
out float vSwitchres_bar_size;
layout(location = 0) in vec4 Position;

bool changed_enough(vec2 current, vec2 past)
{
    bool _37 = (abs(current.y - past.y) / current.y) > global.RESSWITCH_GLITCH_TRESHOLD;
    bool _54;
    if (!_37)
    {
        _54 = (abs(current.x - past.x) / current.x) > global.RESSWITCH_GLITCH_TRESHOLD;
    }
    else
    {
        _54 = _37;
    }
    return _54;
}

void main()
{
    float z = 1.0;
    float sty = 1.0;
    float stx = 1.0;
    float rx = 0.0;
    float ry = 0.0;
    float sx1 = 0.0;
    float sy1 = 0.0;
    float tx = 0.0;
    float ty = 0.0;
    float angleZ = 0.0;
    vTexCoord = TexCoord * 1.00010001659393310546875;
    vWobblyAmp = 0.0;
    vSwitchres_show_bar = 0.0;
    bool skip_glitch = (((((global.OriginalHistorySize1.x + global.OriginalHistorySize1.y) + (global.OriginalHistorySize2.x + global.OriginalHistorySize2.y)) + (global.OriginalHistorySize3.x + global.OriginalHistorySize3.y)) + (global.OriginalHistorySize4.x + global.OriginalHistorySize4.y)) + (global.OriginalHistorySize5.x + global.OriginalHistorySize5.y)) == 0.0;
    bool _120 = global.RESSWITCH_ENABLE > 0.5;
    bool _129;
    if (_120)
    {
        _129 = global.FrameCount > 10u;
    }
    else
    {
        _129 = _120;
    }
    if (_129 && (!skip_glitch))
    {
        vWobPhase = float(global.FrameCount) * 0.00999999977648258209228515625;
        vSwitchres_bar_size = global.RESSWITCH_GLITCH_SHAKE_MAX * global.RESSWITCH_GLITCH_BAR_SIZE;
        vec2 param = global.SourceSize.xy;
        vec2 param_1 = global.OriginalHistorySize1.xy;
        if (changed_enough(param, param_1))
        {
            vWobblyAmp = global.RESSWITCH_GLITCH_WOB_MAX * 0.001000000047497451305389404296875;
            vSwitchres_show_bar = global.RESSWITCH_GLITCH_BAR_STR;
            vTexCoord.y += (global.RESSWITCH_GLITCH_SHAKE_MAX * 0.5);
            rx = (global.RESSWITCH_GLITCH_ROT_MAX * 1.0) * 0.20000000298023223876953125;
        }
        else
        {
            vec2 param_2 = global.SourceSize.xy;
            vec2 param_3 = global.OriginalHistorySize2.xy;
            if (changed_enough(param_2, param_3))
            {
                vWobblyAmp = global.RESSWITCH_GLITCH_WOB_MAX * 0.00999999977648258209228515625;
                vSwitchres_show_bar = global.RESSWITCH_GLITCH_BAR_STR;
                vTexCoord.y += (global.RESSWITCH_GLITCH_SHAKE_MAX * (-1.0));
                rx = (global.RESSWITCH_GLITCH_ROT_MAX * (-1.0)) * 0.20000000298023223876953125;
            }
            else
            {
                vec2 param_4 = global.SourceSize.xy;
                vec2 param_5 = global.OriginalHistorySize3.xy;
                if (changed_enough(param_4, param_5))
                {
                    vWobblyAmp = global.RESSWITCH_GLITCH_WOB_MAX * 0.100000001490116119384765625;
                    vSwitchres_show_bar = global.RESSWITCH_GLITCH_BAR_STR;
                    vTexCoord.y += (global.RESSWITCH_GLITCH_SHAKE_MAX * 0.5);
                    rx = (global.RESSWITCH_GLITCH_ROT_MAX * 0.5) * 0.20000000298023223876953125;
                }
                else
                {
                    vec2 param_6 = global.SourceSize.xy;
                    vec2 param_7 = global.OriginalHistorySize4.xy;
                    if (changed_enough(param_6, param_7))
                    {
                        vWobblyAmp = global.RESSWITCH_GLITCH_WOB_MAX * 0.00999999977648258209228515625;
                        vSwitchres_show_bar = global.RESSWITCH_GLITCH_BAR_STR;
                        vTexCoord.y += (global.RESSWITCH_GLITCH_SHAKE_MAX * (-0.5));
                        rx = (global.RESSWITCH_GLITCH_ROT_MAX * (-0.5)) * 0.20000000298023223876953125;
                    }
                    else
                    {
                        vec2 param_8 = global.SourceSize.xy;
                        vec2 param_9 = global.OriginalHistorySize5.xy;
                        if (changed_enough(param_8, param_9))
                        {
                            vWobblyAmp = global.RESSWITCH_GLITCH_WOB_MAX * 0.001000000047497451305389404296875;
                            vSwitchres_show_bar = global.RESSWITCH_GLITCH_BAR_STR;
                            vTexCoord.y += (global.RESSWITCH_GLITCH_SHAKE_MAX * 0.25);
                            rx = (global.RESSWITCH_GLITCH_ROT_MAX * 0.25) * 0.20000000298023223876953125;
                        }
                    }
                }
            }
        }
    }
    mat4 projectionMatrix = mat4(vec4(stx, sx1, 0.0, tx), vec4(sy1, sty, 0.0, ty), vec4(0.0, 0.0, -1.0, 0.0), vec4(-ry, rx, 0.0, z));
    mat4 m4rotationZ = mat4(vec4(cos(angleZ), -sin(angleZ), 0.0, 0.0), vec4(sin(angleZ), cos(angleZ), 0.0, 0.0), vec4(0.0, 0.0, 1.0, 0.0), vec4(0.0, 0.0, 0.0, 1.0));
    gl_Position = ((global.MVP * Position) * projectionMatrix) * m4rotationZ;
}

