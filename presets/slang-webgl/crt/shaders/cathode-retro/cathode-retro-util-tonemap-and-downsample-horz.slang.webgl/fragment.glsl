#version 300 es
precision highp float;
precision highp int;

const float _90[4] = float[](-2.6764705181121826171875, -0.712341248989105224609375, 0.71234118938446044921875, 2.6764705181121826171875);
const float _103[4] = float[](-0.05099999904632568359375, 0.55099999904632568359375, 0.55099999904632568359375, -0.05099999904632568359375);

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
highp vec2 g_downsampleDir;
highp float g_minLuminosity;
highp float g_colorPower;

highp vec4 Lanczos2xDownsample(highp sampler2D decal, highp vec2 centerTexCoord, highp vec2 filterDir)
{
    ivec2 dim = ivec2(params.SourceSize.xy);
    highp vec4 v = vec4(0.0);
    for (int i = 0; i < 4; i++)
    {
        highp vec2 c = centerTexCoord + ((filterDir / vec2(dim)) * _90[i]);
        v += (texture(decal, c) * _103[i]);
    }
    return v;
}

highp float saturate(highp float a)
{
    return clamp(a, 0.0, 1.0);
}

void main()
{
    g_downsampleDir = vec2(1.0, 0.0);
    g_minLuminosity = 1.0 - global.minlum;
    g_colorPower = 2.0 - global.colorpower;
    highp vec2 param = vTexCoord;
    highp vec2 param_1 = g_downsampleDir;
    highp vec4 samp = Lanczos2xDownsample(Source, param, param_1);
    highp float inLuma = dot(samp.xyz, vec3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
    highp float outLuma = (inLuma - g_minLuminosity) / (1.0 - g_minLuminosity);
    highp float param_2 = outLuma;
    outLuma = pow(saturate(param_2), g_colorPower);
    highp vec4 _150 = samp;
    highp vec3 _152 = _150.xyz * (outLuma / inLuma);
    samp.x = _152.x;
    samp.y = _152.y;
    samp.z = _152.z;
    FragColor = samp;
}

