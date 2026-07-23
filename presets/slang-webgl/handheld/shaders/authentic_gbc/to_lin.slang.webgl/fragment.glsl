#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

void main()
{
    FragColor = vec4(pow(texture(Source, vTexCoord).xyz, vec3(2.2000000476837158203125)), 1.0);
}

