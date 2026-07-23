#version 300 es
precision highp float;
precision highp int;

const float _211[3] = float[](1.0, -0.3162277042865753173828125, 0.100000001490116119384765625);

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
    uint FrameCount;
    highp float Tuning_Sharp;
    highp float Tuning_Persistence_R;
    highp float Tuning_Persistence_G;
    highp float Tuning_Persistence_B;
    highp float Tuning_Bleed;
    highp float Tuning_Artifacts;
    highp float NTSCLerp;
    highp float NTSCArtifactScale;
    highp float animate_artifacts;
};

uniform Push params;

uniform highp sampler2D NTSCArtifactSampler;
uniform highp sampler2D Source;
uniform highp sampler2D PassFeedback0;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float Brightness(highp vec4 InVal)
{
    return dot(InVal, vec4(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625, 0.0));
}

void main()
{
    highp vec2 scanuv = fract(((vTexCoord * 1.00010001659393310546875) * params.SourceSize.xy) / vec2(params.NTSCArtifactScale));
    highp vec4 NTSCArtifact1 = texture(NTSCArtifactSampler, scanuv);
    highp vec4 NTSCArtifact2 = texture(NTSCArtifactSampler, scanuv + vec2(0.0, 1.0 / params.SourceSize.y));
    highp float _75;
    if (params.animate_artifacts > 0.5)
    {
        _75 = mod(float(params.FrameCount), 2.0);
    }
    else
    {
        _75 = params.NTSCLerp;
    }
    highp float lerpfactor = _75;
    highp vec4 NTSCArtifact = mix(NTSCArtifact1, NTSCArtifact2, vec4(1.0 - lerpfactor));
    highp vec2 LeftUV = vTexCoord - vec2(1.0 / params.SourceSize.x, 0.0);
    highp vec2 RightUV = vTexCoord + vec2(1.0 / params.SourceSize.x, 0.0);
    highp vec4 Cur_Left = texture(Source, LeftUV);
    highp vec4 Cur_Local = texture(Source, vTexCoord);
    highp vec4 Cur_Right = texture(Source, RightUV);
    highp vec4 TunedNTSC = NTSCArtifact * params.Tuning_Artifacts;
    highp vec4 Prev_Left = texture(PassFeedback0, LeftUV);
    highp vec4 Prev_Local = texture(PassFeedback0, vTexCoord);
    highp vec4 Prev_Right = texture(PassFeedback0, RightUV);
    Cur_Local = clamp(Cur_Local + (((Cur_Left - Cur_Local) + (Cur_Right - Cur_Local)) * TunedNTSC), vec4(0.0), vec4(1.0));
    highp vec4 param = Cur_Local;
    highp float curBrt = Brightness(param);
    highp float offset = 0.0;
    for (int i = 0; i < 3; i++)
    {
        highp vec2 StepSize = vec2(0.00390625, 0.0) * float(i + 1);
        highp vec4 neighborleft = texture(Source, vTexCoord - StepSize);
        highp vec4 neighborright = texture(Source, vTexCoord + StepSize);
        highp vec4 param_1 = neighborleft;
        highp float NBrtL = Brightness(param_1);
        highp vec4 param_2 = neighborright;
        highp float NBrtR = Brightness(param_2);
        offset += (((curBrt - NBrtL) + (curBrt - NBrtR)) * _211[i]);
    }
    Cur_Local = clamp(Cur_Local + (mix(vec4(1.0), NTSCArtifact, vec4(params.Tuning_Artifacts)) * (offset * params.Tuning_Sharp)), vec4(0.0), vec4(1.0));
    highp vec4 Tuning_Persistence = vec4(params.Tuning_Persistence_R, params.Tuning_Persistence_G, params.Tuning_Persistence_B, 1.0);
    Cur_Local = clamp(max(Cur_Local, (Tuning_Persistence * (10.0 / (1.0 + (2.0 * params.Tuning_Bleed)))) * (Prev_Local + ((Prev_Left + Prev_Right) * params.Tuning_Bleed))), vec4(0.0), vec4(1.0));
    FragColor = Cur_Local;
}

