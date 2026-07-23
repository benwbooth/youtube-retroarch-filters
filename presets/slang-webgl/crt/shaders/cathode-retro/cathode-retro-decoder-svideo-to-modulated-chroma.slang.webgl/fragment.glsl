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

uniform highp sampler2D g_scanlinePhases;
uniform highp sampler2D IQ_separate;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
uint g_samplesPerColorburstCycle;
highp float g_tint;
uint g_inputWidth;

void sincos(highp vec2 angle, out highp vec2 s, out highp vec2 c)
{
    s = sin(angle);
    c = cos(angle);
}

void main()
{
    g_samplesPerColorburstCycle = uint(global.cb_samples);
    g_tint = global.tint;
    g_inputWidth = uint(params.SourceSize.x);
    uint sampleXIndex = uint(floor(vTexCoord.x * float(g_inputWidth)));
    highp vec2 relativePhase = texture(g_scanlinePhases, vTexCoord.yy).xy + vec2(g_tint);
    highp vec4 chroma = texture(IQ_separate, vTexCoord).yyww;
    highp vec2 param = (vec2(float(sampleXIndex) / float(g_samplesPerColorburstCycle)) + relativePhase) * 6.283185482025146484375;
    highp vec2 param_1;
    highp vec2 param_2;
    sincos(param, param_1, param_2);
    highp vec2 s = param_1;
    highp vec2 c = param_2;
    FragColor = chroma * vec4(s, -c).xzyw;
}

