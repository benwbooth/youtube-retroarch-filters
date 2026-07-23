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
    float flip_image;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vec2 _43;
    if (params.flip_image != 0.0)
    {
        _43 = vec2(TexCoord.x, 1.0 - TexCoord.y);
    }
    else
    {
        _43 = TexCoord;
    }
    vTexCoord = _43;
}

