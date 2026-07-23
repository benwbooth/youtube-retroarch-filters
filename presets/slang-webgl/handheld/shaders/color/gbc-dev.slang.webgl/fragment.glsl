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

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 grayscale(highp vec3 col)
{
    return vec3(dot(col, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)));
}

void main()
{
    highp float saturation = 1.0;
    highp float Display_gamma = 2.2000000476837158203125;
    highp float CRT_gamma = 2.2000000476837158203125;
    highp float luminance = 1.12000000476837158203125;
    highp vec3 gamma = vec3(CRT_gamma / Display_gamma);
    highp vec3 res = texture(Source, vTexCoord).xyz;
    highp vec3 param = res;
    res = mix(grayscale(param), res, vec3(saturation));
    res = pow(res, gamma);
    highp vec4 c = vec4(clamp(res * luminance, vec3(0.0), vec3(1.0)), 1.0);
    highp float r = c.x;
    highp float g = c.y;
    highp float b = c.z;
    highp float a = c.w;
    highp float w = ((r * 0.730000019073486328125) + (g * 0.2700000107288360595703125)) + (b * 0.0);
    highp float q = ((r * 0.085000000894069671630859375) + (g * 0.675000011920928955078125)) + (b * 0.23999999463558197021484375);
    highp float e = ((r * 0.085000000894069671630859375) + (g * 0.23999999463558197021484375)) + (b * 0.675000011920928955078125);
    saturation = 1.0;
    Display_gamma = 1.7000000476837158203125;
    CRT_gamma = 1.0;
    luminance = 1.0;
    res = vec3(w, q, e);
    highp vec3 _128 = vec3(CRT_gamma / Display_gamma);
    gamma = _128;
    gamma = _128;
    highp vec3 param_1 = res;
    res = mix(grayscale(param_1), res, vec3(saturation));
    res = pow(res, gamma);
    FragColor = vec4(clamp(res * luminance, vec3(0.0), vec3(1.0)), 1.0);
}

