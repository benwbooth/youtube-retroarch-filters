#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    highp float crtFrame;
    highp float bgMode;
    highp float bgR;
    highp float bgG;
    highp float bgB;
    highp float ledMode;
    highp float ledR;
    highp float ledG;
    highp float ledB;
    highp float ledSpeed;
    highp float ledBrightness;
};

uniform Push params;

uniform highp sampler2D LAST_PASS;
uniform highp sampler2D TVBORDER1;
uniform highp sampler2D BGPASS2;
uniform highp sampler2D TVBORDER2;
uniform highp sampler2D TVBORDER2BG;
uniform highp sampler2D TVBORDER2LED;
uniform highp sampler2D TVBORDER3;
uniform highp sampler2D TVBORDER3BG;
uniform highp sampler2D TVBORDER3LED;
uniform highp sampler2D SHAPE2;
uniform highp sampler2D SHAPE1;
uniform highp sampler2D MONITORBORDER;

in highp vec2 screen_coord_fix;
in highp vec2 frame_coord;
in highp float screen_ratio;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 screen_coord;

void main()
{
    highp vec3 screen = texture(LAST_PASS, screen_coord_fix).xyz;
    highp vec4 backgroundBG = vec4(0.0);
    highp vec3 backgroundLED = vec3(0.0);
    highp vec3 BGcolor = vec3(0.0);
    highp vec3 LEDcolor = vec3(0.0);
    highp vec4 borders = vec4(0.0);
    highp vec4 background;
    if (params.crtFrame == 1.0)
    {
        background = texture(TVBORDER1, frame_coord);
        highp float Sratio = screen_ratio / 1.77777779102325439453125;
        if (vTexCoord.x < 0.300000011920928955078125)
        {
            borders = vec4(texture(TVBORDER1, vec2(vTexCoord.x * Sratio, frame_coord.y)).xyz, 0.0);
        }
        if (vTexCoord.x > 0.699999988079071044921875)
        {
            borders = vec4(texture(TVBORDER1, vec2(1.0 + ((vTexCoord.x - 1.0) * Sratio), frame_coord.y)).xyz, 0.0);
        }
        highp vec2 sidebar = vec2(((vTexCoord.x * global.OutputSize.x) - 25.0) / 5.0, (((1.0 - vTexCoord.x) * global.OutputSize.x) - 25.0) / 5.0);
        bool _130 = screen_ratio < 1.77777779102325439453125;
        bool _136;
        if (_130)
        {
            _136 = screen_ratio > 1.40185201168060302734375;
        }
        else
        {
            _136 = _130;
        }
        if (_136)
        {
            if (sidebar.x < 0.0)
            {
                borders.w = 1.0;
            }
            else
            {
                if (sidebar.x < 1.0)
                {
                    borders.w += (-sidebar.x);
                }
            }
            if (sidebar.y < 0.0)
            {
                borders.w = 1.0;
            }
            else
            {
                if (sidebar.y < 1.0)
                {
                    borders.w += (-sidebar.y);
                }
            }
        }
    }
    bool _181 = params.crtFrame == 2.0;
    bool _189;
    if (!_181)
    {
        _189 = params.crtFrame == 3.0;
    }
    else
    {
        _189 = _181;
    }
    if (_189)
    {
        highp float BG_R = params.bgR / 100.0;
        highp float BG_G = params.bgG / 100.0;
        highp float BG_B = params.bgB / 100.0;
        highp float LED_R = params.ledR / 100.0;
        highp float LED_G = params.ledG / 100.0;
        highp float LED_B = params.ledB / 100.0;
        bool _225 = params.bgMode > 0.0;
        bool _231;
        if (_225)
        {
            _231 = params.bgMode < 3.0;
        }
        else
        {
            _231 = _225;
        }
        if (_231)
        {
            BGcolor = vec3(BG_R, BG_G, BG_B);
        }
        if (params.bgMode > 1.0)
        {
            BGcolor += texture(BGPASS2, vec2(0.0)).xyz;
        }
        if (params.ledMode == 1.0)
        {
            LEDcolor = vec3(LED_R, LED_G, LED_B);
        }
        if (params.ledMode == 2.0)
        {
            highp float LED_Speed = (float(global.FrameCount) * params.ledSpeed) / 1000.0;
            LEDcolor = vec3(sin(LED_Speed), sin(LED_Speed - 2.0943949222564697265625), sin(LED_Speed - 4.188789844512939453125)) + vec3(1.0);
        }
        if (params.ledMode == 3.0)
        {
            LEDcolor += (texture(BGPASS2, vec2(0.0)).xyz * 5.0);
        }
        if (params.ledMode >= 2.0)
        {
            highp float LED_Brightness = params.ledBrightness / 100.0;
            LEDcolor *= LED_Brightness;
        }
    }
    if (params.crtFrame == 2.0)
    {
        background = texture(TVBORDER2, frame_coord);
        backgroundBG = texture(TVBORDER2BG, frame_coord);
        backgroundLED = texture(TVBORDER2LED, frame_coord).xyz;
    }
    highp vec3 shape;
    if (params.crtFrame == 3.0)
    {
        background = texture(TVBORDER3, frame_coord);
        backgroundBG = texture(TVBORDER3BG, frame_coord);
        backgroundLED = texture(TVBORDER3LED, frame_coord).xyz;
        shape = texture(SHAPE2, frame_coord).xyz;
    }
    else
    {
        shape = texture(SHAPE1, frame_coord).xyz;
    }
    if (params.crtFrame == 4.0)
    {
        background = texture(MONITORBORDER, frame_coord);
    }
    highp float x = (((vTexCoord.x + 1.0) * (vTexCoord.y + 1.0)) * (mod(float(global.FrameCount), 1000.0) + 10.0)) * 10.0;
    highp vec3 grain = vec3(mod((mod(x, 10.0) + 1.0) * (mod(x, 100.0) + 1.0), 0.00999999977648258209228515625) - 0.004999999888241291046142578125);
    FragColor = vec4(mix(mix(mix((screen + shape) + grain, background.xyz, vec3(background.w)), (backgroundBG.xyz * BGcolor) + (backgroundLED * LEDcolor), vec3(backgroundBG.w)), borders.xyz, vec3(borders.w)), 1.0);
}

