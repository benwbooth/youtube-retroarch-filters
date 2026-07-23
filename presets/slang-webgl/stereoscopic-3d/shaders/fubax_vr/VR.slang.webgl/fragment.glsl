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
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 texcoord;
layout(location = 0) out highp vec4 FragColor;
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

highp float Orthographic(highp float rFOV, highp float R)
{
    return tan(asin(sin(rFOV * 0.5) * R)) / (tan(rFOV * 0.5) * R);
}

highp float Equisolid(highp float rFOV, highp float R)
{
    return tan(asin(sin(rFOV * 0.25) * R) * 2.0) / (tan(rFOV * 0.5) * R);
}

highp float Equidistant(highp float rFOV, highp float R)
{
    return tan((R * rFOV) * 0.5) / (tan(rFOV * 0.5) * R);
}

highp float Stereographic(highp float rFOV, highp float R)
{
    return tan(atan(tan(rFOV * 0.25) * R) * 2.0) / (tan(rFOV * 0.5) * R);
}

highp float kRadial(highp float R2, highp float K1, highp float K2, highp float K3, highp float K4)
{
    return (((1.0 + (K1 * R2)) + (K2 * pow(R2, 2.0))) + (K3 * pow(R2, 4.0))) + (K4 * pow(R2, 6.0));
}

highp vec2 pTangental(highp vec2 Coord, highp float R2, highp float P1, highp float P2, highp float P3, highp float P4)
{
    return vec2(((P1 * (R2 + (pow(Coord.x, 2.0) * 2.0))) + (((2.0 * P2) * Coord.x) * Coord.y)) * ((1.0 + (P3 * R2)) + (P4 * pow(R2, 2.0))), ((P2 * (R2 + (pow(Coord.y, 2.0) * 2.0))) + (((2.0 * P1) * Coord.x) * Coord.y)) * ((1.0 + (P3 * R2)) + (P4 * pow(R2, 2.0))));
}

highp vec3 tv(highp vec3 Input)
{
    return (Input * 0.8588235378265380859375) + vec3(0.062745101749897003173828125);
}

highp vec3 Grid(highp vec2 Coordinates, highp float AspectRatio)
{
    bool RadialPattern = SoloLines == 3;
    highp vec2 GridCoord = Coordinates;
    GridCoord.y -= 0.5;
    GridCoord.y /= AspectRatio;
    GridCoord.y += 0.5;
    highp vec2 CrossUV = GridCoord;
    highp vec2 _301;
    if (RadialPattern)
    {
        _301 = vec2(length(GridCoord - vec2(0.5)) * 1.618000030517578125);
    }
    else
    {
        _301 = GridCoord;
    }
    GridCoord = _301;
    GridCoord = abs((fract(GridCoord * 31.0) * 2.0) - vec2(1.0)) * 1.25;
    highp vec2 PixelSize = fwidth(GridCoord);
    GridCoord = smoothstep(vec2(1.0) - PixelSize, vec2(1.0) + PixelSize, GridCoord);
    highp vec3 gridColor;
    switch (SoloLines)
    {
        case 1:
        {
            gridColor = vec3(GridCoord.y);
            break;
        }
        case 2:
        {
            gridColor = vec3(GridCoord.x);
            break;
        }
        default:
        {
            gridColor = vec3(max(GridCoord.x, GridCoord.y));
            break;
        }
    }
    CrossUV = vec2(1.0) - abs((CrossUV * 2.0) - vec2(1.0));
    CrossUV *= 1.00403225421905517578125;
    PixelSize = fwidth(CrossUV);
    CrossUV = smoothstep(vec2(1.0) - PixelSize, vec2(1.0) + PixelSize, CrossUV);
    highp float CrossMask = max(CrossUV.y, CrossUV.x);
    bvec3 _391 = bvec3(RadialPattern);
    gridColor = mix(gridColor, vec3(_391.x ? vec3(1.0).x : vec3(1.0, 1.0, 0.0).x, _391.y ? vec3(1.0).y : vec3(1.0, 1.0, 0.0).y, _391.z ? vec3(1.0).z : vec3(1.0, 1.0, 0.0).z), vec3(CrossMask));
    if (SoloGreen)
    {
        gridColor.z = 0.0;
    }
    if (SoloBlue)
    {
        gridColor.y = 0.0;
    }
    highp vec3 param = gridColor;
    return tv(param);
}

