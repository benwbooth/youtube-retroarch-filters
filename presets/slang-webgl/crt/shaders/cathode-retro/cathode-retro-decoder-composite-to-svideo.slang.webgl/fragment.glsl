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
uint g_samplesPerColorburstCycle;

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
    highp vec2 inputTexDim = params.OriginalSize.xy;
    highp vec2 param = vec2(1.0) / inputTexDim;
    uint param_1 = g_samplesPerColorburstCycle;
    highp vec2 param_2 = vTexCoord;
    highp vec4 param_3;
    highp vec4 _196 = BoxFilter(Source, param, param_1, param_2, param_3);
    highp vec4 centerSample = param_3;
    highp vec2 luma = _196.xy;
    FragColor = vec4(luma, centerSample.xy - luma).xzyw;
}

