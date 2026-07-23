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
    float response_time;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float cell_height;
out float texel_height;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    cell_height = params.SourceSize.w;
    texel_height = 1.0 / (params.SourceSize.y * floor(params.OutputSize.y * params.SourceSize.w));
}

