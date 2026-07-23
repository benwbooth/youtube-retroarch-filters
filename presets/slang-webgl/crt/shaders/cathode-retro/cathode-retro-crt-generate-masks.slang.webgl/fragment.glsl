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

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
highp vec2 g_texSize;

highp float saturate(highp float a)
{
    return clamp(a, 0.0, 1.0);
}

highp vec4 aperture(highp vec2 inTexCoord)
{
    uint texelIndex = uint((inTexCoord.x * g_texSize.x) - 0.5);
    highp float x = float(texelIndex) / g_texSize.x;
    x = fract(x * 2.0) * 3.0;
    highp vec3 color = vec3(1.0, 0.0, 0.0);
    if (x >= 2.0)
    {
        color = vec3(0.0, 0.0, 1.0);
    }
    else
    {
        if (x >= 1.0)
        {
            color = vec3(0.0, 1.0, 0.0);
        }
    }
    x = fract(x);
    x /= 3.0;
    highp float border = 0.083333335816860198974609375;
    highp float smoothing = border / 3.0;
    border -= smoothing;
    x = abs(x - 0.16666667163372039794921875);
    x -= (0.16666667163372039794921875 - (smoothing + border));
    x /= smoothing;
    x = max(0.0, x);
    highp float delta = 1.0 / (g_texSize.x * smoothing);
    highp float param = 1.0 - smoothstep(1.0 - (delta * 0.5), 1.0 + (delta * 0.5), x);
    highp float mul = saturate(param);
    color *= mul;
    return vec4(color, 1.0);
}

highp vec4 slotmask(highp vec2 inTexCoord)
{
    uvec2 texelIndex = uvec2((inTexCoord * g_texSize) - vec2(0.5));
    highp vec2 t = (vec2(texelIndex) / vec2(g_texSize.x)) * vec2(1.0, 2.0);
    if (t.x > 0.5)
    {
        t.y = fract(t.y + 0.5);
        t.x = (t.x * 2.0) - 1.0;
    }
    else
    {
        t.x *= 2.0;
    }
    t.x *= 3.0;
    highp vec3 color = vec3(1.0, 0.0, 0.0);
    if (t.x >= 2.0)
    {
        color = vec3(0.0, 0.0, 1.0);
    }
    else
    {
        if (t.x >= 1.0)
        {
            color = vec3(0.0, 1.0, 0.0);
        }
    }
    t.x = fract(t.x);
    t.x /= 3.0;
    highp vec2 border = vec2(0.083333335816860198974609375, 0.16666667163372039794921875);
    highp float rounding = border.x / 3.0;
    border -= vec2(rounding);
    t -= vec2(0.16666667163372039794921875, 0.5);
    t = abs(t);
    t -= (vec2(0.16666667163372039794921875, 0.5) - (vec2(rounding) + border));
    t /= vec2(rounding);
    t = max(vec2(0.0), t);
    highp float _distance = length(t);
    highp float delta = 1.0 / (g_texSize.x * rounding);
    highp float param = 1.0 - smoothstep(1.0 - (delta * 0.5), 1.0 + (delta * 0.5), _distance);
    highp float mul = saturate(param);
    color *= mul;
    return vec4(color, 1.0);
}

highp vec4 shadowmask(highp vec2 inTexCoord)
{
    highp vec2 hexGridF = inTexCoord * vec2(6.0);
    bool isOddBlock = fract(hexGridF.y * 0.5) >= 0.5;
    if (isOddBlock)
    {
        hexGridF.x += 0.5;
    }
    ivec2 hexID = ivec2(floor(hexGridF));
    highp vec2 cellCoord = fract(hexGridF);
    if (cellCoord.y < (((-0.57735025882720947265625) * cellCoord.x) + 0.288675129413604736328125))
    {
        hexID.y--;
        hexGridF.x += (isOddBlock ? (-0.5) : 0.5);
        hexID.x -= int(isOddBlock);
    }
    else
    {
        if (cellCoord.y < ((0.57735025882720947265625 * cellCoord.x) - 0.288675129413604736328125))
        {
            hexID.y--;
            hexGridF.x += (isOddBlock ? (-0.5) : 0.5);
            hexID.x += int(!isOddBlock);
        }
    }
    if (fract(float(hexID.y) * 0.5) >= 0.5)
    {
        hexGridF.x += 1.0;
        hexID.x++;
    }
    uint hx = uint(hexID.x + 1);
    highp vec3 color;
    if ((hx % 3u) == 0u)
    {
        color = vec3(1.0, 0.0, 0.0);
    }
    else
    {
        if ((hx % 3u) == 1u)
        {
            color = vec3(0.0, 1.0, 0.0);
        }
        else
        {
            color = vec3(0.0, 0.0, 1.0);
        }
    }
    cellCoord = (hexGridF - vec2(hexID)) * vec2(1.0, 0.775990784168243408203125);
    cellCoord = (cellCoord * 2.0) - vec2(1.0);
    highp float dist = length(cellCoord);
    dist = 1.0 - smoothstep(0.75, 0.800000011920928955078125, dist);
    return vec4(color * dist, 1.0);
}

void main()
{
    g_texSize = vec2(params.FinalViewportSize.y * 2.0, params.FinalViewportSize.y);
    if (int(global.cat_mask_picker) == 1)
    {
        highp vec2 param = fract((vTexCoord * (params.FinalViewportSize.xy / vec2(6.0))) / vec2(global.mask_scale));
        FragColor = aperture(param);
    }
    else
    {
        if (int(global.cat_mask_picker) == 2)
        {
            highp vec2 param_1 = fract((vTexCoord * (params.FinalViewportSize.xy / vec2(6.0))) / vec2(global.mask_scale));
            FragColor = slotmask(param_1);
        }
        else
        {
            if (int(global.cat_mask_picker) == 3)
            {
                highp vec2 param_2 = fract((vTexCoord * (params.FinalViewportSize.xy / vec2(6.0))) / vec2(global.mask_scale));
                FragColor = shadowmask(param_2);
            }
            else
            {
                FragColor = vec4(0.5);
            }
        }
    }
}

