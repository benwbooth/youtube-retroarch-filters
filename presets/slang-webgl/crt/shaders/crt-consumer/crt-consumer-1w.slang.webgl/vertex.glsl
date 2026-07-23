#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OriginalHistorySize1;
    vec4 OutputSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    float u_sharp;
    float u_warp;
    float u_overscanx;
    float u_overscany;
    float u_scan;
    float u_mask;
    float u_wid;
    float u_deconv;
    float u_brightb;
    float u_vignette;
    float u_smptec;
    float slot_str;
    float u_slot;
    float res_flash;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 ogl2pos;
out vec2 invdims;
out vec2 maskpos;
out vec2 barrel;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    ogl2pos = vTexCoord * global.SourceSize.xy;
    invdims = vec2(params.u_deconv) / global.SourceSize.xy;
    maskpos = ((vTexCoord * global.OutputSize.xy) * 2.0) / vec2(params.u_wid);
    barrel = vec2(1.0 - (params.u_warp * params.u_overscanx), 1.0 - (params.u_warp * params.u_overscany));
}

