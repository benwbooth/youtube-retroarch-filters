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
    float warpx;
    float warpy;
    float a_vignette;
    float a_vigstr;
    float a_col_temp;
    float a_sat;
    float a_boostd;
    float a_boostb;
    float a_interlace;
    float scanl;
    float scanh;
    float a_MASK;
    float a_MSIZE;
    float a_MTYPE;
    float a_corner;
    float bsmooth;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 ps;
out float maskpos;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
    ps = vec2(1.0) / params.SourceSize.xy;
    maskpos = (((vTexCoord.x * params.OutputSize.x) / params.a_MSIZE) * (params.SourceSize.xy / params.OriginalSize.xy).x) * 3.1415920257568359375;
}

