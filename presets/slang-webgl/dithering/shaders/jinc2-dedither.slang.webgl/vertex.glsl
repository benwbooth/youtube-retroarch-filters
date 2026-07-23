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
    float JINC_SHARP;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float JINC2_AR_STRENGTH;
out float wa;
out float wb;
out vec2 pc;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * vec2(1.00010001659393310546875);
    float JINC2_WINDOW_SINC;
    float JINC2_SINC;
    if (int(floor(params.JINC_SHARP + 0.5)) == 1)
    {
        JINC2_WINDOW_SINC = 0.4050000011920928955078125;
        JINC2_SINC = 0.790000021457672119140625;
    }
    if (int(floor(params.JINC_SHARP + 0.5)) == 2)
    {
        JINC2_WINDOW_SINC = 0.3770000040531158447265625;
        JINC2_SINC = 0.819999992847442626953125;
    }
    if (int(floor(params.JINC_SHARP + 0.5)) == 3)
    {
        JINC2_WINDOW_SINC = 0.328999996185302734375;
        JINC2_SINC = 0.87000000476837158203125;
    }
    JINC2_AR_STRENGTH = 0.800000011920928955078125;
    wa = JINC2_WINDOW_SINC * 3.1415927410125732421875;
    wb = JINC2_SINC * 3.1415927410125732421875;
    pc = vTexCoord * params.SourceSize.xy;
}

