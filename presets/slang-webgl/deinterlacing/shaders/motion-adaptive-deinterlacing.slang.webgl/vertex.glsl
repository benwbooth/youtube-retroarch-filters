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
    float scale;
    float mThresh;
    float debug;
    float modePicker;
    float bff;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float is_interlaced;
float motionThreshold;

void main()
{
    motionThreshold = params.mThresh;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
    is_interlaced = float(params.OriginalSize.y > (400.0 * params.scale));
}

