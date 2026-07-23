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
out vec2 dot_size;
out vec2 one_texel;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    vec2 scaled_video_out = params.SourceSize.xy * vec2(floor(params.OutputSize.y * params.SourceSize.w));
    dot_size = params.SourceSize.zw;
    one_texel = vec2(1.0) / (params.SourceSize.xy * floor(params.OutputSize.y * params.SourceSize.w));
}

