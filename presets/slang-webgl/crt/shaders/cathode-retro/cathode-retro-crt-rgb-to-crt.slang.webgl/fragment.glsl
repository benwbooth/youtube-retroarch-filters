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

uniform highp sampler2D g_screenMaskTexture;
uniform highp sampler2D g_diffusionTexture;
uniform highp sampler2D g_currentFrameTexture;
uniform highp sampler2D PassFeedback14;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp vec2 g_viewScale;
highp vec2 g_overscanScale;
highp vec2 g_overscanOffset;
highp vec2 g_distortion;
highp vec4 g_backgroundColor;
highp float g_phosphorPersistence;
highp float g_scanlineCount;
highp float g_scanlineStrength;
highp float g_curEvenOddTexelOffset;
highp float g_prevEvenOddTexelOffset;
highp float g_diffusionStrength;
highp float g_maskStrength;
highp float g_maskDepth;

highp vec2 ApproxAtan2(inout highp vec2 x, highp vec2 y)
{
    x /= y;
    highp vec2 x2 = x * x;
    return x * (vec2(1.0) + (x2 * ((x2 * 0.20000000298023223876953125) - vec2(0.3333333432674407958984375))));
}

highp vec2 DistortCRTCoordinates(highp vec2 texCoord, inout highp vec2 distortion)
{
    bool _125 = distortion.x == 0.0;
    bool _131;
    if (_125)
    {
        _131 = distortion.y == 0.0;
    }
    else
    {
        _131 = _125;
    }
    if (_131)
    {
        return texCoord;
    }
    distortion = max(vec2(9.9999997473787516355514526367188e-05), distortion);
    highp vec3 ray = vec3(texCoord * distortion, -2.0);
    highp float rayLenSq = dot(ray, ray);
    highp float b = 4.0 / rayLenSq;
    highp float c = 3.0 / rayLenSq;
    highp float t = b - sqrt(max(0.0, (b * b) - c));
    highp vec2 param = ray.xy * t;
    highp vec2 param_1 = vec2(2.0) + (ray.zz * t);
    highp vec2 _186 = ApproxAtan2(param, param_1);
    highp vec2 uv = _186;
    highp vec3 maxRayDiagonal = vec3(distortion, -2.0);
    highp vec2 maxRayLenSq = vec2(dot(maxRayDiagonal.xz, maxRayDiagonal.xz), dot(maxRayDiagonal.yz, maxRayDiagonal.yz));
    highp vec2 maxB = vec2(4.0) / maxRayLenSq;
    highp vec2 maxC = vec2(3.0) / maxRayLenSq;
    highp vec2 maxT = maxB - sqrt(max(vec2(0.0), (maxB * maxB) - maxC));
    highp vec2 param_2 = maxRayDiagonal.xy * maxT;
    highp vec2 param_3 = vec2(2.0) + (maxRayDiagonal.zz * maxT);
    highp vec2 _235 = ApproxAtan2(param_2, param_3);
    highp vec2 maxUV = _235;
    return uv / maxUV;
}

highp float saturate(highp float a)
{
    return clamp(a, 0.0, 1.0);
}

void main()
{
    g_viewScale = vec2(1.0);
    g_overscanScale = vec2(1.0);
    g_overscanOffset = vec2(0.0);
    g_distortion = vec2(params.warpX, params.warpY);
    g_backgroundColor = vec4(0.0);
    g_phosphorPersistence = global.persistence;
    highp float _67;
    if (params.OriginalSize.y < 400.0)
    {
        _67 = params.OriginalSize.y;
    }
    else
    {
        _67 = params.OriginalSize.y * 0.5;
    }
    g_scanlineCount = _67;
    g_scanlineStrength = global.scan_intens;
    g_curEvenOddTexelOffset = 0.5;
    g_prevEvenOddTexelOffset = -0.5;
    g_diffusionStrength = global.diffusion;
    g_maskStrength = global.mask_intens;
    g_maskDepth = global.mask_depth;
    highp vec4 screenMask = texture(g_screenMaskTexture, vTexCoord);
    highp vec2 param = ((vTexCoord * 2.0) - vec2(1.0)) * g_viewScale;
    highp vec2 param_1 = g_distortion;
    highp vec2 _262 = DistortCRTCoordinates(param, param_1);
    highp vec2 t = (_262 * g_overscanScale) + (g_overscanOffset * 2.0);
    highp vec3 diffusionColor = texture(g_diffusionTexture, (t * 0.5) + vec2(0.5)).xyz;
    t.y += (g_curEvenOddTexelOffset / g_scanlineCount);
    highp float scanlineSpaceY = (t.y * g_scanlineCount) + g_scanlineCount;
    highp float pixelLengthInScanlineSpace = length(dFdy(t)) * g_scanlineCount;
    highp float scanlineIndex = ((t.y * 0.5) + 0.5) * g_scanlineCount;
    highp float scanlineFrac = fract(scanlineIndex);
    scanlineIndex -= scanlineFrac;
    scanlineFrac -= 0.5;
    highp float signFrac = sign(scanlineFrac);
    highp float ySharpening = 0.100000001490116119384765625;
    highp float param_2 = abs(scanlineFrac) - ySharpening;
    scanlineFrac = ((sign(scanlineFrac) * saturate(param_2)) * 0.5) / (0.5 - ySharpening);
    scanlineIndex += (scanlineFrac + 0.5);
    t.y = ((scanlineIndex / g_scanlineCount) * 2.0) - 1.0;
    t = (t * 0.5) + vec2(0.5);
    highp vec3 sourceColor = texture(g_currentFrameTexture, t).xyz;
    highp float scanlineStrength = mix(g_scanlineStrength, 0.0, smoothstep(1.0, 1.39999997615814208984375, (length(dFdy(vTexCoord)) * g_scanlineCount) * 2.0));
    highp float scale = pow(abs(pixelLengthInScanlineSpace), 2.599999904632568359375) * 7.0;
    highp float ya = scanlineSpaceY - scale;
    highp float yb = scanlineSpaceY + scale;
    highp float scanline = ((0.5 * (yb - ya)) + (0.15915493667125701904296875 * (sin(3.1415927410125732421875 * ya) - sin(3.1415927410125732421875 * yb)))) / (2.0 * scale);
    sourceColor *= mix(1.0 - scanlineStrength, 1.0, scanline);
    highp vec2 prevT = t;
    highp float prevScanline = scanline;
    if (g_prevEvenOddTexelOffset != g_curEvenOddTexelOffset)
    {
        prevT.y += (g_prevEvenOddTexelOffset / g_scanlineCount);
        prevScanline = 1.0 - prevScanline;
    }
    highp vec3 prevSourceColor = texture(PassFeedback14, prevT).xyz;
    prevSourceColor *= mix(1.0 - scanlineStrength, 1.0, prevScanline);
    sourceColor = max(prevSourceColor * g_phosphorPersistence, sourceColor);
    sourceColor /= vec3(1.0 - (scanlineStrength * 0.5));
    highp vec4 _442 = screenMask;
    highp vec3 _453 = (_442.xyz * ((2.0 + global.cat_mask_picker) - g_maskDepth)) + vec3(g_maskDepth);
    screenMask.x = _453.x;
    screenMask.y = _453.y;
    screenMask.z = _453.z;
    highp vec3 result = sourceColor * mix(vec3(1.0), screenMask.xyz, vec3(g_maskStrength));
    result = max(diffusionColor * g_diffusionStrength, result);
    FragColor = mix(g_backgroundColor, vec4(result, 1.0), vec4(screenMask.w));
}

