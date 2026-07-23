#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
    uint FrameCount;
    float PAL_FILT;
    float pal_scale;
    float pal_ring;
    float pal_res;
    float GCORR;
    float RFNOISE;
    float RFNOISE1;
    float RFNOISE2;
    float CHROMAF;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
float RFNOISE;

void main()
{
    RFNOISE = (params.RFNOISE * params.RFNOISE) + 9.9999997473787516355514526367188e-06;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord + vec2(0.125 * params.OriginalSize.z, 0.0);
}

