#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp vec4 SourceSize;
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float GAMMA_INPUT;
    highp float downsample_levelx;
    highp float downsample_levely;
    highp float RETROTUBE_FIELD_6_gamma;
};

uniform Push params;

uniform highp sampler2D NtscPass;
uniform highp sampler2D InterlacePass;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 fetch_pixel(highp vec2 coord)
{
    highp vec2 dx = vec2(global.SourceSize.z, 0.0) * params.downsample_levelx;
    highp vec2 dy = vec2(0.0, global.SourceSize.w) * params.downsample_levely;
    highp vec2 d1 = dx + dy;
    highp vec2 d2 = dx - dy;
    highp float sum = 15.0;
    highp vec3 result = ((((((((texture(NtscPass, coord).xyz * 3.0) + (texture(NtscPass, coord + dx).xyz * 2.0)) + (texture(NtscPass, coord - dx).xyz * 2.0)) + (texture(NtscPass, coord + dy).xyz * 2.0)) + (texture(NtscPass, coord - dy).xyz * 2.0)) + texture(NtscPass, coord + d1).xyz) + texture(NtscPass, coord - d1).xyz) + texture(NtscPass, coord + d2).xyz) + texture(NtscPass, coord - d2).xyz;
    return result / vec3(sum);
}

void main()
{
    highp vec3 c = texture(NtscPass, vTexCoord).xyz;
    if ((params.downsample_levelx + params.downsample_levely) > 0.02500000037252902984619140625)
    {
        highp vec2 param = vTexCoord;
        c = fetch_pixel(param);
    }
    highp float intera = texture(InterlacePass, vec2(0.75)).w;
    highp float gamma = params.GAMMA_INPUT;
    c = pow(c, vec3(gamma));
    if (vTexCoord.x > 0.5)
    {
        gamma = intera;
    }
    else
    {
        gamma = 1.0 / gamma;
    }
    FragColor = vec4(c, gamma);
}

