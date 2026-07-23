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
    arrayY[3] = vec3(0.89999997615814208984375);
    highp vec4 _51 = color;
    highp vec3 _55 = pow(_51.xyz, vec3(1.60000002384185791015625));
    color.x = _55.x;
    color.y = _55.y;
    color.z = _55.z;
    highp vec4 _83 = color;
    highp vec3 _85 = _83.xyz * arrayX[int(mod((vTexCoord.x * global.SourceSize.x) * 4.0, 4.0))];
    color.x = _85.x;
    color.y = _85.y;
    color.z = _85.z;
    highp vec4 _102 = color;
    highp vec3 _104 = _102.xyz * arrayY[int(mod((vTexCoord.y * global.SourceSize.y) * 4.0, 4.0))];
    color.x = _104.x;
    color.y = _104.y;
    color.z = _104.z;
    color.w = 0.800000011920928955078125;
    FragColor = color;
}

