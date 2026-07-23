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
    float comb_str;
    float gamma_corr;
    float scan_toggle;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 texcoord;
layout(location = 1) in vec2 TexCoord;
out vec2 texsize;
out float width;
flat out int curfield;
flat out int scanlines;
out float interlaced;
float comb_strength;
float gamma_correction;

void main()
{
    comb_strength = params.comb_str;
    gamma_correction = params.gamma_corr;
    gl_Position = global.MVP * Position;
    texcoord = TexCoord;
    texsize = params.SourceSize.xy;
    width = params.SourceSize.x;
    curfield = int(mod(float(params.FrameCount), 2.0));
    scanlines = int(params.scan_toggle);
    interlaced = float(params.OriginalSize.y > 400.0);
}

