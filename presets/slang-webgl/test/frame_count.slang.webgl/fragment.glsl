#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    uint FrameCount;
};

uniform UBO global;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 current = texture(Source, vTexCoord).xyz;
    FragColor = vec4(current, 1.0) * sqrt(0.5 + (0.4000000059604644775390625 * sin((float(global.FrameCount) * 6.280000209808349609375) * 0.00999999977648258209228515625)));
}

