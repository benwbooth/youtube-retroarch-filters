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
    uint TotalSubFrames;
    uint CurrentSubFrame;
    highp float GAIN_VS_BLUR;
    highp float GAMMA;
    highp float FPS_DIVISOR;
    highp float LCD_ANTI_RETENTION_TOGGLE;
    highp float POS_MOD;
    highp float LCD_INVERSION_COMPENSATION_SLEW;
    highp float SCAN_DIRECTION;
};

uniform Push params;

uniform highp sampler2D Source;

in highp float tubePos;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
bool LCD_ANTI_RETENTION;
highp float EFFECTIVE_FRAMES_PER_HZ;

highp vec3 getPixelFromOrigFrame(inout highp vec2 uv, highp float getFromHzNumber, highp float currentHzCounter)
{
    bool _217 = getFromHzNumber > currentHzCounter;
    bool _225;
    if (!_217)
    {
        _225 = getFromHzNumber < (currentHzCounter - 2.0);
    }
    else
    {
        _225 = _217;
    }
    if (_225)
    {
        return vec3(0.0);
    }
    highp float shiftAmount = 1.0;
    highp float baseShift = fract(getFromHzNumber * shiftAmount);
    highp float px = 1.0 / params.OutputSize.x;
    uv.x = mod((uv.x + baseShift) + (px * 0.100000001490116119384765625), 1.0) - (px * 0.100000001490116119384765625);
    highp vec4 c = textureLod(Source, uv, 0.0);
    return c.xyz;
}

highp float SelF1(highp float a, highp float b, bool p)
{
    return p ? b : a;
}

highp float srgb2linear(highp float c)
{
    highp vec3 j = vec3(0.040449999272823333740234375, 0.077399380505084991455078125, params.GAMMA);
    highp vec2 k = vec2(0.94786727428436279296875, 0.0521326996386051177978515625);
    highp float param = c * j.y;
    highp float param_1 = pow((c * k.x) + k.y, j.z);
    bool param_2 = c > j.x;
    return SelF1(param, param_1, param_2);
}

highp vec3 srgb2linear(highp vec3 c)
{
    highp float param = c.x;
    highp float param_1 = c.y;
    highp float param_2 = c.z;
    return vec3(srgb2linear(param), srgb2linear(param_1), srgb2linear(param_2));
}

highp float linear2srgb(highp float c)
{
    highp vec3 j = vec3(0.0404499359428882598876953125, 12.9200000762939453125, 1.0 / params.GAMMA);
    highp vec2 k = vec2(1.05499994754791259765625, -0.054999999701976776123046875);
    return clamp(j.x, c * j.y, (pow(c, j.z) * k.x) + k.y);
}

highp vec3 linear2srgb(highp vec3 c)
{
    highp float param = c.x;
    highp float param_1 = c.y;
    highp float param_2 = c.z;
    return vec3(linear2srgb(param), linear2srgb(param_1), linear2srgb(param_2));
}

