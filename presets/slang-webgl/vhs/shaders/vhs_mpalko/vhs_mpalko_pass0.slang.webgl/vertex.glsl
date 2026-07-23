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
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
mat3 rgb2yiq;
mat3 yiq2rgb;

void main()
{
    rgb2yiq = mat3(vec3(0.2989999949932098388671875, 0.596000015735626220703125, 0.2109999954700469970703125), vec3(0.58700001239776611328125, -0.273999989032745361328125, -0.5230000019073486328125), vec3(0.114000000059604644775390625, -0.3219999969005584716796875, 0.3120000064373016357421875));
    yiq2rgb = mat3(vec3(1.0), vec3(0.95599997043609619140625, -0.272000014781951904296875, -1.10599994659423828125), vec3(0.620999991893768310546875, -0.647000014781951904296875, 1.70299994945526123046875));
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

