#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp float SoloLines;
    highp float TestGrid;
    highp float IPD;
    highp float StereoSwitch;
    highp float FOV;
    highp float LensType;
    highp float K1;
    highp float K2;
    highp float K3;
    highp float K4;
    highp float P1;
    highp float P2;
    highp float P3;
    highp float ImageScale;
    highp float PerspectiveSwitch;
    highp float ChGreenK1;
    highp float ChGreenK2;
    highp float ChGreenK3;
    highp float ChGreenK4;
    highp float SoloGreen;
    highp float ChBlueK1;
    highp float ChBlueK2;
    highp float ChBlueK3;
    highp float ChBlueK4;
    highp float SoloBlue;
    highp float ChromaticAbrSwitch;
    highp float ChGreenOffsetL_x;
    highp float ChGreenOffsetL_y;
    highp float ChBlueOffsetL_x;
    highp float ChBlueOffsetL_y;
    highp float ChGreenOffsetR_x;
    highp float ChGreenOffsetR_y;
    highp float ChBlueOffsetR_x;
    highp float ChBlueOffsetR_y;
    highp float Strength;
    highp float Clamp;
    highp float Offset;
    highp float Preview;
    highp float Sharpen;
    highp float Nose;
    highp float Brightness;
    highp float Scale_x;
    highp float Scale_y;
    highp float imgzoom;
    highp float aspect_x;
    highp float aspect_y;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 texcoord;
int SoloLines;
bool TestGrid;
highp float IPD;
bool StereoSwitch;
int FOV;
int LensType;
highp vec4 K;
highp vec3 P;
highp float ImageScale;
bool PerspectiveSwitch;
highp vec4 ChGreenK;
bool SoloGreen;
highp vec4 ChBlueK;
bool SoloBlue;
bool ChromaticAbrSwitch;
highp vec2 ChGreenOffsetL;
highp vec2 ChBlueOffsetL;
highp vec2 ChGreenOffsetR;
highp vec2 ChBlueOffsetR;
highp float Strength;
highp float Clamp;
highp float Offset;
bool Preview;
bool Sharpen;
bool Nose;
highp float Brightness;
highp vec2 Scale;
highp float imgzoom;
highp vec2 img_ar;

highp vec2 StereoVision(highp vec2 Coordinates, highp float Center)
{
    highp vec2 StereoCoord = Coordinates;
    StereoCoord.x = 0.25 + (abs((StereoCoord.x * 2.0) - 1.0) * 0.5);
    StereoCoord.x -= mix(-0.25, 0.25, Center);
    highp float ScreenSide = step(0.5, Coordinates.x);
    StereoCoord.x *= ((ScreenSide * 2.0) - 1.0);
    StereoCoord.x += (1.0 - ScreenSide);
    return StereoCoord;
}

highp float kRadial(highp float R2, highp float K1, highp float K2, highp float K3, highp float K4)
{
    return (((1.0 + (K1 * R2)) + (K2 * pow(R2, 2.0))) + (K3 * pow(R2, 4.0))) + (K4 * pow(R2, 6.0));
}

highp float BorderMaskAA(highp vec2 Coordinates)
{
    highp vec2 RaidalCoord = abs((Coordinates * 2.0) - vec2(1.0));
    highp vec2 PixelSize = fwidth(RaidalCoord);
    highp vec2 Borders = smoothstep(vec2(1.0) - PixelSize, vec2(1.0) + PixelSize, RaidalCoord);
    return max(Borders.x, Borders.y);
}

highp vec2 InvStereoVision(highp vec2 Coordinates, int ScreenMask, highp float Center)
{
    highp vec2 stereoCoord = Coordinates;
    stereoCoord.x += ((Center * 0.5) * float(ScreenMask));
    return stereoCoord;
}

