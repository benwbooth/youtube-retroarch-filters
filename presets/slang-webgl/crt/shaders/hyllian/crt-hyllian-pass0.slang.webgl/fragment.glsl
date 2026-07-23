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

highp mat4 get_hfilter_profile()
{
    highp float bf = 0.0;
    highp float cf = 0.0;
    if (params.HFILTER_PROFILE > 0.5)
    {
        bf = 0.0;
        cf = 0.5;
    }
    return mat4(vec4(((-bf) - (6.0 * cf)) / 6.0, ((3.0 * bf) + (12.0 * cf)) / 6.0, (((-3.0) * bf) - (6.0 * cf)) / 6.0, bf / 6.0), vec4(((12.0 - (9.0 * bf)) - (6.0 * cf)) / 6.0, (((-18.0) + (12.0 * bf)) + (6.0 * cf)) / 6.0, 0.0, (6.0 - (2.0 * bf)) / 6.0), vec4((-((12.0 - (9.0 * bf)) - (6.0 * cf))) / 6.0, ((18.0 - (15.0 * bf)) - (12.0 * cf)) / 6.0, ((3.0 * bf) + (6.0 * cf)) / 6.0, bf / 6.0), vec4((bf + (6.0 * cf)) / 6.0, -cf, 0.0, 0.0));
}

void main()
{
    CRT_Distortion = vec2(params.WARP_X, 0.0) * 15.0;
    highp vec2 texture_size = vec2(params.SHARPNESS_HACK * global.SourceSize.x, global.SourceSize.y);
    highp vec2 dx = vec2(1.0 / texture_size.x, 0.0);
    highp vec2 WarpedTexCoord = vTexCoord;
    highp vec2 _216;
    if (params.CURVATURE > 0.5)
    {
        highp vec2 param = WarpedTexCoord;
        _216 = Warp(param);
    }
    else
    {
        _216 = WarpedTexCoord;
    }
    WarpedTexCoord = _216;
    highp vec2 pix_coord = (WarpedTexCoord * texture_size) + vec2(-0.5, 0.0);
    highp vec2 tc = (floor(pix_coord) + vec2(0.5)) / texture_size;
    highp vec2 fp = fract(pix_coord);
    highp vec3 c10 = texture(Source, tc - dx).xyz;
    highp vec3 c11 = texture(Source, tc).xyz;
    highp vec3 c12 = texture(Source, tc + dx).xyz;
    highp vec3 c13 = texture(Source, tc + (dx * 2.0)).xyz;
    highp mat4x3 color_matrix = mat4x3(vec3(c10), vec3(c11), vec3(c12), vec3(c13));
    highp mat4 invX = get_hfilter_profile();
    highp vec4 lobes = vec4((fp.x * fp.x) * fp.x, fp.x * fp.x, fp.x, 1.0);
    highp vec4 invX_Px = lobes * invX;
    highp vec3 color = clamp(color_matrix * invX_Px, vec3(0.0), vec3(1.0));
    if (params.CRT_ANTI_RINGING > 0.5)
    {
        highp vec3 aux = color;
        highp vec3 min_sample = min(min(c10, c11), min(c12, c13));
        highp vec3 max_sample = max(max(c10, c11), max(c12, c13));
        color = clamp(color, min_sample, max_sample);
        color = mix(aux, color, step(vec3(0.0), (c10 - c11) * (c12 - c13)));
    }
    FragColor = vec4(color, 1.0);
}

