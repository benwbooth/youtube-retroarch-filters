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
    highp float scanlines;
    highp float scandark;
    highp float deconverge;
    highp float pincushion;
    highp float hertzroll;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 ColorConvolution(highp vec2 UV, highp vec2 InverseRes)
{
    highp vec3 InPixel = texture(Source, UV).xyz;
    highp float RedValue = dot(InPixel, vec3(1.0, 0.0, 0.0));
    highp float GrnValue = dot(InPixel, vec3(0.0, 1.0, 0.0));
    highp float BluValue = dot(InPixel, vec3(0.0, 0.0, 1.0));
    highp vec3 OutColor = vec3(RedValue, GrnValue, BluValue);
    OutColor = (OutColor * vec3(0.949999988079071044921875)) + vec3(0.0);
    highp float Luma = dot(OutColor, vec3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
    highp vec3 Chroma = OutColor - vec3(Luma);
    OutColor = (Chroma * 1.39999997615814208984375) + vec3(Luma);
    return vec4(OutColor, 1.0);
}

highp vec4 Deconverge(highp vec2 UV)
{
    highp vec2 InverseRes = vec2(1.0) / params.SourceSize.xy;
    highp vec2 InverseSrcRes = vec2(1.0) / params.OriginalSize.xy;
    highp vec3 CoordX = vec3(1.0) * UV.x;
    highp vec3 CoordY = vec3(1.0) * UV.y;
    CoordX += ((vec3(-0.4000000059604644775390625, 0.0, 0.20000000298023223876953125) * InverseRes.x) - vec3(0.0));
    CoordY += ((vec3(0.0, -0.4000000059604644775390625, 0.20000000298023223876953125) * InverseRes.y) - vec3(0.0));
    highp vec2 param = vec2(CoordX.x, CoordY.x);
    highp vec2 param_1 = InverseSrcRes;
    highp float RedValue = ColorConvolution(param, param_1).x;
    highp vec2 param_2 = vec2(CoordX.y, CoordY.y);
    highp vec2 param_3 = InverseSrcRes;
    highp float GrnValue = ColorConvolution(param_2, param_3).y;
    highp vec2 param_4 = vec2(CoordX.z, CoordY.z);
    highp vec2 param_5 = InverseSrcRes;
    highp float BluValue = ColorConvolution(param_4, param_5).z;
    if (params.deconverge > 0.5)
    {
        return vec4(RedValue, GrnValue, BluValue, 1.0);
    }
    else
    {
        return texture(Source, UV);
    }
}

highp vec4 ScanlinePincushion(highp vec2 UV)
{
    highp vec2 param = UV;
    highp vec4 InTexel = Deconverge(param);
    highp vec2 PinUnitCoord = (UV * vec2(2.0)) - vec2(1.0);
    highp float PincushionR2 = pow(length(PinUnitCoord), 2.0);
    highp vec2 PincushionCurve = (PinUnitCoord * 0.014999999664723873138427734375) * PincushionR2;
    highp vec2 BaseCoord = UV;
    highp vec2 ScanCoord = UV;
    BaseCoord *= vec2(0.9969999790191650390625);
    BaseCoord += vec2(0.00150000001303851604461669921875);
    BaseCoord += PincushionCurve;
    ScanCoord *= vec2(0.9969999790191650390625);
    ScanCoord += vec2(0.00150000001303851604461669921875);
    ScanCoord += PincushionCurve;
    highp vec2 CurveClipUnitCoord = (UV * vec2(2.0)) - vec2(1.0);
    highp float CurvatureClipR2 = pow(length(CurveClipUnitCoord), 2.0);
    highp vec2 CurvatureClipCurve = (CurveClipUnitCoord * 0.014999999664723873138427734375) * CurvatureClipR2;
    highp vec2 ScreenClipCoord = UV;
    ScreenClipCoord -= vec2(0.5);
    ScreenClipCoord *= vec2(0.9969999790191650390625);
    ScreenClipCoord += vec2(0.5);
    ScreenClipCoord += CurvatureClipCurve;
    if (params.pincushion > 0.5)
    {
        if (BaseCoord.x < 0.0)
        {
            return vec4(0.0, 0.0, 0.0, 1.0);
        }
        if (BaseCoord.y < 0.0)
        {
            return vec4(0.0, 0.0, 0.0, 1.0);
        }
        if (BaseCoord.x > 1.0)
        {
            return vec4(0.0, 0.0, 0.0, 1.0);
        }
        if (BaseCoord.y > 1.0)
        {
            return vec4(0.0, 0.0, 0.0, 1.0);
        }
    }
    highp float InnerSine = (ScanCoord.y * params.OriginalSize.y) * 1.0;
    highp float ScanBrightMod = sin((InnerSine * 3.1415927410125732421875) + (0.0 * params.OriginalSize.y));
    highp float ScanBrightness = mix(1.0, ((pow(ScanBrightMod * ScanBrightMod, 1.0) * 1.0) + 1.0) * 0.5, params.scandark);
    highp vec3 ScanlineTexel = InTexel.xyz * ScanBrightness;
    ScanlineTexel = vec3(0.0500000007450580596923828125) + (vec3(0.949999988079071044921875) * ScanlineTexel);
    if (params.scanlines > 0.5)
    {
        return vec4(ScanlineTexel, 1.0);
    }
    else
    {
        return InTexel;
    }
}

highp vec4 SixtyHertz(highp vec2 UV)
{
    highp vec2 param = UV;
    highp vec4 InPixel = ScanlinePincushion(param);
    highp float Milliseconds = float(params.FrameCount) * 15.0;
    highp float TimeStep = fract(Milliseconds * 0.0005002501420676708221435546875);
    highp float BarPosition = 1.0 - (fract(UV.y + TimeStep) * 0.100000001490116119384765625);
    highp vec4 OutPixel = InPixel * BarPosition;
    if (params.hertzroll > 0.5)
    {
        return OutPixel;
    }
    else
    {
        return InPixel;
    }
}

void main()
{
    highp vec2 param = vTexCoord;
    highp vec4 OutPixel = SixtyHertz(param);
    FragColor = OutPixel;
}