highp float BorderMaskAA(highp vec2 Coordinates)
{
    highp vec2 RaidalCoord = abs((Coordinates * 2.0) - vec2(1.0));
    highp vec2 PixelSize = fwidth(RaidalCoord);
    highp vec2 Borders = smoothstep(vec2(1.0) - PixelSize, vec2(1.0) + PixelSize, RaidalCoord);
    return max(Borders.x, Borders.y);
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
    highp float rAspect = params.OutputSize.x * params.OutputSize.w;
    highp vec2 _626;
    if (StereoSwitch)
    {
        highp vec2 param = texcoord;
        highp float param_1 = IPD;
        _626 = StereoVision(param, param_1);
    }
    else
    {
        _626 = texcoord;
    }
    highp vec2 UvCoord = _626;
    highp float StereoMask = (step(0.5, texcoord.x) * 2.0) - 1.0;
    if (PerspectiveSwitch)
    {
        UvCoord = (UvCoord * 2.0) - vec2(1.0);
        UvCoord.x *= rAspect;
        highp vec2 StereoCoord = UvCoord;
        if (FOV != int(0u))
        {
            highp float radFOV = radians(float(FOV));
            highp float Radius = length(UvCoord);
            switch (LensType)
            {
                case 0:
                {
                    highp float param_2 = radFOV;
                    highp float param_3 = Radius;
                    UvCoord *= Orthographic(param_2, param_3);
                    break;
                }
                case 1:
                {
                    highp float param_4 = radFOV;
                    highp float param_5 = Radius;
                    UvCoord *= Equisolid(param_4, param_5);
                    break;
                }
                case 2:
                {
                    highp float param_6 = radFOV;
                    highp float param_7 = Radius;
                    UvCoord *= Equidistant(param_6, param_7);
                    break;
                }
                case 3:
                {
                    highp float param_8 = radFOV;
                    highp float param_9 = Radius;
                    UvCoord *= Stereographic(param_8, param_9);
                    break;
                }
            }
        }
        highp float Diagonal = rAspect;
        Diagonal *= (StereoSwitch ? 0.5 : 1.0);
        Diagonal = length(vec2(Diagonal, 1.0));
        highp float InvDiagonal2 = 1.0 / pow(Diagonal, 2.0);
        StereoCoord /= vec2(Diagonal);
        highp float Radius2 = dot(StereoCoord, StereoCoord);
        highp float param_10 = Radius2;
        highp float param_11 = K.x;
        highp float param_12 = K.y;
        highp float param_13 = K.z;
        highp float param_14 = K.w;
        highp float correctionK = kRadial(param_10, param_11, param_12, param_13, param_14);
        highp float SideScreenSwitch = StereoSwitch ? StereoMask : 1.0;
        highp vec2 param_15 = StereoCoord;
        highp float param_16 = Radius2;
        highp float param_17 = P.x * SideScreenSwitch;
        highp float param_18 = P.y;
        highp float param_19 = P.z;
        highp float param_20 = 0.0;
        highp vec2 correctionP = pTangental(param_15, param_16, param_17, param_18, param_19, param_20);
        highp vec2 _770;
        if (TestGrid)
        {
            _770 = vec2(1.0);
        }
        else
        {
            highp float param_21 = InvDiagonal2;
            highp float param_22 = K.x;
            highp float param_23 = K.y;
            highp float param_24 = K.z;
            highp float param_25 = K.w;
            _770 = vec2(kRadial(param_21, param_22, param_23, param_24, param_25));
        }
        UvCoord /= _770;
        UvCoord = (UvCoord * correctionK) + correctionP;
        highp vec2 _800;
        if (TestGrid)
        {
            _800 = vec2(1.0);
        }
        else
        {
            _800 = vec2(ImageScale);
        }
        UvCoord /= _800;
        UvCoord.x /= rAspect;
        UvCoord = (UvCoord * 0.5) + vec2(0.5);
    }
    if (TestGrid)
    {
        highp vec2 param_26 = UvCoord;
        highp float param_27 = rAspect;
        FragColor = vec4(Grid(param_26, param_27), 1.0);
        return;
    }
    highp vec2 corrected_size = (params.SourceSize.xy * vec2(img_ar.x / img_ar.y, 1.0)) * vec2(params.SourceSize.y / params.SourceSize.x, 1.0);
    highp float full_scale = params.OutputSize.y / params.SourceSize.y;
    highp vec2 scale = (params.OutputSize.xy / corrected_size) / vec2(full_scale);
    highp vec2 middle = vec2(0.499989986419677734375);
    highp vec2 diff = UvCoord - middle;
    highp vec2 screen_coord = middle + (diff * scale);
    UvCoord = ((screen_coord - vec2(0.5)) * imgzoom) + vec2(0.5);
    highp vec2 param_28 = UvCoord;
    highp vec3 Image = mix(texture(Source, UvCoord).xyz, vec3(0.0), vec3(BorderMaskAA(param_28)));
    FragColor = vec4(Image, 1.0);
}

