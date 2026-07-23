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
    float SPOT_WIDTH;
    float SPOT_HEIGHT;
    float COLOR_BOOST;
    float InputGamma;
    float OutputGamma;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 onex;
out vec2 oney;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    onex = vec2(params.SourceSize.z, 0.0);
    oney = vec2(0.0, params.SourceSize.w);
}

