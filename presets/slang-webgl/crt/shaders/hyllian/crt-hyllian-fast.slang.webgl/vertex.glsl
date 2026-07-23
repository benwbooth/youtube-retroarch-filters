#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    float MASK_INTENSITY;
    float InputGamma;
    float OutputGamma;
    float BRIGHTBOOST;
    float SCANLINES;
    float SHARPER;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 ps;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vec2 tex_size = vec2(global.SourceSize.x, global.SourceSize.y);
    ps = vec2(1.0) / tex_size;
    vTexCoord = TexCoord + (ps * vec2(-0.499989986419677734375, 0.0));
}

