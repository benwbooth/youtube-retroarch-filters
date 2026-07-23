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
    float BLURSCALEX;
    float LOWLUMSCAN;
    float HILUMSCAN;
    float BRIGHTBOOST;
    float MASK_DARK;
    float MASK_FADE;
    float CURVE;
    float CORNER;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float maskFade;
out vec2 invDims;
out float cornerConst;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    maskFade = 0.33329999446868896484375 * params.MASK_FADE;
    invDims = vec2(1.0) / params.SourceSize.xy;
    cornerConst = params.CORNER * 9.9999997473787516355514526367188e-05;
}

