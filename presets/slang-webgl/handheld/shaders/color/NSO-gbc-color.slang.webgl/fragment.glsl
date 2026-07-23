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

uniform highp sampler2D Source;

in highp mat4 profile;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
int color_mode;

void main()
{
    color_mode = int(global.mode);
    highp float lum = profile[3].w;
    highp vec4 screen = pow(texture(Source, vTexCoord), vec4(1.2400000095367431640625, 0.800000011920928955078125, 0.699999988079071044921875, 1.0));
    screen = clamp(screen * lum, vec4(0.0), vec4(1.0));
    screen = profile * screen;
    FragColor = pow(screen, vec4(1.0));
}

