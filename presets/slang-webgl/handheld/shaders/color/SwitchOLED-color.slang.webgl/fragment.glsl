#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp float mode;
    highp float white_toggle;
};

uniform UBO global;

uniform highp sampler2D Source;

in highp mat4 profile;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
int color_mode;
bool white;

void main()
{
    color_mode = int(global.mode);
    white = global.white_toggle != 0.0;
    highp float lum = profile[3].w;
    highp vec4 screen = pow(texture(Source, vTexCoord), vec4(2.2000000476837158203125));
    screen = clamp(screen * lum, vec4(0.0), vec4(1.0));
    screen = profile * screen;
    FragColor = pow(screen, vec4(0.4545454680919647216796875));
}

