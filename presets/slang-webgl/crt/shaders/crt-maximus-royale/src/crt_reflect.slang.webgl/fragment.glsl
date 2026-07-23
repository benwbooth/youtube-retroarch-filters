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
    highp float crtFrame;
    highp float Xscale;
    highp float Yscale;
};

uniform Push params;

uniform highp sampler2D maximus_refpass;
uniform highp sampler2D Source;

in highp vec2 screen_coord;
in highp vec2 resize_coord;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

void main()
{
    highp float curveFactor = 0.14000000059604644775390625;
    highp float scaleFactor = 1.0;
    highp float borderAdjustment = 0.9900000095367431640625;
    if (params.crtFrame == 3.0)
    {
        scaleFactor = 0.834999978542327880859375;
    }
    if (params.crtFrame == 4.0)
    {
        curveFactor = 0.100000001490116119384765625;
        scaleFactor = 0.920000016689300537109375;
        borderAdjustment = 1.03499996662139892578125;
    }
    highp vec2 LightsCoordPre = (screen_coord / cos((screen_coord.yx * vec2(3.0, 4.0)) * curveFactor)) / vec2(scaleFactor);
    highp vec2 LightsCoord = vec2(0.5) + (LightsCoordPre / vec2(borderAdjustment));
    highp vec2 LightsCoordScale = vec2(0.5) + (LightsCoordPre / resize_coord);
    highp vec2 LightsCoordInv = vec2(1.0) - LightsCoord;
    highp vec2 LightsCoordHalf = LightsCoord / vec2(2.0);
    highp vec2 LightsCoordHalfInv = LightsCoordHalf - vec2(0.5);
    highp vec2 rezCoords = ((vec2(0.5) / resize_coord) * borderAdjustment) - vec2(0.5);
    highp vec2 newLightsCoord = LightsCoord;
    bool _97 = LightsCoordScale.x > (-0.0500000007450580596923828125);
    bool _104;
    if (_97)
    {
        _104 = LightsCoordScale.x < 1.0499999523162841796875;
    }
    else
    {
        _104 = _97;
    }
    bool _111;
    if (_104)
    {
        _111 = LightsCoordScale.y > (-0.0500000007450580596923828125);
    }
    else
    {
        _111 = _104;
    }
    bool _117;
    if (_111)
    {
        _117 = LightsCoordScale.y < 1.0499999523162841796875;
    }
    else
    {
        _117 = _111;
    }
    if (_117)
    {
        bool _123 = LightsCoord.x < 0.0;
        bool _132;
        if (_123)
        {
            _132 = (-LightsCoordHalf.x) < LightsCoord.y;
        }
        else
        {
            _132 = _123;
        }
        bool _141;
        if (_132)
        {
            _141 = (-LightsCoordHalf.x) < LightsCoordInv.y;
        }
        else
        {
            _141 = _132;
        }
        if (_141)
        {
            newLightsCoord.x = (-LightsCoord.x) - rezCoords.x;
            newLightsCoord.y *= ((1.0 - LightsCoord.x) + (rezCoords.y * 2.0));
            newLightsCoord.y += ((LightsCoord.x / 2.0) - rezCoords.y);
        }
        bool _174 = LightsCoord.x > 1.0;
        bool _182;
        if (_174)
        {
            _182 = LightsCoordHalfInv.x < LightsCoord.y;
        }
        else
        {
            _182 = _174;
        }
        bool _190;
        if (_182)
        {
            _190 = LightsCoordHalfInv.x < LightsCoordInv.y;
        }
        else
        {
            _190 = _182;
        }
        if (_190)
        {
            newLightsCoord.x = (2.0 - LightsCoord.x) + rezCoords.x;
            newLightsCoord.y *= ((1.0 - LightsCoordInv.x) + (rezCoords.y * 2.0));
            newLightsCoord.y += ((LightsCoordInv.x / 2.0) - rezCoords.y);
        }
        bool _223 = LightsCoord.y < 0.0;
        bool _232;
        if (_223)
        {
            _232 = (-LightsCoordHalf.y) < LightsCoord.x;
        }
        else
        {
            _232 = _223;
        }
        bool _241;
        if (_232)
        {
            _241 = (-LightsCoordHalf.y) < LightsCoordInv.x;
        }
        else
        {
            _241 = _232;
        }
        if (_241)
        {
            newLightsCoord.y = (-LightsCoord.y) - rezCoords.y;
            newLightsCoord.x *= ((1.0 - LightsCoord.y) + (rezCoords.x * 2.0));
            newLightsCoord.x += ((LightsCoord.y / 2.0) - rezCoords.x);
        }
        bool _274 = LightsCoord.y > 1.0;
        bool _282;
        if (_274)
        {
            _282 = LightsCoordHalfInv.y < LightsCoord.x;
        }
        else
        {
            _282 = _274;
        }
        bool _290;
        if (_282)
        {
            _290 = LightsCoordHalfInv.y < LightsCoordInv.x;
        }
        else
        {
            _290 = _282;
        }
        if (_290)
        {
            newLightsCoord.y = (2.0 - LightsCoord.y) + rezCoords.y;
            newLightsCoord.x *= ((1.0 - LightsCoordInv.y) + (rezCoords.x * 2.0));
            newLightsCoord.x += ((LightsCoordInv.y / 2.0) - rezCoords.x);
        }
    }
    bool _323 = LightsCoord.x > 0.0;
    bool _329;
    if (_323)
    {
        _329 = LightsCoord.x < 1.0;
    }
    else
    {
        _329 = _323;
    }
    bool _335;
    if (_329)
    {
        _335 = LightsCoord.y > 0.0;
    }
    else
    {
        _335 = _329;
    }
    bool _341;
    if (_335)
    {
        _341 = LightsCoord.y < 1.0;
    }
    else
    {
        _341 = _335;
    }
    if (_341)
    {
        newLightsCoord = LightsCoordScale;
    }
    highp vec4 lightSource = texture(maximus_refpass, newLightsCoord);
    FragColor = lightSource;
}

