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
};

uniform UBO global;

struct Push
{
    highp float darken_screen;
};

uniform Push params;

uniform highp sampler2D Source;

in highp mat4 profile;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
int color_mode;

void main()
{
    color_mode = int(global.mode);
    highp float lum = profile[3].w;
    highp vec4 screen = pow(texture(Source, vTexCoord), vec4(2.2000000476837158203125 + (params.darken_screen * 1.60000002384185791015625)));
    screen = clamp(screen * lum, vec4(0.0), vec4(1.0));
    screen = profile * screen;
    FragColor = pow(screen, vec4(0.4545454680919647216796875));
}

