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

void main()
{
    highp vec4 color = texture(Source, vTexCoord);
    highp vec3 arrayX[4];
    arrayX[0] = vec3(1.0, 0.20000000298023223876953125, 0.20000000298023223876953125);
    arrayX[1] = vec3(0.20000000298023223876953125, 1.0, 0.20000000298023223876953125);
    arrayX[2] = vec3(0.20000000298023223876953125, 0.20000000298023223876953125, 1.0);
    arrayX[3] = vec3(0.4000000059604644775390625);
    highp vec3 arrayY[4];
    arrayY[0] = vec3(1.0);
    arrayY[1] = vec3(1.0);
    arrayY[2] = vec3(1.0);
    arrayY[3] = vec3(0.800000011920928955078125);
    highp vec4 _51 = color;
    highp vec3 _59 = pow(_51.xyz * vec3(0.800000011920928955078125), vec3(1.7999999523162841796875)) + vec3(0.1599999964237213134765625);
    color.x = _59.x;
    color.y = _59.y;
    color.z = _59.z;
    highp vec4 _87 = color;
    highp vec3 _89 = _87.xyz * arrayX[int(mod((vTexCoord.x * global.SourceSize.x) * 4.0, 4.0))];
    color.x = _89.x;
    color.y = _89.y;
    color.z = _89.z;
    highp vec4 _106 = color;
    highp vec3 _108 = _106.xyz * arrayY[int(mod((vTexCoord.y * global.SourceSize.y) * 4.0, 4.0))];
    color.x = _108.x;
    color.y = _108.y;
    color.z = _108.z;
    color.w = 0.5;
    FragColor = color;
}

