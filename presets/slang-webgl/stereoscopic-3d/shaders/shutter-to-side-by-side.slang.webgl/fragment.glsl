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
    highp float ZOOM;
    highp float vert_pos;
    highp float horz_pos;
    highp float separation;
    highp float flicker;
    highp float height_mod;
    highp float swap_eye;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D OriginalHistory1;

in highp vec2 left_coord;
in highp vec2 right_coord;
in highp float timer;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 left_screen = texture(Source, left_coord);
    highp vec4 left_hold = texture(OriginalHistory1, left_coord);
    highp vec4 right_screen = texture(Source, right_coord);
    highp vec4 right_hold = texture(OriginalHistory1, right_coord);
    left_screen = (left_screen * timer) + ((left_hold * (1.0 - timer)) * params.flicker);
    right_screen = (right_screen * (1.0 - timer)) + ((right_hold * timer) * params.flicker);
    FragColor = left_screen + right_screen;
}

