#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OutputSize;
};

uniform Push param;

layout(location = 0) in vec4 Position;
out vec2 tx_coord;
layout(location = 1) in vec2 TexCoord;
out vec2 px_per_tx;

void main()
{
    gl_Position = global.MVP * Position;
    tx_coord = (TexCoord * param.SourceSize.xy) - vec2(0.5);
    px_per_tx = param.OutputSize.xy * param.SourceSize.zw;
}

