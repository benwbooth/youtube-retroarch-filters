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

uniform highp sampler2D g_sourceTexture;
uniform highp sampler2D g_scanlinePhases;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
uint g_outputTexelsPerColorburstCycle;
uint g_inputWidth;
uint g_outputWidth;
uint g_scanlineCount;
highp float g_compositeBlend;
highp float g_instabilityScale;
uint g_noiseSeed;
uint g_sidePaddingTexelCount;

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

highp float saturate(highp float a)
{
    return clamp(a, 0.0, 1.0);
}

void sincos(highp vec2 angle, out highp vec2 s, out highp vec2 c)
{
    s = sin(angle);
    c = cos(angle);
}

void main()
{
    g_outputTexelsPerColorburstCycle = uint(global.cb_samples);
    g_inputWidth = uint(params.OriginalSize.x);
    g_outputWidth = uint(params.OutputSize.x);
    uint _74;
    if (params.OriginalSize.y < 400.0)
    {
        _74 = uint(params.OriginalSize.y);
    }
    else
    {
        _74 = uint(params.OriginalSize.y * 0.5);
    }
    g_scanlineCount = _74;
    g_compositeBlend = global.composite;
    g_instabilityScale = global.horz_track_scale;
    g_noiseSeed = uint(mod(float(params.FrameCount), 13637.0));
    g_sidePaddingTexelCount = uint(global.sig_pad);
    uvec2 signalTexelIndex = uvec2(floor(vTexCoord * vec2(float(g_outputWidth), float(g_scanlineCount))));
    highp vec2 texCoord = ((vec2(signalTexelIndex) * vec2(float(g_inputWidth) / float(g_outputWidth), 1.0)) + vec2(0.25, 0.5)) / vec2(float(g_inputWidth), float(g_scanlineCount));
    uint effectiveOutputWidth = g_outputWidth - g_sidePaddingTexelCount;
    texCoord.x = (((texCoord.x - 0.5) * float(g_outputWidth)) / float(effectiveOutputWidth)) + 0.5;
    uint param = signalTexelIndex.y;
    uint param_1 = g_noiseSeed;
    highp float param_2 = g_instabilityScale;
    uint param_3 = g_outputWidth;
    highp float instability = CalculateTrackingInstabilityOffset(param, param_1, param_2, param_3);
    texCoord.x += instability;
    highp vec3 rgb = texture(g_sourceTexture, texCoord).xyz;
    highp vec3 yiq;
    yiq.x = dot(rgb, vec3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
    yiq.y = dot(rgb, vec3(0.59899997711181640625, -0.27730000019073486328125, -0.3217000067234039306640625));
    yiq.z = dot(rgb, vec3(0.212999999523162841796875, -0.5250999927520751953125, 0.312099993228912353515625));
    highp float param_4 = yiq.x;
    yiq.x = pow(saturate(param_4), 1.10000002384185791015625);
    highp float param_5 = length(yiq.yz);
    highp float iqSat = saturate(param_5);
    highp vec3 _295 = yiq;
    highp vec2 _297 = _295.yz * (pow(iqSat, 1.10000002384185791015625) / max(9.9999997473787516355514526367188e-06, iqSat));
    yiq.y = _297.x;
    yiq.z = _297.y;
    highp float Y = yiq.x;
    highp float I = yiq.y;
    highp float Q = yiq.z;
    highp vec2 scanlinePhase = texture(g_scanlinePhases, vec2(0.0, float(signalTexelIndex.y) + 0.5) / vec2(float(g_scanlineCount))).xy;
    highp vec2 phase = scanlinePhase + vec2(float(signalTexelIndex.x) / float(g_outputTexelsPerColorburstCycle));
    highp vec2 param_6 = phase * 6.283185482025146484375;
    highp vec2 param_7;
    highp vec2 param_8;
    sincos(param_6, param_7, param_8);
    highp vec2 s = param_7;
    highp vec2 c = param_8;
    highp vec2 luma = vec2(Y);
    highp vec2 chroma = (s * I) - (c * Q);
    if (g_compositeBlend > 0.5)
    {
        FragColor = (luma + chroma).xyxy;
    }
    else
    {
        FragColor = vec4(luma, chroma).xzyw;
    }
}

