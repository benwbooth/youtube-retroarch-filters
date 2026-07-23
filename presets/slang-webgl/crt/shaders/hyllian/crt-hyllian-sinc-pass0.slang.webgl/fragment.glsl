#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
};

uniform UBO global;

struct Push
{
    highp float HFILTER_PROFILE;
    highp float SHARPNESS_HACK;
    highp float SHP;
    highp float RADIUS;
    highp float CRT_ANTI_RINGING;
    highp float CURVATURE;
    highp float WARP_X;
    highp float WARP_Y;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 FragCoord;
highp vec2 CRT_Distortion;

highp vec2 Warp(highp vec2 texCoord)
{
    highp vec2 cCoords = (texCoord * 2.0) - vec2(1.0);
    highp float cCoordsDist = sqrt((cCoords.x * cCoords.x) + (cCoords.y * cCoords.y));
    cCoords /= vec2(cCoordsDist);
    cCoords *= (vec2(1.0) - pow(vec2(1.0 - (cCoordsDist / 1.41421353816986083984375)), vec2(1.0) / (vec2(1.0) + (CRT_Distortion * 0.20000000298023223876953125))));
    cCoords /= (vec2(1.0) - pow(vec2(0.292893230915069580078125), vec2(1.0) / (vec2(1.0) + (CRT_Distortion * 0.20000000298023223876953125))));
    cCoords = (cCoords * 0.5) + vec2(0.5);
    return cCoords;
}

highp vec2 get_hfilter_profile()
{
    highp vec2 hf_profile = vec2(params.SHP, params.RADIUS);
    if (params.HFILTER_PROFILE == 1.0)
    {
        hf_profile = vec2(0.86000001430511474609375, 4.0);
    }
    else
    {
        if (params.HFILTER_PROFILE == 2.0)
        {
            hf_profile = vec2(0.75, 4.0);
        }
    }
    return hf_profile;
}

highp vec4 sinc(highp vec4 x)
{
    return sin(x * 3.1415927410125732421875) / (x * 3.1415927410125732421875);
}

highp vec4 lanczos(highp vec4 x, highp float a)
{
    highp vec4 param = x;
    highp vec4 param_1 = x / vec4(a);
    return sinc(param) * sinc(param_1);
}

highp vec4 resampler4(highp vec4 x, highp vec2 hfp)
{
    highp vec4 param = max(abs(x), vec4(9.9999997473787516355514526367188e-06)) * hfp.x;
    highp float param_1 = hfp.y;
    return lanczos(param, param_1);
}

void main()
{
    CRT_Distortion = vec2(params.WARP_X, 0.0) * 15.0;
    highp vec2 texture_size = vec2(params.SHARPNESS_HACK * global.SourceSize.x, global.SourceSize.y);
    highp vec2 dx = vec2(1.0 / texture_size.x, 0.0);
    highp vec2 WarpedTexCoord = vTexCoord;
    highp vec2 _205;
    if (params.CURVATURE > 0.5)
    {
        highp vec2 param = WarpedTexCoord;
        _205 = Warp(param);
    }
    else
    {
        _205 = WarpedTexCoord;
    }
    WarpedTexCoord = _205;
    highp vec2 pix_coord = (WarpedTexCoord * texture_size) + vec2(-0.5, 0.0);
    highp vec2 tc = (floor(pix_coord) + vec2(0.5)) / texture_size;
    highp vec2 fp = fract(pix_coord);
    highp vec3 c0 = texture(Source, tc - (dx * 3.0)).xyz;
    highp vec3 c1 = texture(Source, tc - (dx * 2.0)).xyz;
    highp vec3 c2 = texture(Source, tc - dx).xyz;
    highp vec3 c3 = texture(Source, tc).xyz;
    highp vec3 c4 = texture(Source, tc + dx).xyz;
    highp vec3 c5 = texture(Source, tc + (dx * 2.0)).xyz;
    highp vec3 c6 = texture(Source, tc + (dx * 3.0)).xyz;
    highp vec3 c7 = texture(Source, tc + (dx * 4.0)).xyz;
    highp vec3 min_sample = min(min(c2, c3), min(c4, c5));
    highp vec3 max_sample = max(max(c2, c3), max(c4, c5));
    highp vec3 mins = min_sample * 0.3333333432674407958984375;
    highp vec3 maxs = max_sample * 3.0;
    c0 = clamp(c0, mins, maxs);
    c1 = clamp(c1, mins, maxs);
    c6 = clamp(c6, mins, maxs);
    c7 = clamp(c7, mins, maxs);
    highp mat4x3 color_matrix0 = mat4x3(vec3(c0), vec3(c1), vec3(c2), vec3(c3));
    highp mat4x3 color_matrix1 = mat4x3(vec3(c4), vec3(c5), vec3(c6), vec3(c7));
    highp vec2 hfp = get_hfilter_profile();
    highp vec4 param_1 = vec4(3.0 + fp.x, 2.0 + fp.x, 1.0 + fp.x, fp.x);
    highp vec2 param_2 = hfp;
    highp vec4 wgt0 = resampler4(param_1, param_2);
    highp vec4 param_3 = vec4(1.0 - fp.x, 2.0 - fp.x, 3.0 - fp.x, 4.0 - fp.x);
    highp vec2 param_4 = hfp;
    highp vec4 wgt1 = resampler4(param_3, param_4);
    highp float wgt_sum = dot(wgt0, vec4(1.0)) + dot(wgt1, vec4(1.0));
    wgt0 /= vec4(wgt_sum);
    wgt1 /= vec4(wgt_sum);
    highp vec3 color = clamp((color_matrix0 * wgt0) + (color_matrix1 * wgt1), vec3(0.0), vec3(1.0));
    if (params.CRT_ANTI_RINGING > 0.5)
    {
        highp vec3 aux = color;
        color = clamp(color, min_sample, max_sample);
        color = mix(aux, color, step(vec3(0.0), (c2 - c3) * (c4 - c5)));
    }
    FragColor = vec4(color, 1.0);
}

