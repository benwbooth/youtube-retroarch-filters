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

uniform highp sampler2D IQ_separate;
uniform highp sampler2D g_modulatedChromaTexture;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
uint g_samplesPerColorburstCycle;
highp float g_saturation;
highp float g_brightness;
highp float g_blackLevel;
highp float g_whiteLevel;
highp float g_temporalArtifactReduction;
uint g_inputWidth;
uint g_outputWidth;

highp float saturate(highp float a)
{
    return clamp(a, 0.0, 1.0);
}

highp vec4 BoxFilter(highp sampler2D decal, highp vec2 invTextureSize, uint filterWidth, highp vec2 texCoord, inout highp vec4 centerSample)
{
    centerSample = texture(decal, texCoord);
    highp vec4 avg = centerSample;
    uint iterEnd = (filterWidth - 1u) / 2u;
    for (uint i = 2u; i < iterEnd; i += 2u)
    {
        avg += (texture(decal, texCoord + (vec2(float(i) - 0.5, 0.0) * invTextureSize)) * 2.0);
        avg += (texture(decal, texCoord - (vec2(float(i) - 0.5, 0.0) * invTextureSize)) * 2.0);
    }
    uint remainder = (filterWidth - 1u) % 4u;
    if (remainder == 3u)
    {
        avg += (texture(decal, texCoord + (vec2(float(iterEnd) + 0.3333333432674407958984375, 0.0) * invTextureSize)) * 1.5);
        avg += (texture(decal, texCoord - (vec2(float(iterEnd) + 0.3333333432674407958984375, 0.0) * invTextureSize)) * 1.5);
    }
    else
    {
        if (remainder > 0u)
        {
            highp float scale = float(remainder == 2u);
            avg += (texture(decal, texCoord + (vec2(float(iterEnd) + 1.0, 0.0) * invTextureSize)) * scale);
            avg += (texture(decal, texCoord - (vec2(float(iterEnd) + 1.0, 0.0) * invTextureSize)) * scale);
        }
    }
    return avg / vec4(float(filterWidth));
}

void main()
{
    g_samplesPerColorburstCycle = uint(global.cb_samples);
    highp float param = global.cat_bright;
    g_saturation = global.cat_sat * saturate(param);
    g_brightness = global.cat_bright;
    g_blackLevel = global.cat_black_lvl;
    g_whiteLevel = global.cat_white_lvl;
    g_temporalArtifactReduction = global.temp_artifact_blend;
    g_inputWidth = uint(params.SourceSize.x);
    g_outputWidth = uint(params.OutputSize.x) - uint(global.sig_pad);
    highp vec2 inTexCoord = vTexCoord;
    inTexCoord.x = (((inTexCoord.x - 0.5) * float(g_outputWidth)) / float(g_inputWidth)) + 0.5;
    highp vec2 inputTexelSize = vec2(dFdx(inTexCoord).x, dFdy(inTexCoord).y);
    uint sampleXIndex = uint(floor(inTexCoord.x / inputTexelSize.x));
    highp vec2 Y = texture(IQ_separate, inTexCoord).xz;
    uint filterWidth = g_samplesPerColorburstCycle * 2u;
    highp vec2 param_1 = vec2(1.0 / float(g_inputWidth), 0.0);
    uint param_2 = 2u * g_samplesPerColorburstCycle;
    highp vec2 param_3 = inTexCoord;
    highp vec4 param_4;
    highp vec4 _280 = BoxFilter(g_modulatedChromaTexture, param_1, param_2, param_3, param_4);
    highp vec4 unused = param_4;
    highp vec4 IQ = _280;
    Y = ((Y - vec2(g_blackLevel)) / vec2(g_whiteLevel - g_blackLevel)) * g_brightness;
    IQ *= vec4(g_saturation);
    Y.x = mix(Y.x, Y.y, g_temporalArtifactReduction * 0.5);
    highp vec4 _305 = IQ;
    highp vec4 _307 = IQ;
    highp vec2 _312 = mix(_305.xy, _307.zw, vec2(g_temporalArtifactReduction * 0.5));
    IQ.x = _312.x;
    IQ.y = _312.y;
    highp float param_5 = Y.x;
    Y.x = pow(saturate(param_5), 0.909090936183929443359375);
    highp float param_6 = length(IQ.xy);
    highp float iqSat = saturate(param_6);
    highp vec4 _336 = IQ;
    highp vec2 _338 = _336.xy * (pow(iqSat, 0.909090936183929443359375) / max(9.9999997473787516355514526367188e-06, iqSat));
    IQ.x = _338.x;
    IQ.y = _338.y;
    highp vec3 yiq = vec3(Y.x, IQ.xy);
    FragColor = vec4(dot(yiq, vec3(1.0, 0.9468820095062255859375, 0.62355697154998779296875)), dot(yiq, vec3(1.0, -0.2747879922389984130859375, -0.635690987110137939453125)), dot(yiq, vec3(1.0, -1.10854494571685791015625, 1.7090046405792236328125)), 1.0);
}

