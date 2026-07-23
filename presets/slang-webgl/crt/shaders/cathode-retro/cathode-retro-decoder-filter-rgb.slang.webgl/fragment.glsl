#version 300 es
precision highp float;
precision highp int;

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

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float g_blurStrength;
highp float g_stepSize;

void main()
{
    g_blurStrength = -global.blurStrength;
    g_stepSize = global.stepSize;
    highp vec2 inputTexelSize = vec2(dFdx(vTexCoord).x, dFdy(vTexCoord).y);
    highp float blurSide = g_blurStrength / 3.0;
    highp float blurCenter = 1.0 - (2.0 * blurSide);
    highp vec4 color = ((texture(Source, vTexCoord - (vec2(g_stepSize, 0.0) * inputTexelSize)) * blurSide) + (texture(Source, vTexCoord) * blurCenter)) + (texture(Source, vTexCoord + (vec2(g_stepSize, 0.0) * inputTexelSize)) * blurSide);
    FragColor = color;
}

