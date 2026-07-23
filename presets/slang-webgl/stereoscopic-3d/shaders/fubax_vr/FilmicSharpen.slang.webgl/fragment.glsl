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

highp float Luma(highp vec3 Input)
{
    return dot(Input, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
}

highp float Overlay(highp float LayerA, highp float LayerB)
{
    highp float MinA = min(LayerA, 0.5);
    highp float MinB = min(LayerB, 0.5);
    highp float MaxA = max(LayerA, 0.5);
    highp float MaxB = max(LayerB, 0.5);
    return (2.0 * ((((MinA * MinB) + MaxA) + MaxB) - (MaxA * MaxB))) - 1.5;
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
    highp vec2 UvCoord = texcoord;
    if (!Sharpen)
    {
        FragColor = vec4(texture(Source, UvCoord).xyz, 1.0);
        return;
    }
    highp vec2 Pixel = (texcoord * params.OutputSize.xy) * Offset;
    highp vec3 ImgSource = texture(Source, UvCoord).xyz;
    highp vec2 NorSouWesEst[4] = vec2[](vec2(UvCoord.x, UvCoord.y + Pixel.y), vec2(UvCoord.x, UvCoord.y - Pixel.y), vec2(UvCoord.x + Pixel.x, UvCoord.y), vec2(UvCoord.x - Pixel.x, UvCoord.y));
    highp float HighPass = 0.0;
    for (int i = 0; i < 4; i++)
    {
        highp vec3 param = texture(Source, NorSouWesEst[i]).xyz;
        HighPass += Luma(param);
    }
    highp vec3 param_1 = ImgSource;
    HighPass = 0.5 - (0.5 * ((HighPass * 0.25) - Luma(param_1)));
    HighPass = mix(0.5, HighPass, Strength * 0.00999999977648258209228515625);
    highp float _383;
    if (Clamp != 1.0)
    {
        _383 = max(min(HighPass, Clamp), 1.0 - Clamp);
    }
    else
    {
        _383 = HighPass;
    }
    HighPass = _383;
    highp float param_2 = ImgSource.x;
    highp float param_3 = HighPass;
    highp float param_4 = ImgSource.y;
    highp float param_5 = HighPass;
    highp float param_6 = ImgSource.z;
    highp float param_7 = HighPass;
    highp vec3 Sharpen_1 = vec3(Overlay(param_2, param_3), Overlay(param_4, param_5), Overlay(param_6, param_7));
    highp vec3 _417;
    if (Preview)
    {
        _417 = vec3(HighPass);
    }
    else
    {
        _417 = Sharpen_1;
    }
    FragColor.x = _417.x;
    FragColor.y = _417.y;
    FragColor.z = _417.z;
    FragColor.w = 1.0;
}