void main()
{
    SoloLines = int(global.SoloLines);
    TestGrid = global.TestGrid != 0.0;
    IPD = global.IPD;
    StereoSwitch = global.StereoSwitch != 0.0;
    FOV = int(global.FOV);
    LensType = int(global.LensType);
    K = vec4(global.K1, global.K2, global.K3, global.K4);
    P = vec3(global.P1, global.P2, global.P3);
    ImageScale = global.ImageScale;
    PerspectiveSwitch = global.PerspectiveSwitch != 0.0;
    ChGreenK = vec4(global.ChGreenK1, global.ChGreenK2, global.ChGreenK3, global.ChGreenK4);
    SoloGreen = global.SoloGreen != 0.0;
    ChBlueK = vec4(global.ChBlueK1, global.ChBlueK2, global.ChBlueK3, global.ChBlueK4);
    SoloBlue = global.SoloBlue != 0.0;
    ChromaticAbrSwitch = global.ChromaticAbrSwitch != 0.0;
    ChGreenOffsetL = vec2(global.ChGreenOffsetL_x, global.ChGreenOffsetL_y);
    ChBlueOffsetL = vec2(global.ChBlueOffsetL_x, global.ChBlueOffsetL_y);
    ChGreenOffsetR = vec2(global.ChGreenOffsetR_x, global.ChGreenOffsetR_y);
    ChBlueOffsetR = vec2(global.ChBlueOffsetR_x, global.ChBlueOffsetR_y);
    Strength = global.Strength;
    Clamp = global.Clamp;
    Offset = global.Offset;
    Preview = global.Preview != 0.0;
    Sharpen = global.Sharpen != 0.0;
    Nose = global.Nose != 0.0;
    Brightness = global.Brightness;
    Scale = vec2(global.Scale_x, global.Scale_y);
    imgzoom = global.imgzoom;
    img_ar = vec2(global.aspect_x, global.aspect_y);
    if (!ChromaticAbrSwitch)
    {
        FragColor = vec4(texture(Source, texcoord).xyz, 1.0);
        return;
    }
    highp float rAspect = params.OutputSize.x * params.OutputSize.w;
    highp float SideScreenSwitch = (step(0.5, texcoord.x) * 2.0) - 1.0;
    highp vec2 _386;
    if (StereoSwitch)
    {
        highp vec2 param = texcoord;
        highp float param_1 = IPD;
        _386 = StereoVision(param, param_1);
    }
    else
    {
        _386 = texcoord;
    }
    highp vec2 CenterCoord = _386;
    CenterCoord = (CenterCoord * 2.0) - vec2(1.0);
    CenterCoord.x *= rAspect;
    highp float Diagonal = rAspect;
    Diagonal *= (StereoSwitch ? 0.5 : 1.0);
    Diagonal = length(vec2(Diagonal, 1.0));
    CenterCoord /= vec2(Diagonal);
    highp float L = step(0.5, 1.0 - texcoord.x);
    highp float R = step(0.5, texcoord.x);
    highp vec2 CoordGreen = (ChGreenOffsetL * L) + (ChGreenOffsetR * R);
    CoordGreen.x *= (-1.0);
    CoordGreen = (CoordGreen * 0.00999999977648258209228515625) + CenterCoord;
    highp vec2 CoordBlue = (ChBlueOffsetL * L) + (ChBlueOffsetR * R);
    CoordBlue.x *= (-1.0);
    CoordBlue = (CoordBlue * 0.00999999977648258209228515625) + CenterCoord;
    highp float RadiusGreen = length(CoordGreen);
    highp float RadiusBlue = length(CoordBlue);
    highp float param_2 = RadiusGreen;
    highp float param_3 = ChGreenK.y;
    highp float param_4 = ChGreenK.z;
    highp float param_5 = ChGreenK.w;
    highp float param_6 = 0.0;
    highp float correctionGreenK = (1.0 + ChGreenK.x) * kRadial(param_2, param_3, param_4, param_5, param_6);
    highp float param_7 = RadiusBlue;
    highp float param_8 = ChBlueK.y;
    highp float param_9 = ChBlueK.z;
    highp float param_10 = ChBlueK.w;
    highp float param_11 = 0.0;
    highp float correctionBlueK = (1.0 + ChBlueK.x) * kRadial(param_7, param_8, param_9, param_10, param_11);
    CoordGreen *= correctionGreenK;
    CoordBlue *= correctionBlueK;
    CoordGreen *= Diagonal;
    CoordBlue *= Diagonal;
    CoordGreen.x /= rAspect;
    CoordBlue.x /= rAspect;
    CoordGreen = (CoordGreen * 0.5) + vec2(0.5);
    CoordBlue = (CoordBlue * 0.5) + vec2(0.5);
    highp float MaskBlue;
    highp float MaskGreen;
    if (StereoSwitch)
    {
        highp float CenterCut = 0.5 + ((0.5 - IPD) * SideScreenSwitch);
        highp vec2 MaskCoordBlue;
        MaskCoordBlue.x = (CoordBlue.x * 2.0) - CenterCut;
        MaskCoordBlue.y = CoordBlue.y;
        highp vec2 param_12 = MaskCoordBlue;
        MaskBlue = BorderMaskAA(param_12);
        highp vec2 MaskCoordGreen;
        MaskCoordGreen.x = (CoordGreen.x * 2.0) - CenterCut;
        MaskCoordGreen.y = CoordGreen.y;
        highp vec2 param_13 = MaskCoordGreen;
        MaskGreen = BorderMaskAA(param_13);
        highp vec2 param_14 = CoordGreen;
        int param_15 = int(SideScreenSwitch);
        highp float param_16 = IPD;
        CoordGreen = InvStereoVision(param_14, param_15, param_16);
        highp vec2 param_17 = CoordBlue;
        int param_18 = int(SideScreenSwitch);
        highp float param_19 = IPD;
        CoordBlue = InvStereoVision(param_17, param_18, param_19);
    }
    else
    {
        highp vec2 param_20 = CoordBlue;
        MaskBlue = BorderMaskAA(param_20);
        highp vec2 param_21 = CoordGreen;
        MaskGreen = BorderMaskAA(param_21);
    }
    highp vec3 Image;
    Image.x = texture(Source, texcoord).x;
    Image.y = mix(texture(Source, CoordGreen).y, 0.0, MaskGreen);
    Image.z = mix(texture(Source, CoordBlue).z, 0.0, MaskBlue);
    FragColor = vec4(Image, 1.0);
}

