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
    float EQ_THRESH2;
    float DIFF_THRESH2;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 t1;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    vec2 ps = params.SourceSize.zw;
    float dx = ps.x;
    float dy = ps.y;
    t1 = vTexCoord.xyyy + vec4(0.0, -dy, 0.0, dy);
}

