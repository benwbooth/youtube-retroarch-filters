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
    float blur_x;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
vec2 blur;

void main()
{
    blur = vec2(params.blur_x, 0.0) * params.OutputSize.zw;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

