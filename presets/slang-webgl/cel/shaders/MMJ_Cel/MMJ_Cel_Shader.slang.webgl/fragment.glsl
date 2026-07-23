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
    highp float WhtCutoff;
    highp float BlkCutoff;
    highp float ShdLevels;
    highp float SatModify;
    highp float OtlModify;
    highp float ShdWeight;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec4 TEX3;
in highp vec4 TEX2;
in highp vec4 TEX1;
in highp vec4 TEX0;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp vec3 RGB2HSL(highp vec3 cRGB)
{
    highp float cR = cRGB.x;
    highp float cG = cRGB.y;
    highp float cB = cRGB.z;
    highp float vMin = min(min(cR, cG), cB);
    highp float vMax = max(max(cR, cG), cB);
    highp float dMax = vMax - vMin;
    highp float vS = 0.0;
    highp float vH = 0.0;
    highp float vL = (vMax + vMin) / 2.0;
    if (dMax == 0.0)
    {
        vH = 0.0;
        vS = vH;
    }
    else
    {
        if (vL < 0.5)
        {
            vS = dMax / (vMax + vMin);
        }
        else
        {
            vS = dMax / ((2.0 - vMax) - vMin);
        }
        highp float dR = (((vMax - cR) * 0.16670000553131103515625) + (dMax * 0.5)) / dMax;
        highp float dG = (((vMax - cG) * 0.16670000553131103515625) + (dMax * 0.5)) / dMax;
        highp float dB = (((vMax - cB) * 0.16670000553131103515625) + (dMax * 0.5)) / dMax;
        if (cR >= vMax)
        {
            vH = dB - dG;
        }
        else
        {
            if (cG >= vMax)
            {
                vH = (0.33329999446868896484375 + dR) - dB;
            }
            else
            {
                if (cB >= vMax)
                {
                    vH = (0.66670000553131103515625 + dG) - dR;
                }
            }
        }
        if (vH < 0.0)
        {
            vH += 1.0;
        }
        else
        {
            if (vH > 1.0)
            {
                vH -= 1.0;
            }
        }
    }
    return vec3(vH, vS, vL);
}

highp float Hue2RGB(highp float v1, highp float v2, inout highp float vH)
{
    highp float v3 = 0.0;
    if (vH < 0.0)
    {
        vH += 1.0;
    }
    else
    {
        if (vH > 1.0)
        {
            vH -= 1.0;
        }
    }
    if ((6.0 * vH) < 1.0)
    {
        v3 = v1 + (((v2 - v1) * 6.0) * vH);
    }
    else
    {
        if ((2.0 * vH) < 1.0)
        {
            v3 = v2;
        }
        else
        {
            if ((3.0 * vH) < 2.0)
            {
                v3 = v1 + (((v2 - v1) * (0.66670000553131103515625 - vH)) * 6.0);
            }
            else
            {
                v3 = v1;
            }
        }
    }
    return v3;
}

highp vec3 HSL2RGB(highp vec3 vHSL)
{
    highp float cR = 0.0;
    highp float cG = cR;
    highp float cB = cR;
    if (vHSL.y == 0.0)
    {
        cR = vHSL.z;
        cG = cR;
        cB = cR;
    }
    else
    {
        highp float v1 = 0.0;
        highp float v2 = v1;
        if (vHSL.z < 0.5)
        {
            v2 = vHSL.z * (1.0 + vHSL.y);
        }
        else
        {
            v2 = (vHSL.z + vHSL.y) - (vHSL.y * vHSL.z);
        }
        v1 = (2.0 * vHSL.z) - v2;
        highp float param = v1;
        highp float param_1 = v2;
        highp float param_2 = vHSL.x + 0.33329999446868896484375;
        highp float _279 = Hue2RGB(param, param_1, param_2);
        cR = _279;
        highp float param_3 = v1;
        highp float param_4 = v2;
        highp float param_5 = vHSL.x;
        highp float _287 = Hue2RGB(param_3, param_4, param_5);
        cG = _287;
        highp float param_6 = v1;
        highp float param_7 = v2;
        highp float param_8 = vHSL.x - 0.33329999446868896484375;
        highp float _296 = Hue2RGB(param_6, param_7, param_8);
        cB = _296;
    }
    return vec3(cR, cG, cB);
}