highp vec3 getPixelFromSimulatedCRT(highp vec2 uv, highp float crtRasterPos, highp float crtHzCounter, highp float framesPerHz)
{
    highp vec2 param = uv;
    highp float param_1 = crtHzCounter - 2.0;
    highp float param_2 = crtHzCounter;
    highp vec3 _275 = getPixelFromOrigFrame(param, param_1, param_2);
    highp vec3 param_3 = _275;
    highp vec3 pixelPrev2 = srgb2linear(param_3);
    highp vec2 param_4 = uv;
    highp float param_5 = crtHzCounter - 1.0;
    highp float param_6 = crtHzCounter;
    highp vec3 _286 = getPixelFromOrigFrame(param_4, param_5, param_6);
    highp vec3 param_7 = _286;
    highp vec3 pixelPrev1 = srgb2linear(param_7);
    highp vec2 param_8 = uv;
    highp float param_9 = crtHzCounter;
    highp float param_10 = crtHzCounter;
    highp vec3 _296 = getPixelFromOrigFrame(param_8, param_9, param_10);
    highp vec3 param_11 = _296;
    highp vec3 pixelCurr = srgb2linear(param_11);
    highp vec3 result = vec3(0.0);
    highp float brightnessScale = framesPerHz * params.GAIN_VS_BLUR;
    highp vec3 colorPrev2 = pixelPrev2 * brightnessScale;
    highp vec3 colorPrev1 = pixelPrev1 * brightnessScale;
    highp vec3 colorCurr = pixelCurr * brightnessScale;
    for (int ch = 0; ch < 3; ch++)
    {
        highp float Lprev2 = colorPrev2[ch];
        highp float Lprev1 = colorPrev1[ch];
        highp float Lcurr = colorCurr[ch];
        if (((Lprev2 <= 0.0) && (Lprev1 <= 0.0)) && (Lcurr <= 0.0))
        {
            result[ch] = 0.0;
            continue;
        }
        highp float tubeFrame = tubePos * framesPerHz;
        highp float fStart = crtRasterPos * framesPerHz;
        highp float fEnd = fStart + 1.0;
        highp float startPrev2 = tubeFrame - framesPerHz;
        highp float endPrev2 = startPrev2 + Lprev2;
        highp float startPrev1 = tubeFrame;
        highp float endPrev1 = startPrev1 + Lprev1;
        highp float startCurr = tubeFrame + framesPerHz;
        highp float endCurr = startCurr + Lcurr;
        highp float overlapPrev2 = max(0.0, min(endPrev2, fEnd) - max(startPrev2, fStart));
        highp float overlapPrev1 = max(0.0, min(endPrev1, fEnd) - max(startPrev1, fStart));
        highp float overlapCurr = max(0.0, min(endCurr, fEnd) - max(startCurr, fStart));
        highp float tempvar = (overlapPrev2 + overlapPrev1) + overlapCurr;
        if (ch == 0)
        {
            result.x = tempvar;
        }
        if (ch == 1)
        {
            result.y = tempvar;
        }
        if (ch == 2)
        {
            result.z = tempvar;
        }
    }
    highp vec3 param_12 = result;
    return linear2srgb(param_12);
}

void main()
{
    LCD_ANTI_RETENTION = params.LCD_ANTI_RETENTION_TOGGLE != 0.0;
    bool _90;
    if (LCD_ANTI_RETENTION)
    {
        bool _75 = floor(float(params.TotalSubFrames)) == float(params.TotalSubFrames);
        bool _89;
        if (_75)
        {
            _89 = floor(float(params.TotalSubFrames) / 2.0) == (float(params.TotalSubFrames) / 2.0);
        }
        else
        {
            _89 = _75;
        }
        _90 = _89;
    }
    else
    {
        _90 = LCD_ANTI_RETENTION;
    }
    highp float _91;
    if (_90)
    {
        _91 = float(params.TotalSubFrames) + (0.001000000047497451305389404296875 * clamp(params.LCD_INVERSION_COMPENSATION_SLEW, 1.0, 1000.0));
    }
    else
    {
        _91 = float(params.TotalSubFrames);
    }
    EFFECTIVE_FRAMES_PER_HZ = _91;
    FragColor = texture(Source, vTexCoord);
    if (params.TotalSubFrames < 2u)
    {
        return;
    }
    else
    {
        highp vec2 uv = vTexCoord;
        highp vec4 c = vec4(0.0, 0.0, 0.0, 1.0);
        highp float effectiveFrame = floor(float((params.FrameCount * params.TotalSubFrames) + params.CurrentSubFrame) * (1.0 / params.FPS_DIVISOR));
        highp float crtRasterPos = (mod(effectiveFrame, EFFECTIVE_FRAMES_PER_HZ) / EFFECTIVE_FRAMES_PER_HZ) + params.POS_MOD;
        highp float crtHzCounter = floor(effectiveFrame / EFFECTIVE_FRAMES_PER_HZ);
        highp vec2 param = uv;
        highp float param_1 = crtRasterPos;
        highp float param_2 = crtHzCounter;
        highp float param_3 = EFFECTIVE_FRAMES_PER_HZ;
        highp vec3 _506 = getPixelFromSimulatedCRT(param, param_1, param_2, param_3);
        FragColor.x = _506.x;
        FragColor.y = _506.y;
        FragColor.z = _506.z;
    }
}

