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
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 FinalViewportSize;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D Original;

in highp vec2 vContentCoords;
in highp vec2 vViewportCoords;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    bool _17 = vContentCoords.x < 0.0;
    bool _25;
    if (!_17)
    {
        _25 = vContentCoords.x > 1.0;
    }
    else
    {
        _25 = _17;
    }
    bool _33;
    if (!_25)
    {
        _33 = vContentCoords.y < 0.0;
    }
    else
    {
        _33 = _25;
    }
    bool _40;
    if (!_33)
    {
        _40 = vContentCoords.y > 1.0;
    }
    else
    {
        _40 = _33;
    }
    highp vec3 pixel_out;
    if (_40)
    {
        pixel_out = texture(Source, vViewportCoords).xyz;
    }
    else
    {
        pixel_out = texture(Original, vContentCoords).xyz;
    }
    FragColor = vec4(pixel_out, 1.0);
}

