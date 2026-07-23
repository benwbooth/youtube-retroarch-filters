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
    highp vec4 MMJ_OutlineSize;
    highp vec4 OriginalSize;
    highp float ColorLevels;
    highp float ColorSaturation;
    highp float ColorWeight;
};

uniform Push params;

uniform highp sampler2D MMJ_MP_refpass;
uniform highp sampler2D MMJ_OutlinePass;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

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
    highp float cr = 1.0 / params.ColorLevels;
    highp float BrtModify = mod(cHSL.z, cr);
    cHSL.y *= params.ColorSaturation;
    cHSL.z += ((cHSL.z * cr) - BrtModify);
    highp vec3 param_1 = cHSL;
    cRGB = HSL2RGB(param_1) * 1.2000000476837158203125;
    return cRGB;
}

void main()
{
    highp vec3 cOriginal = texture(MMJ_MP_refpass, vTexCoord).xyz;
    highp vec3 cOutline = texture(MMJ_OutlinePass, vTexCoord).xyz;
    highp vec3 cNew = cOriginal;
    cNew = min(vec3(1.0), min(cNew, cNew + vec3(dot(vec3(1.0), cNew))));
    highp vec3 param = cNew * cOutline;
    highp vec3 _386 = colorAdjust(param);
    highp vec3 _391 = mix(cOriginal * cOutline, _386, vec3(params.ColorWeight));
    FragColor.x = _391.x;
    FragColor.y = _391.y;
    FragColor.z = _391.z;
}