highp vec3 colorAdjust(inout highp vec3 cRGB)
{
    highp vec3 param = cRGB;
    highp vec3 cHSL = RGB2HSL(param);
    highp float cr = 1.0 / params.ShdLevels;
    highp float BrtModify = mod(cHSL.z, cr);
    if (cHSL.z > params.WhtCutoff)
    {
        cHSL.y = 1.0;
        cHSL.z = 1.0;
    }
    else
    {
        if (cHSL.z > params.BlkCutoff)
        {
            cHSL.y *= params.SatModify;
            cHSL.z += ((cHSL.z * cr) - BrtModify);
        }
        else
        {
            cHSL.y = 0.0;
            cHSL.z = 0.0;
        }
    }
    highp vec3 param_1 = cHSL;
    cRGB = HSL2RGB(param_1) * 1.2000000476837158203125;
    return cRGB;
}

void main()
{
    highp vec3 c0 = texture(Source, TEX3.xy).xyz;
    highp vec3 c1 = texture(Source, TEX2.xy).xyz;
    highp vec3 c2 = texture(Source, TEX3.zy).xyz;
    highp vec3 c3 = texture(Source, TEX1.xy).xyz;
    highp vec3 c4 = texture(Source, TEX0.xy).xyz;
    highp vec3 c5 = texture(Source, TEX1.zw).xyz;
    highp vec3 c6 = texture(Source, TEX3.xw).xyz;
    highp vec3 c7 = texture(Source, TEX2.zw).xyz;
    highp vec3 c8 = texture(Source, TEX3.zw).xyz;
    highp vec3 c9 = ((((((c0 + c2) + c6) + c8) * 0.1500000059604644775390625) + ((((c1 + c3) + c5) + c7) * 0.25)) + c4) / vec3(2.599999904632568359375);
    highp vec3 o = vec3(1.0);
    highp vec3 h = vec3(0.0500000007450580596923828125);
    highp vec3 hz = h;
    highp float k = 0.004999999888241291046142578125;
    highp float kz = 0.007000000216066837310791015625;
    highp float i = 0.0;
    highp vec3 cz = (c9 + h) / vec3(dot(o, c9) + k);
    hz = cz - ((c0 + h) / vec3(dot(o, c0) + k));
    i = kz / (dot(hz, hz) + kz);
    hz = cz - ((c1 + h) / vec3(dot(o, c1) + k));
    i += (kz / (dot(hz, hz) + kz));
    hz = cz - ((c2 + h) / vec3(dot(o, c2) + k));
    i += (kz / (dot(hz, hz) + kz));
    hz = cz - ((c3 + h) / vec3(dot(o, c3) + k));
    i += (kz / (dot(hz, hz) + kz));
    hz = cz - ((c5 + h) / vec3(dot(o, c5) + k));
    i += (kz / (dot(hz, hz) + kz));
    hz = cz - ((c6 + h) / vec3(dot(o, c6) + k));
    i += (kz / (dot(hz, hz) + kz));
    hz = cz - ((c7 + h) / vec3(dot(o, c7) + k));
    i += (kz / (dot(hz, hz) + kz));
    hz = cz - ((c8 + h) / vec3(dot(o, c8) + k));
    i += (kz / (dot(hz, hz) + kz));
    i /= 8.0;
    i = pow(i, 0.75);
    if (i < params.OtlModify)
    {
        i = params.OtlModify;
    }
    c9 = min(o, min(c9, c9 + vec3(dot(o, c9))));
    highp vec3 param = c9 * i;
    highp vec3 _682 = colorAdjust(param);
    highp vec3 _687 = mix(c4 * i, _682, vec3(params.ShdWeight));
    FragColor.x = _687.x;
    FragColor.y = _687.y;
    FragColor.z = _687.z;
}

