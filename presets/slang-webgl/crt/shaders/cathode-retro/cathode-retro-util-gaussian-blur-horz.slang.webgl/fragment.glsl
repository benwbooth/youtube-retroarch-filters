#version 300 es
precision highp float;
precision highp int;

const float _62[7] = float[](-5.308887004852294921875, -3.37461185455322265625, -1.44531095027923583984375, 0.0, 1.44531095027923583984375, 3.37461185455322265625, 5.308887004852294921875);
const float _82[7] = float[](0.035864882171154022216796875, 0.12787799537181854248046875, 0.2589758336544036865234375, 0.1545625627040863037109375, 0.2589758336544036865234375, 0.12787799537181854248046875, 0.035864882171154022216796875);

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

uniform highp sampler2D g_sourceTex;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
highp vec2 g_blurDir;

highp vec4 Blur(highp vec2 centerTexCoord, highp vec2 blurDirection)
{
    ivec2 dim = ivec2(params.SourceSize.xy);
    highp vec4 v = vec4(0.0);
    for (int i = 0; i < 7; i++)
    {
        highp vec2 c = centerTexCoord + ((blurDirection / vec2(dim)) * _62[i]);
        v += (texture(g_sourceTex, c) * _82[i]);
    }
    return v;
}

void main()
{
    g_blurDir = vec2(1.0, 0.0);
    highp vec2 param = vTexCoord;
    highp vec2 param_1 = g_blurDir;
    FragColor = Blur(param, param_1);
}

