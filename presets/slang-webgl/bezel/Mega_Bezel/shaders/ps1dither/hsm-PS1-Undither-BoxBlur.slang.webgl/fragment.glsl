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
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    highp float PS1_BOX_BLUR_MODE;
    highp float PS1_BOX_BLUR_BLEND;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 orig_pass_full = texture(Source, vTexCoord);
    if (params.PS1_BOX_BLUR_MODE < 0.5)
    {
        FragColor = orig_pass_full;
        return;
    }
    highp vec3 OriginPass = orig_pass_full.xyz;
    highp vec2 SquareBlend = ((vTexCoord * params.SourceSize.xy) - vec2(0.5)) * params.SourceSize.zw;
    highp vec2 HorizoBlend = ((vTexCoord * params.SourceSize.xy) - vec2(0.5, 0.0)) * params.SourceSize.zw;
    highp vec3 SquarePass = texture(Source, SquareBlend).xyz;
    highp vec3 HorizoPass = texture(Source, HorizoBlend).xyz;
    highp vec3 SquareEdge = (texture(Source, ((SquareBlend * params.SourceSize.xy) + vec2(0.0, 1.0)) * params.SourceSize.zw).xyz + texture(Source, ((SquareBlend * params.SourceSize.xy) + vec2(1.0, 0.0)) * params.SourceSize.zw).xyz) + texture(Source, ((SquareBlend * params.SourceSize.xy) + vec2(1.0)) * params.SourceSize.zw).xyz;
    SquareEdge = abs((SquareEdge / vec3(3.0)) - SquarePass);
    highp float SquareEdgeMask = 1.0 - pow(1.0 - pow(1.0 - max(SquareEdge.x, max(SquareEdge.y, SquareEdge.z)), 30.0), 2.0);
    highp vec3 HorizoEdge = (texture(Source, ((HorizoBlend * params.SourceSize.xy) + vec2(0.0, 1.0)) * params.SourceSize.zw).xyz + texture(Source, ((HorizoBlend * params.SourceSize.xy) + vec2(1.0, 0.0)) * params.SourceSize.zw).xyz) + texture(Source, ((HorizoBlend * params.SourceSize.xy) + vec2(1.0)) * params.SourceSize.zw).xyz;
    HorizoEdge = abs((HorizoEdge / vec3(3.0)) - HorizoPass);
    highp float HorizoEdgeMask = 1.0 - pow(1.0 - pow(1.0 - max(HorizoEdge.x, max(HorizoEdge.y, HorizoEdge.z)), 10.0), 2.0);
    highp vec3 Result = mix(HorizoPass, SquarePass, vec3(SquareEdgeMask));
    Result = mix(OriginPass, Result, vec3(HorizoEdgeMask));
    FragColor = vec4(mix(OriginPass, Result, vec3(params.PS1_BOX_BLUR_BLEND / 100.0)), 1.0);
}

