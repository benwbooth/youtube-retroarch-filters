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
out vec2 tex_uv;
layout(location = 1) in vec2 TexCoord;
out vec2 blur_dxdy;

void main()
{
    gl_Position = global.MVP * Position;
    tex_uv = TexCoord;
    vec2 dxdy_scale = params.SourceSize.xy / params.OutputSize.xy;
    vec2 dxdy = dxdy_scale / params.SourceSize.xy;
    blur_dxdy = vec2(0.0, dxdy.y);
}

