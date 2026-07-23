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
    highp float CD_BLEND_LEVEL;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D LinearGamma;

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
    highp vec4 UL2 = texture(Source, (vTexCoord - (dx * 2.0)) - dy);
    highp vec4 UR2 = texture(Source, (vTexCoord + (dx * 2.0)) - dy);
    highp vec4 DL2 = texture(Source, (vTexCoord - (dx * 2.0)) + dy);
    highp vec4 DR2 = texture(Source, (vTexCoord + (dx * 2.0)) + dy);
    highp vec4 LU2 = texture(Source, (vTexCoord - dx) - (dy * 2.0));
    highp vec4 RU2 = texture(Source, (vTexCoord + dx) - (dy * 2.0));
    highp vec4 LD2 = texture(Source, (vTexCoord - dx) + (dy * 2.0));
    highp vec4 RD2 = texture(Source, (vTexCoord + dx) - (dy * 2.0));
    highp vec3 color = C.xyz;
    highp vec3 oriC = texture(LinearGamma, vTexCoord).xyz;
    highp vec3 oriL = texture(LinearGamma, vTexCoord - dx).xyz;
    highp vec3 oriR = texture(LinearGamma, vTexCoord + dx).xyz;
    highp vec3 oriU = texture(LinearGamma, vTexCoord - dy).xyz;
    highp vec3 oriD = texture(LinearGamma, vTexCoord + dy).xyz;
    highp float count1 = 0.0;
    highp float count2 = 0.0;
    highp float diff = 1.0 - params.CD_BLEND_LEVEL;
    count1 += step(9.999999717180685365747194737196e-10, (L.w * D.w) * R.w);
    count1 += step(9.999999717180685365747194737196e-10, (L.w * U.w) * R.w);
    count1 += step(9.999999717180685365747194737196e-10, (((L.w * UL.w) * R.w) * UR.w) + (((L.w * DL.w) * R.w) * DR.w));
    count1 += step(9.999999717180685365747194737196e-10, ((U.w * D2.w) * ((UL.w * LD2.w) + (UR.w * RD2.w))) + ((U2.w * D.w) * ((LU2.w * DL.w) + (RU2.w * DR.w))));
    count2 += step(9.999999717180685365747194737196e-10, (U.w * L.w) * D.w);
    count2 += step(9.999999717180685365747194737196e-10, (U.w * R.w) * D.w);
    count2 += step(9.999999717180685365747194737196e-10, (((U.w * UR.w) * D.w) * DR.w) + (((D.w * DL.w) * U.w) * UL.w));
    count2 += step(9.999999717180685365747194737196e-10, ((L.w * R2.w) * ((DL.w * DR2.w) + (UL.w * UR2.w))) + ((L2.w * R.w) * ((DL2.w * DR.w) + (UL2.w * UR.w))));
    if (((count1 * count2) > 0.0) && (count1 == count2))
    {
        color = (oriC * (0.5 * (1.0 + diff))) + ((((oriL + oriR) + oriU) + oriD) * (0.125 * (1.0 - diff)));
    }
    else
    {
        if ((count1 > 0.0) && (count1 > count2))
        {
            color = (oriC * (0.5 * (1.0 + diff))) + ((oriL + oriR) * (0.25 * (1.0 - diff)));
        }
        else
        {
            if ((count2 > 0.0) && (count2 > count1))
            {
                color = (oriC * (0.5 * (1.0 + diff))) + ((oriU + oriD) * (0.25 * (1.0 - diff)));
            }
        }
    }
    highp float luma_diff = abs(dot(oriC, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) - dot(color, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
    FragColor = vec4(color, luma_diff);
}

