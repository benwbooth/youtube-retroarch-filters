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
    highp float BRIGHTEN_SCANLINES;
    highp float BRIGHTEN_LCD;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
};

uniform Push registers;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 pixelCoord = vTexCoord * registers.OriginalSize.xy;
    highp vec2 angle = (pixelCoord - vec2(0.25)) * 6.283185482025146484375;
    highp float yfactor = (registers.BRIGHTEN_SCANLINES + sin(angle.y)) / (registers.BRIGHTEN_SCANLINES + 1.0);
    highp float xfactor = (registers.BRIGHTEN_LCD + sin(angle.x)) / (registers.BRIGHTEN_LCD + 1.0);
    highp vec3 colour = texture(Source, vTexCoord).xyz;
    colour *= (yfactor * xfactor);
    FragColor = vec4(colour, 1.0);
}

