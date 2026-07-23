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
    float TILE_FORMAT;
    float TILE_DEPTH;
    float TILE_SIZE;
    float COLOR_BOOST;
    float OVERSCAN;
    float InputGamma;
    float OutputGamma;
};

uniform Push param;

layout(location = 0) in vec4 Position;
layout(location = 1) in vec2 TexCoord;
out vec2 vTexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vec2 box_scale = floor(param.OutputSize.xy / param.SourceSize.xy) + vec2(param.OVERSCAN);
    box_scale = vec2(min(box_scale.x, box_scale.y));
    vec2 scale = (param.OutputSize.xy / param.SourceSize.xy) / box_scale;
    vec2 middle = vec2(0.5);
    vec2 diff = (TexCoord * 1.00010001659393310546875) - middle;
    vTexCoord = middle + (diff * scale);
}

