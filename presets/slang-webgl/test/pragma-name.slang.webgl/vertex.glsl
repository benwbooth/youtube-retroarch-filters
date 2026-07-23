#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 SourceSize;
    vec4 MainPassFeedbackSize;
};

uniform UBO global;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

