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
    highp vec2 angle = (((pixelCoord * 192.0) * registers.OriginalSize.w) - vec2(0.25)) * 6.283185482025146484375;
    highp float yfactor = (registers.BRIGHTEN_SCANLINES + sin(angle.y)) / (registers.BRIGHTEN_SCANLINES + 1.0);
    highp float xfactor = (registers.BRIGHTEN_LCD + sin(angle.x)) / (registers.BRIGHTEN_LCD + 1.0);
    highp vec3 colour = texture(Source, vTexCoord).xyz;
    colour = pow(colour, vec3(1.90999996662139892578125));
    colour = mat3(vec3(0.87000000476837158203125, 0.100000001490116119384765625, 0.100000001490116119384765625), vec3(0.25499999523162841796875, 0.644999980926513671875, 0.17000000178813934326171875), vec3(-0.125, 0.25499999523162841796875, 0.730000019073486328125)) * (colour * 0.88999998569488525390625);
    colour = clamp(pow(colour, vec3(0.523560225963592529296875)), vec3(0.0), vec3(1.0));
    colour *= (yfactor * xfactor);
    FragColor = vec4(colour, 1.0);
}

