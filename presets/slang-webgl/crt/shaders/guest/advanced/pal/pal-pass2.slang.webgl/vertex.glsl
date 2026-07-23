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
    float BRIGHTNESS;
    float SATURATION;
    float ARTIFACTING;
    float FRINGING;
    float RFNOISE;
    float RFNOISE1;
    float RFNOISE2;
    float PHMOD;
    float DLINE;
    float GCORR;
    float PAL_FILT;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
mat3 mmat;

void main()
{
    mmat = mat3(vec3(params.BRIGHTNESS, params.FRINGING, params.FRINGING), vec3(params.ARTIFACTING, 2.0 * params.SATURATION, 0.0), vec3(params.ARTIFACTING, 0.0, 2.0 * params.SATURATION));
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.000010013580322265625;
}

