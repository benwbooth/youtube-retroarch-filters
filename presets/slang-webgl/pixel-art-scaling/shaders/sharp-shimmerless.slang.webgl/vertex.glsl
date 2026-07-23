#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
    uint FrameCount;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 pixel;
layout(location = 1) in vec2 TexCoord;
out vec2 scale;
out vec2 invscale;

void main()
{
    gl_Position = global.MVP * Position;
    pixel = ((TexCoord * params.OutputSize.xy) * params.SourceSize.xy) * params.OriginalSize.zw;
    scale = params.OutputSize.xy * params.SourceSize.zw;
    invscale = vec2(1.0) / scale;
}

