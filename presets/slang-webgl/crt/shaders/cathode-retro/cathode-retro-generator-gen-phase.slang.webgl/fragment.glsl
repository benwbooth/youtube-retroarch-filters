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

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float g_initialFrameStartPhase;
highp float g_prevFrameStartPhase;
highp float g_phaseIncrementPerScanline;
uint g_samplesPerColorburstCycle;
highp float g_instabilityScale;
uint g_noiseSeed;
uint g_signalTextureWidth;
uint g_scanlineCount;

highp float Noise2D(highp vec2 coord, highp float iseed)
{
    highp float fseed = fract(iseed / 10000.0);
    highp float angle = fract(distance(coord, (vec2(fseed + 0.300000011920928955078125, 0.100000001490116119384765625) + vec2(1.0)) * 1000.0));
    return fract(tan(angle) * distance(coord, (vec2(fseed + 0.100000001490116119384765625, fseed + 0.20000000298023223876953125) - vec2(2.0)) * 1000.0));
}

highp float Noise1D(highp float coord, highp float iseed)
{
    highp vec2 param = vec2(coord, 0.0);
    highp float param_1 = iseed;
    return Noise2D(param, param_1);
}

highp float CalculateTrackingInstabilityOffset(uint scanlineIndex, uint noiseSeed, highp float scale, uint signalTextureWidth)
{
    highp float param = float(scanlineIndex);
    highp float param_1 = float(noiseSeed);
    return ((Noise1D(param, param_1) - 0.5) * scale) / float(signalTextureWidth);
}

void main()
{
    g_initialFrameStartPhase = global.cb_first_start;
    g_prevFrameStartPhase = global.cb_last_start;
    g_phaseIncrementPerScanline = global.cb_phase_inc;
    g_samplesPerColorburstCycle = uint(global.cb_samples);
    g_instabilityScale = global.horz_track_scale;
    g_noiseSeed = uint(mod(float(params.FrameCount), 13637.0));
    g_signalTextureWidth = uint(params.OriginalSize.x);
    uint _84;
    if (params.OriginalSize.y < 400.0)
    {
        _84 = uint(params.OriginalSize.y);
    }
    else
    {
        _84 = uint(params.OriginalSize.y * 0.5);
    }
    g_scanlineCount = _84;
    uint scanlineIndex = uint(round((vTexCoord.y * float(g_scanlineCount)) - 0.5));
    highp vec2 phases = vec2(g_initialFrameStartPhase, g_prevFrameStartPhase) + vec2(g_phaseIncrementPerScanline * float(scanlineIndex));
    phases += vec2(0.5 / float(g_samplesPerColorburstCycle));
    uint param = scanlineIndex;
    uint param_1 = g_noiseSeed;
    highp float param_2 = g_instabilityScale;
    uint param_3 = g_signalTextureWidth;
    highp float instability = CalculateTrackingInstabilityOffset(param, param_1, param_2, param_3);
    phases += vec2((instability * float(g_signalTextureWidth)) / float(g_samplesPerColorburstCycle));
    FragColor = vec4(fract(phases), 0.0, 0.0);
}

