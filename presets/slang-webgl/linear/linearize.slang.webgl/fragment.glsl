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

highp vec3 gamma(highp vec3 v)
{
    return v * v;
}

void main()
{
    highp vec3 param = texture(Source, vTexCoord).xyz;
    FragColor = vec4(gamma(param), 1.0);
}

