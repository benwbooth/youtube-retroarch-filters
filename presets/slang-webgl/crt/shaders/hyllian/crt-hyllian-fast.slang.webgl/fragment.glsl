#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    highp float MASK_INTENSITY;
    highp float InputGamma;
    highp float OutputGamma;
    highp float BRIGHTBOOST;
    highp float SCANLINES;
    highp float SHARPER;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 ps;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 dx = vec2(ps.x, 0.0);
    highp vec2 dy = vec2(0.0, ps.y);
    highp vec2 tc = (floor(vTexCoord * global.SourceSize.xy) + vec2(0.499989986419677734375)) / global.SourceSize.xy;
    highp vec2 fp = fract(vTexCoord * global.SourceSize.xy);
    highp vec3 c10 = texture(Source, tc - dx).xyz;
    highp vec3 c11 = texture(Source, tc).xyz;
    highp vec3 c12 = texture(Source, tc + dx).xyz;
    highp vec3 c13 = texture(Source, tc + (dx * 2.0)).xyz;
    highp vec4 lobes = vec4((fp.x * fp.x) * fp.x, fp.x * fp.x, fp.x, 1.0);
    highp vec4 InvX = vec4(0.0);
    if (params.SHARPER == 0.0)
    {
        InvX.x = dot(vec4(-0.5, 1.0, -0.5, 0.0), lobes);
        InvX.y = dot(vec4(1.5, -2.5, 0.0, 1.0), lobes);
        InvX.z = dot(vec4(-1.5, 2.0, 0.5, 0.0), lobes);
        InvX.w = dot(vec4(0.5, -0.5, 0.0, 0.0), lobes);
    }
    else
    {
        if (params.SHARPER == 1.0)
        {
            InvX.x = dot(vec4(0.0), lobes);
            InvX.y = dot(vec4(2.0, -3.0, 0.0, 1.0), lobes);
            InvX.z = dot(vec4(-2.0, 3.0, 0.0, 0.0), lobes);
            InvX.w = dot(vec4(0.0), lobes);
        }
    }
    highp vec3 color = c10 * InvX.x;
    color += (c11 * InvX.y);
    color += (c12 * InvX.z);
    color += (c13 * InvX.w);
    color = pow(color, vec3(params.InputGamma, params.InputGamma, params.InputGamma));
    highp float pos1 = (1.5 - params.SCANLINES) - abs(fp.y - 0.5);
    highp float d1 = max(0.0, min(1.0, pos1));
    highp float d = (d1 * d1) * ((3.0 + params.BRIGHTBOOST) - (2.0 * d1));
    color *= d;
    highp float mod_factor = vTexCoord.x * global.OutputSize.x;
    highp vec4 dotMaskWeights = mix(vec4(1.0, 1.0 - params.MASK_INTENSITY, 1.0, 1.0), vec4(1.0 - params.MASK_INTENSITY, 1.0, 1.0 - params.MASK_INTENSITY, 1.0), vec4(floor(mod(mod_factor, 2.0))));
    color *= vec3(dotMaskWeights.x, dotMaskWeights.y, dotMaskWeights.z);
    color = pow(color, vec3(1.0 / params.OutputGamma, 1.0 / params.OutputGamma, 1.0 / params.OutputGamma));
    FragColor = vec4(color.x, color.y, color.z, 1.0);
}

