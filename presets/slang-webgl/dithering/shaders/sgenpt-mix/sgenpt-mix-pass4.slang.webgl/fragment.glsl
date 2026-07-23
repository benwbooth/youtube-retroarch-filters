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
    uint FrameCount;
    highp float SGPT_BLEND_OPTION;
    highp float VL_BLEND_LEVEL;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 min_s(highp vec3 central, highp vec3 adj1, highp vec3 adj2)
{
    return min(central, max(adj1, adj2));
}

highp vec3 max_s(highp vec3 central, highp vec3 adj1, highp vec3 adj2)
{
    return max(central, min(adj1, adj2));
}

void main()
{
    highp vec2 dx = vec2(1.0, 0.0) * params.SourceSize.zw;
    highp vec2 dy = vec2(0.0, 1.0) * params.SourceSize.zw;
    highp vec3 C = texture(Source, vTexCoord).xyz;
    highp vec3 L = texture(Source, vTexCoord - dx).xyz;
    highp vec3 R = texture(Source, vTexCoord + dx).xyz;
    highp vec3 U = texture(Source, vTexCoord - dy).xyz;
    highp vec3 D = texture(Source, vTexCoord + dy).xyz;
    highp vec3 UL = texture(Source, (vTexCoord - dx) - dy).xyz;
    highp vec3 UR = texture(Source, (vTexCoord + dx) - dy).xyz;
    highp vec3 DL = texture(Source, (vTexCoord - dx) + dy).xyz;
    highp vec3 DR = texture(Source, (vTexCoord + dx) + dy).xyz;
    highp vec3 color = C;
    bool _141 = params.SGPT_BLEND_OPTION == 2.0;
    bool _149;
    if (!_141)
    {
        _149 = params.SGPT_BLEND_OPTION == 3.0;
    }
    else
    {
        _149 = _141;
    }
    if (_149)
    {
        highp float diff = dot(max(C, max(L, R)) - min(C, min(L, R)), vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
        diff *= (1.0 - params.VL_BLEND_LEVEL);
        highp vec3 param = C;
        highp vec3 param_1 = L;
        highp vec3 param_2 = R;
        highp vec3 param_3 = C;
        highp vec3 param_4 = DL;
        highp vec3 param_5 = DR;
        highp vec3 param_6 = C;
        highp vec3 param_7 = UL;
        highp vec3 param_8 = UR;
        highp vec3 param_9 = min_s(param, param_1, param_2);
        highp vec3 param_10 = min_s(param_3, param_4, param_5);
        highp vec3 param_11 = min_s(param_6, param_7, param_8);
        highp vec3 min_sample = max_s(param_9, param_10, param_11);
        highp vec3 param_12 = C;
        highp vec3 param_13 = L;
        highp vec3 param_14 = R;
        highp vec3 param_15 = C;
        highp vec3 param_16 = DL;
        highp vec3 param_17 = DR;
        highp vec3 param_18 = C;
        highp vec3 param_19 = UL;
        highp vec3 param_20 = UR;
        highp vec3 param_21 = max_s(param_12, param_13, param_14);
        highp vec3 param_22 = max_s(param_15, param_16, param_17);
        highp vec3 param_23 = max_s(param_18, param_19, param_20);
        highp vec3 max_sample = min_s(param_21, param_22, param_23);
        color = (C * (0.5 * (1.0 + diff))) + ((L + R) * (0.25 * (1.0 - diff)));
        color = clamp(color, min_sample, max_sample);
    }
    highp float luma_diff = abs(dot(C, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) - dot(color, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
    FragColor = vec4(color, luma_diff);
}

