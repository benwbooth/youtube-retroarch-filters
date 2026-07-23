#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 FinalViewportSize;
    highp vec4 OutputSize;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    highp float WP;
    highp float strength;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 color = texture(Source, vTexCoord).xyz;
    color *= vec3(params.strength);
    color = vec3(color.x + params.WP, color.y, color.z - params.WP);
    FragColor = vec4(color, 1.0);
}

