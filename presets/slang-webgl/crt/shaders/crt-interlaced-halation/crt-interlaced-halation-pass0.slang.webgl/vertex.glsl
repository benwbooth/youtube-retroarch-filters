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
out vec4 t1;
out vec4 t2;
out vec4 t3;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    float dy = params.SourceSize.w;
    t1 = vTexCoord.xyyy + vec4(0.0, (-4.0) * dy, (-3.0) * dy, (-2.0) * dy);
    t2 = vTexCoord.xyyy + vec4(0.0, -dy, 0.0, dy);
    t3 = vTexCoord.xyyy + vec4(0.0, 2.0 * dy, 3.0 * dy, 4.0 * dy);
}

