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
    highp float VL_MITIG_NEIGHBRS;
    highp float VL_MITIG_LINES;
    highp float VL_ADJUST_VIEW;
    highp float UseGamma;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D CB_Output;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 dx = vec2(1.0, 0.0) * params.SourceSize.zw;
    highp vec2 dy = vec2(0.0, 1.0) * params.SourceSize.zw;
    highp vec4 C = texture(Source, vTexCoord);
    highp vec4 L = texture(Source, vTexCoord - dx);
    highp vec4 R = texture(Source, vTexCoord + dx);
    highp vec4 U = texture(Source, vTexCoord - dy);
    highp vec4 D = texture(Source, vTexCoord + dy);
    highp vec4 UL = texture(Source, (vTexCoord - dx) - dy);
    highp vec4 UR = texture(Source, (vTexCoord + dx) - dy);
    highp vec4 DL = texture(Source, (vTexCoord - dx) + dy);
    highp vec4 DR = texture(Source, (vTexCoord + dx) + dy);
    highp vec4 L2 = texture(Source, vTexCoord - (dx * 2.0));
    highp vec4 R2 = texture(Source, vTexCoord + (dx * 2.0));
    highp vec4 U2 = texture(Source, vTexCoord - (dy * 2.0));
    highp vec4 D2 = texture(Source, vTexCoord + (dy * 2.0));
    highp vec4 L3 = texture(Source, vTexCoord - (dx * 3.0));
    highp vec4 R3 = texture(Source, vTexCoord + (dx * 3.0));
    highp vec4 U3 = texture(Source, vTexCoord - (dy * 3.0));
    highp vec4 D3 = texture(Source, vTexCoord + (dy * 3.0));
    highp vec3 color = C.xyz;
    highp vec3 oriC = texture(CB_Output, vTexCoord).xyz;
    highp float count = 0.0;
    highp float count2 = 0.0;
    highp float count3 = 0.0;
    highp float count4 = 0.0;
    count += step(9.999999717180685365747194737196e-10, L.w);
    count += step(9.999999717180685365747194737196e-10, R.w);
    count += step(9.999999717180685365747194737196e-10, U.w);
    count += step(9.999999717180685365747194737196e-10, D.w);
    count += step(9.999999717180685365747194737196e-10, ((UL.w * UR.w) * DL.w) * DR.w);
    count2 += step(9.999999717180685365747194737196e-10, ((((L.w * UL.w) * U.w) + ((U.w * UR.w) * R.w)) + ((R.w * DR.w) * D.w)) + ((D.w * DL.w) * L.w));
    count3 += step(9.999999717180685365747194737196e-10, (L3.w * L2.w) * L.w);
    count3 += step(9.999999717180685365747194737196e-10, (L2.w * L.w) * R.w);
    count3 += step(9.999999717180685365747194737196e-10, (L.w * R.w) * R2.w);
    count3 += step(9.999999717180685365747194737196e-10, (R.w * R2.w) * R3.w);
    count4 += step(9.999999717180685365747194737196e-10, U.w);
    count4 += step(9.999999717180685365747194737196e-10, D.w);
    if ((count < params.VL_MITIG_NEIGHBRS) && (count2 < 1.0))
    {
        color = oriC;
    }
    else
    {
        bool _317 = params.VL_MITIG_LINES == 1.0;
        bool _324;
        if (_317)
        {
            _324 = (count3 * count4) < 1.0;
        }
        else
        {
            _324 = _317;
        }
        if (_324)
        {
            color = oriC;
        }
    }
    highp float luma_diff = abs(dot(oriC, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) - dot(color, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
    color = mix(color, vec3(luma_diff), vec3(params.VL_ADJUST_VIEW));
    FragColor = vec4(pow(color, vec3(1.0 / (params.UseGamma + 1.0), 1.0 / (params.UseGamma + 1.0), 1.0 / (params.UseGamma + 1.0))), 1.0);
}

