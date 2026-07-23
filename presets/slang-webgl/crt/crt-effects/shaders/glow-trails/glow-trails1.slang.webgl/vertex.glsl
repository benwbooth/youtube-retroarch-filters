#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    float trail_bright;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
mat3 yiq_mat;

void main()
{
    yiq_mat = mat3(vec3(0.29890000820159912109375, 0.595899999141693115234375, 0.21150000393390655517578125), vec3(0.58700001239776611328125, -0.2743999958038330078125, -0.52289998531341552734375), vec3(0.114000000059604644775390625, -0.3215999901294708251953125, 0.311399996280670166015625));
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

