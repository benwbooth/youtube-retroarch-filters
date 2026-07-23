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
    highp float SGPT_BLEND_LEVEL;
    highp float SGPT_ADJUST_VIEW;
    highp float SGPT_LINEAR_GAMMA;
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
    highp vec3 C = pow(texture(Source, vTexCoord).xyz, vec3(params.SGPT_LINEAR_GAMMA + 1.0, params.SGPT_LINEAR_GAMMA + 1.0, params.SGPT_LINEAR_GAMMA + 1.0));
    highp vec3 L = pow(texture(Source, vTexCoord - dx).xyz, vec3(params.SGPT_LINEAR_GAMMA + 1.0, params.SGPT_LINEAR_GAMMA + 1.0, params.SGPT_LINEAR_GAMMA + 1.0));
    highp vec3 R = pow(texture(Source, vTexCoord + dx).xyz, vec3(params.SGPT_LINEAR_GAMMA + 1.0, params.SGPT_LINEAR_GAMMA + 1.0, params.SGPT_LINEAR_GAMMA + 1.0));
    highp vec3 param = C;
    highp vec3 param_1 = L;
    highp vec3 param_2 = R;
    highp vec3 min_sample = min_s(param, param_1, param_2);
    highp vec3 param_3 = C;
    highp vec3 param_4 = L;
    highp vec3 param_5 = R;
    highp vec3 max_sample = max_s(param_3, param_4, param_5);
    highp float contrast = dot(max(C, max(L, R)) - min(C, min(L, R)), vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    contrast = smoothstep(0.0, 1.0, (1.0 - params.SGPT_BLEND_LEVEL) * contrast);
    if (params.SGPT_BLEND_OPTION == 2.0)
    {
        highp vec3 UL = pow(texture(Source, (vTexCoord - dx) - dy).xyz, vec3(params.SGPT_LINEAR_GAMMA + 1.0, params.SGPT_LINEAR_GAMMA + 1.0, params.SGPT_LINEAR_GAMMA + 1.0));
        highp vec3 UR = pow(texture(Source, (vTexCoord + dx) - dy).xyz, vec3(params.SGPT_LINEAR_GAMMA + 1.0, params.SGPT_LINEAR_GAMMA + 1.0, params.SGPT_LINEAR_GAMMA + 1.0));
        highp vec3 DL = pow(texture(Source, (vTexCoord - dx) + dy).xyz, vec3(params.SGPT_LINEAR_GAMMA + 1.0, params.SGPT_LINEAR_GAMMA + 1.0, params.SGPT_LINEAR_GAMMA + 1.0));
        highp vec3 DR = pow(texture(Source, (vTexCoord + dx) + dy).xyz, vec3(params.SGPT_LINEAR_GAMMA + 1.0, params.SGPT_LINEAR_GAMMA + 1.0, params.SGPT_LINEAR_GAMMA + 1.0));
        highp vec3 param_6 = C;
        highp vec3 param_7 = DL;
        highp vec3 param_8 = DR;
        highp vec3 param_9 = C;
        highp vec3 param_10 = UL;
        highp vec3 param_11 = UR;
        highp vec3 param_12 = min_sample;
        highp vec3 param_13 = min_s(param_6, param_7, param_8);
        highp vec3 param_14 = min_s(param_9, param_10, param_11);
        min_sample = max_s(param_12, param_13, param_14);
        highp vec3 param_15 = C;
        highp vec3 param_16 = DL;
        highp vec3 param_17 = DR;
        highp vec3 param_18 = C;
        highp vec3 param_19 = UL;
        highp vec3 param_20 = UR;
        highp vec3 param_21 = max_sample;
        highp vec3 param_22 = max_s(param_15, param_16, param_17);
        highp vec3 param_23 = max_s(param_18, param_19, param_20);
        max_sample = min_s(param_21, param_22, param_23);
    }
    else
    {
        if (params.SGPT_BLEND_OPTION == 3.0)
        {
            highp vec3 U = pow(texture(Source, vTexCoord - dy).xyz, vec3(params.SGPT_LINEAR_GAMMA + 1.0, params.SGPT_LINEAR_GAMMA + 1.0, params.SGPT_LINEAR_GAMMA + 1.0));
            highp vec3 D = pow(texture(Source, vTexCoord + dy).xyz, vec3(params.SGPT_LINEAR_GAMMA + 1.0, params.SGPT_LINEAR_GAMMA + 1.0, params.SGPT_LINEAR_GAMMA + 1.0));
            highp vec3 param_24 = C;
            highp vec3 param_25 = U;
            highp vec3 param_26 = D;
            min_sample = max(min_sample, min_s(param_24, param_25, param_26));
            highp vec3 param_27 = C;
            highp vec3 param_28 = U;
            highp vec3 param_29 = D;
            max_sample = min(max_sample, max_s(param_27, param_28, param_29));
        }
    }
    highp vec3 col_L = ((C + L) + ((C - L) * contrast)) * 0.5;
    highp vec3 col_R = ((C + R) + ((C - R) * contrast)) * 0.5;
    highp float contrast_L = dot(abs(C - col_L), vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    highp float contrast_R = dot(abs(C - col_R), vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    bvec3 _388 = bvec3(contrast_R < contrast_L);
    highp vec3 color = vec3(_388.x ? col_R.x : col_L.x, _388.y ? col_R.y : col_L.y, _388.z ? col_R.z : col_L.z);
    highp vec3 _393;
    if (params.SGPT_BLEND_OPTION > 0.5)
    {
        _393 = clamp(color, min_sample, max_sample);
    }
    else
    {
        _393 = C;
    }
    color = _393;
    highp vec3 _407;
    if (params.SGPT_ADJUST_VIEW > 0.5)
    {
        _407 = vec3(dot(abs(C - color), vec3(1.0)));
    }
    else
    {
        _407 = color;
    }
    color = _407;
    FragColor = vec4(pow(color, vec3(1.0 / (params.SGPT_LINEAR_GAMMA + 1.0), 1.0 / (params.SGPT_LINEAR_GAMMA + 1.0), 1.0 / (params.SGPT_LINEAR_GAMMA + 1.0))), 1.0);
}

