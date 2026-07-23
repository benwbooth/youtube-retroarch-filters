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
    highp mat3 color_correction = mat3(vec3(13.0, 2.0, 1.0), vec3(0.0, 3.0, 1.0), vec3(3.0, 2.0, 11.0));
    highp mat3 scale = mat3(vec3(0.0625, 0.0, 0.0), vec3(0.0, 0.25, 0.0), vec3(0.0, 0.0, 0.0625));
    color_correction = color_correction * scale;
    highp vec4 _45 = color;
    highp vec3 _47 = _45.xyz * color_correction;
    color.x = _47.x;
    color.y = _47.y;
    color.z = _47.z;
    FragColor = color;
}

