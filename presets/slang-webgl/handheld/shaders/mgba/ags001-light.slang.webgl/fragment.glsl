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
    highp float reflectionBrightness;
    highp float reflectionDistanceX;
    highp float reflectionDistanceY;
    highp float lightBrightness;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 reflectionDistance = vec2(params.reflectionDistanceX, params.reflectionDistanceY);
    highp float sp = pow(2.0, params.lightBrightness);
    highp float dc = pow(2.0, -params.lightBrightness);
    highp float s = (sp - dc) / (sp + dc);
    highp vec2 radius = (vTexCoord - vec2(0.5)) * vec2(2.5 * s);
    radius = pow(abs(radius), vec2(4.0));
    highp vec3 bleed = vec3(0.119999997317790985107421875, 0.14000000059604644775390625, 0.189999997615814208984375);
    bleed += ((vec3(dot(radius, radius)) + vec3(0.0199999995529651641845703125, 0.02999999932944774627685546875, 0.0500000007450580596923828125)) * vec3(0.14000000059604644775390625, 0.180000007152557373046875, 0.20000000298023223876953125));
    highp vec4 color = texture(Source, vTexCoord);
    highp vec4 _99 = color;
    highp vec3 _101 = _99.xyz + pow(bleed, pow(vec3(params.lightBrightness), vec3(-0.5)));
    color.x = _101.x;
    color.y = _101.y;
    color.z = _101.z;
    highp vec4 reflection = texture(Source, vTexCoord - reflectionDistance);
    highp vec4 _124 = color;
    highp vec3 _126 = _124.xyz + (reflection.xyz * params.reflectionBrightness);
    color.x = _126.x;
    color.y = _126.y;
    color.z = _126.z;
    color.w = 1.0;
    FragColor = color;
}

