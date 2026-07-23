#version 300 es
precision highp float;
precision highp int;

const float _64[4] = float[](-2.6764705181121826171875, -0.712341248989105224609375, 0.71234118938446044921875, 2.6764705181121826171875);
const float _78[4] = float[](-0.05099999904632568359375, 0.55099999904632568359375, 0.55099999904632568359375, -0.05099999904632568359375);

struct UBO
{
    highp mat4 MVP;
    highp vec4 OriginalSize;
    highp float cb_first_start;
    highp float cb_last_start;
    highp float cb_phase_inc;
    highp float cb_samples;
    highp float horz_track_scale;
    highp float minlum;
    highp float colorpower;
    highp float composite;
    highp float sig_pad;
    highp float ghost_vis;
    highp float ghost_dist;
    highp float ghost_spread;
    highp float noise_strength;
    highp float tint;
    highp float cat_sat;
    highp float cat_bright;
    highp float cat_white_lvl;
    highp float cat_black_lvl;
    highp float temp_artifact_blend;
    highp float blurStrength;
    highp float stepSize;
    highp float persistence;
    highp float scan_intens;
    highp float diffusion;
    highp float mask_intens;
    highp float mask_depth;
    highp float cat_mask_picker;
    highp float mask_scale;
    highp float anim_noise;
    highp float div0;
    highp float div1;
    highp float div2;
    highp float div3;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp vec4 FinalViewportSize;
    highp float warpX;
    highp float warpY;
    highp float corner;
    highp float noise_seed;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
highp vec2 g_filterDir;

highp vec4 Lanczos2xDownsample(highp sampler2D decal, highp vec2 centerTexCoord, highp vec2 filterDir)
{
    ivec2 dim = ivec2(params.SourceSize.xy);
    highp vec4 v = vec4(0.0);
    for (int i = 0; i < 4; i++)
    {
        highp vec2 c = centerTexCoord + ((filterDir / vec2(dim)) * _64[i]);
        v += (texture(decal, c) * _78[i]);
    }
    return v;
}

void main()
{
    g_filterDir = vec2(0.0, 1.0);
    highp vec2 param = vTexCoord;
    highp vec2 param_1 = g_filterDir;
    FragColor = Lanczos2xDownsample(Source, param, param_1);
}

