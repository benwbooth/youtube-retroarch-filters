#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 scalefx_pass0Size;
    highp float HSM_SCALEFX_ON;
    highp float SFX_CLR;
    highp float SFX_SAA;
    highp float SFX_SCN;
    highp float SFX_RAA;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp vec4 HSM_TextureOffset(highp sampler2D in_sampler, highp vec2 in_coord, highp vec2 pixel_offset, highp vec2 texture_size)
{
    highp vec2 uv_offset = pixel_offset / params.SourceSize.xy;
    return texture(in_sampler, in_coord + uv_offset);
}

highp float dist(highp vec3 A, highp vec3 B)
{
    highp float r = 0.5 * (A.x + B.x);
    highp vec3 d = A - B;
    highp vec3 c = vec3(2.0 + r, 4.0, 3.0 - r);
    return sqrt(dot(c * d, d)) / 3.0;
}

void main()
{
    if (params.HSM_SCALEFX_ON < 0.5)
    {
        FragColor = texture(Source, vTexCoord);
        return;
    }
    highp vec2 param = vTexCoord;
    highp vec2 param_1 = vec2(-1.0);
    highp vec2 param_2 = params.SourceSize.xy;
    highp vec3 A = HSM_TextureOffset(Source, param, param_1, param_2).xyz;
    highp vec2 param_3 = vTexCoord;
    highp vec2 param_4 = vec2(0.0, -1.0);
    highp vec2 param_5 = params.SourceSize.xy;
    highp vec3 B = HSM_TextureOffset(Source, param_3, param_4, param_5).xyz;
    highp vec2 param_6 = vTexCoord;
    highp vec2 param_7 = vec2(1.0, -1.0);
    highp vec2 param_8 = params.SourceSize.xy;
    highp vec3 C = HSM_TextureOffset(Source, param_6, param_7, param_8).xyz;
    highp vec2 param_9 = vTexCoord;
    highp vec2 param_10 = vec2(0.0);
    highp vec2 param_11 = params.SourceSize.xy;
    highp vec3 E = HSM_TextureOffset(Source, param_9, param_10, param_11).xyz;
    highp vec2 param_12 = vTexCoord;
    highp vec2 param_13 = vec2(1.0, 0.0);
    highp vec2 param_14 = params.SourceSize.xy;
    highp vec3 F = HSM_TextureOffset(Source, param_12, param_13, param_14).xyz;
    highp vec3 param_15 = E;
    highp vec3 param_16 = A;
    highp vec3 param_17 = E;
    highp vec3 param_18 = B;
    highp vec3 param_19 = E;
    highp vec3 param_20 = C;
    highp vec3 param_21 = E;
    highp vec3 param_22 = F;
    FragColor = vec4(dist(param_15, param_16), dist(param_17, param_18), dist(param_19, param_20), dist(param_21, param_22));
}

