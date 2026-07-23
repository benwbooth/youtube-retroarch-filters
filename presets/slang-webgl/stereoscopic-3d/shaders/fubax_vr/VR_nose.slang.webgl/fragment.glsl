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
uniform highp sampler2D noseTex;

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

highp vec3 yuv(highp vec3 rgbImage)
{
    return rgbImage * mat3(vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875), vec3(-0.099909998476505279541015625, -0.3360899984836578369140625, 0.43599998950958251953125), vec3(0.6150000095367431640625, -0.558610022068023681640625, -0.0563899986445903778076171875));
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
    if (!Nose)
    {
        FragColor = vec4(texture(Source, UvCoord).xyz, 1.0);
        return;
    }
    highp vec2 StereoCoord = texcoord;
    StereoCoord.x = 1.0 - (abs((StereoCoord.x * 2.0) - 1.0) / Scale.x);
    StereoCoord.y = 1.0 - ((1.0 - StereoCoord.y) / Scale.y);
    highp vec3 Display = texture(Source, texcoord).xyz;
    highp vec4 NoseTexture = texture(noseTex, StereoCoord);
    highp vec3 param = NoseTexture.xyz;
    highp vec4 _305 = NoseTexture;
    highp vec3 _307 = _305.xyz * mix(smoothstep(0.0, 1.0, yuv(param).x), 1.0, Brightness);
    NoseTexture.x = _307.x;
    NoseTexture.y = _307.y;
    NoseTexture.z = _307.z;
    highp vec3 _322 = mix(Display, NoseTexture.xyz, vec3(NoseTexture.w));
    FragColor.x = _322.x;
    FragColor.y = _322.y;
    FragColor.z = _322.z;
    FragColor.w = 1.0;
}

