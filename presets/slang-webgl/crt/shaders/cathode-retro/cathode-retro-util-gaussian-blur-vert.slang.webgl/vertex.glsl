#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OriginalSize;
    float cb_first_start;
    float cb_last_start;
    float cb_phase_inc;
    float cb_samples;
    float horz_track_scale;
    float minlum;
    float colorpower;
    float composite;
    float sig_pad;
    float ghost_vis;
    float ghost_dist;
    float ghost_spread;
    float noise_strength;
    float tint;
    float cat_sat;
    float cat_bright;
    float cat_white_lvl;
    float cat_black_lvl;
    float temp_artifact_blend;
    float blurStrength;
    float stepSize;
    float persistence;
    float scan_intens;
    float diffusion;
    float mask_intens;
    float mask_depth;
    float cat_mask_picker;
    float mask_scale;
    float anim_noise;
    float div0;
    float div1;
    float div2;
    float div3;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    vec4 FinalViewportSize;
    float warpX;
    float warpY;
    float corner;
    float noise_seed;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = vec2(TexCoord.x, TexCoord.y) * 1.00010001659393310546875;
}

