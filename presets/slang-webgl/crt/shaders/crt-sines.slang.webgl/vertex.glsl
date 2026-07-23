#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    float beam_max;
    float beam_min;
    float scan_max;
    float scan_min;
    float CURVATURE_X;
    float CURVATURE_Y;
    float CURVATURE_SCALE;
    float u_vignette;
    float MSK_BRI;
    float mask_type;
    float boost_bright;
    float boost_dark;
    float glow_str;
    float color_sat;
    float deconv;
    float glass_refl;
    float MSK_WIDTH;
    float MSK_HEIGHT;
    float MSK_STAG;
    float glass_refl_pos;
    float profiler;
    float crt_colors;
    float filt;
    float corner_cut;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 invDims;
out vec2 maskpos;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
    invDims = vec2(1.0) / global.SourceSize.xy;
    maskpos = (vTexCoord * global.OutputSize.xy) / vec2(params.MSK_WIDTH, params.MSK_HEIGHT);
}

