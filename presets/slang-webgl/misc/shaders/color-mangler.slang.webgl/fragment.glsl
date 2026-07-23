#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
};

uniform UBO global;

struct Push
{
    highp float gamma_boost_r;
    highp float gamma_boost_g;
    highp float gamma_boost_b;
    highp float sat;
    highp float lum;
    highp float cntrst;
    highp float r;
    highp float g;
    highp float b;
    highp float rg;
    highp float rb;
    highp float gr;
    highp float gb;
    highp float br;
    highp float bg;
    highp float blr;
    highp float blg;
    highp float blb;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 screen = pow(texture(Source, vTexCoord), vec4(2.2000000476837158203125));
    highp vec4 avglum = vec4(0.5);
    screen = mix(screen, avglum, vec4(1.0 - params.cntrst));
    highp mat4 color = mat4(vec4(params.r, params.rg, params.rb, 0.0), vec4(params.gr, params.g, params.gb, 0.0), vec4(params.br, params.bg, params.b, 0.0), vec4(params.blr, params.blg, params.blb, 0.0));
    highp mat4 adjust = mat4(vec4(((1.0 - params.sat) * 0.2125999927520751953125) + params.sat, (1.0 - params.sat) * 0.2125999927520751953125, (1.0 - params.sat) * 0.2125999927520751953125, 1.0), vec4((1.0 - params.sat) * 0.715200006961822509765625, ((1.0 - params.sat) * 0.715200006961822509765625) + params.sat, (1.0 - params.sat) * 0.715200006961822509765625, 1.0), vec4((1.0 - params.sat) * 0.072200000286102294921875, (1.0 - params.sat) * 0.072200000286102294921875, ((1.0 - params.sat) * 0.072200000286102294921875) + params.sat, 1.0), vec4(0.0, 0.0, 0.0, 1.0));
    color = color * adjust;
    screen = clamp(screen * params.lum, vec4(0.0), vec4(1.0));
    screen = color * screen;
    highp vec3 out_gamma = vec3(1.0) / (vec3(2.2000000476837158203125) - vec3(params.gamma_boost_r, params.gamma_boost_g, params.gamma_boost_b));
    FragColor = pow(screen, vec4(out_gamma, 1.0));
}

