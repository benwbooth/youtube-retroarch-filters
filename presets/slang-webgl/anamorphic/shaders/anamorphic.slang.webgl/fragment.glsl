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
    highp float exc;
    highp float upc;
    highp float btc;
    highp float exp_;
    highp float vuc;
    highp float vab;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float AnamorphB(highp float CoordB)
{
    highp float rb = length(CoordB);
    highp float fb = -0.261799395084381103515625;
    if (rb < 0.9900000095367431640625)
    {
        return 1.0;
    }
    return (1.0 - fb) / (1.006000041961669921875 - (fb * rb));
}

highp float AnamorphYP(highp float CoordY)
{
    highp float ryp = length(CoordY);
    highp float fyp = 0.10471975803375244140625;
    if (ryp < 0.925000011920928955078125)
    {
        return 1.0;
    }
    return (1.0 - fyp) / (0.992500007152557373046875 - (fyp * ryp));
}

highp float AnamorphX(highp float CoordX)
{
    if (params.exc == 0.0)
    {
        return 1.0;
    }
    highp float rx = length(CoordX);
    highp float fx = -radians(params.exc);
    return (1.0 - fx) / (1.0 - (fx * rx));
}

highp float AnamorphYU(highp float CoordY)
{
    if (params.vuc == 0.0)
    {
        return 1.0;
    }
    highp float ryu = CoordY;
    highp float fyu = -radians(params.vuc * 0.5);
    if (ryu > 0.0)
    {
        return 1.0;
    }
    return (1.0 - fyu) / (1.0 - (fyu * ryu));
}

highp float AnamorphAB(highp float CoordY)
{
    if (params.vab == 1.0)
    {
        return 1.0;
    }
    highp float rab = CoordY;
    highp float fab = 0.10471975803375244140625;
    if (rab < params.vab)
    {
        return 1.0;
    }
    return (1.0 - fab) / ((1.0 - ((1.0 - params.vab) * 0.100000001490116119384765625)) - (fab * rab));
}

void main()
{
    highp vec2 RCoord = (vTexCoord * 2.0) - vec2(1.0);
    if (params.exp_ == 1.0)
    {
        RCoord.x *= 1.0104999542236328125;
        highp float param = RCoord.x;
        RCoord.x *= AnamorphB(param);
        highp float param_1 = RCoord.y;
        RCoord.y *= AnamorphYP(param_1);
        RCoord.y *= 0.992500007152557373046875;
    }
    highp float param_2 = RCoord.x;
    RCoord.x *= AnamorphX(param_2);
    highp float param_3 = RCoord.y;
    RCoord.y *= AnamorphYU(param_3);
    highp float param_4 = RCoord.y;
    RCoord.y *= AnamorphAB(param_4);
    RCoord = (RCoord * 0.5) + vec2(0.5);
    RCoord.y = (RCoord.y + ((params.upc + (params.vuc * 0.949999988079071044921875)) * 0.00999999977648258209228515625)) / (1.0 + (((params.upc + params.btc) + (params.vuc * 0.949999988079071044921875)) * 0.00999999977648258209228515625));
    highp vec3 res = texture(Source, RCoord).xyz;
    FragColor = vec4(res, 0.0);
}

