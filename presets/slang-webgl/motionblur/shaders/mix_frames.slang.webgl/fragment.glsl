#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

uniform highp sampler2D Source;
uniform highp sampler2D OriginalHistory1;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 colour = texture(Source, vTexCoord).xyz;
    highp vec3 colourPrev = texture(OriginalHistory1, vTexCoord).xyz;
    colour = mix(colour, colourPrev, vec3(0.5));
    FragColor = vec4(colour, 1.0);
}

