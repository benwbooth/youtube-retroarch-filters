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
highp float g_ghostVisibility;
highp float g_ghostDistance;
highp float g_ghostSpreadScale;
highp float g_noiseStrength;
uint g_noiseSeed;
uint g_signalTextureWidth;
uint g_scanlineCount;
uint g_samplesPerColorburstCycle;

highp float Noise2D(highp vec2 coord, highp float iseed)
{
    highp float fseed = fract(iseed / 10000.0);
    highp float angle = fract(distance(coord, (vec2(fseed + 0.300000011920928955078125, 0.100000001490116119384765625) + vec2(1.0)) * 1000.0));
    return fract(tan(angle) * distance(coord, (vec2(fseed + 0.100000001490116119384765625, fseed + 0.20000000298023223876953125) - vec2(2.0)) * 1000.0));
}

void main()
{
    g_ghostVisibility = global.ghost_vis;
    g_ghostDistance = global.ghost_dist;
    g_ghostSpreadScale = global.ghost_spread;
    g_noiseStrength = global.noise_strength;
    g_noiseSeed = uint(params.noise_seed * float(params.FrameCount));
    g_signalTextureWidth = uint(params.SourceSize.x);
    uint _71;
    if (params.OriginalSize.y < 400.0)
    {
        _71 = uint(params.OriginalSize.y);
    }
    else
    {
        _71 = uint(params.OriginalSize.y * 0.5);
    }
    g_scanlineCount = _71;
    g_samplesPerColorburstCycle = uint(global.cb_samples);
    highp vec4 signal = texture(Source, vTexCoord);
    if (g_ghostVisibility != 0.0)
    {
        highp vec2 ghostCenterCoord = vTexCoord + (vec2(g_ghostDistance * float(g_samplesPerColorburstCycle), 0.0) / vec2(float(g_signalTextureWidth), float(g_scanlineCount)));
        highp vec2 ghostSampleSpread = vec2(g_ghostSpreadScale * float(g_samplesPerColorburstCycle), 0.0) / vec2(float(g_signalTextureWidth), float(g_scanlineCount));
        highp vec4 ghost = texture(Source, ghostCenterCoord - (ghostSampleSpread * 1.17428529262542724609375)) * 0.04368938505649566650390625;
        ghost += (texture(Source, ghostCenterCoord - (ghostSampleSpread * 1.3392436504364013671875)) * 0.3230306208133697509765625);
        ghost += (texture(Source, ghostCenterCoord) * 0.2665599882602691650390625);
        ghost += (texture(Source, ghostCenterCoord + (ghostSampleSpread * 1.3392436504364013671875)) * 0.3230306208133697509765625);
        ghost += (texture(Source, ghostCenterCoord + (ghostSampleSpread * 1.17428529262542724609375)) * 0.04368938505649566650390625);
        signal += (ghost * g_ghostVisibility);
    }
    highp vec2 pixelIndex = vTexCoord * vec2(float(g_signalTextureWidth) / ((float(g_samplesPerColorburstCycle) * 2.0) / 3.0), float(g_scanlineCount));
    highp float xFrac = fract(pixelIndex.x);
    pixelIndex = floor(pixelIndex);
    highp vec2 param = pixelIndex;
    highp float param_1 = float(g_noiseSeed);
    highp float noiseL = Noise2D(param, param_1);
    highp vec2 param_2 = pixelIndex + vec2(1.0, 0.0);
    highp float param_3 = float(g_noiseSeed);
    highp float noiseR = Noise2D(param_2, param_3);
    highp float _noise = (mix(noiseL, noiseR, xFrac) * 2.0) - 1.0;
    FragColor = (signal + vec4(_noise * g_noiseStrength)) / vec4(1.0 + g_ghostVisibility);
}

