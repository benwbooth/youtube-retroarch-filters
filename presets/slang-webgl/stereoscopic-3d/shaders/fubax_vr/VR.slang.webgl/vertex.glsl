#version 300 es

struct UBO
{
    mat4 MVP;
    float SoloLines;
    float TestGrid;
    float IPD;
    float StereoSwitch;
    float FOV;
    float LensType;
    float K1;
    float K2;
    float K3;
    float K4;
    float P1;
    float P2;
    float P3;
    float ImageScale;
    float PerspectiveSwitch;
    float ChGreenK1;
    float ChGreenK2;
    float ChGreenK3;
    float ChGreenK4;
    float SoloGreen;
    float ChBlueK1;
    float ChBlueK2;
    float ChBlueK3;
    float ChBlueK4;
    float SoloBlue;
    float ChromaticAbrSwitch;
    float ChGreenOffsetL_x;
    float ChGreenOffsetL_y;
    float ChBlueOffsetL_x;
    float ChBlueOffsetL_y;
    float ChGreenOffsetR_x;
    float ChGreenOffsetR_y;
    float ChBlueOffsetR_x;
    float ChBlueOffsetR_y;
    float Strength;
    float Clamp;
    float Offset;
    float Preview;
    float Sharpen;
    float Nose;
    float Brightness;
    float Scale_x;
    float Scale_y;
    float imgzoom;
    float aspect_x;
    float aspect_y;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 texcoord;
layout(location = 1) in vec2 TexCoord;
int SoloLines;
bool TestGrid;
float IPD;
bool StereoSwitch;
int FOV;
int LensType;
vec4 K;
vec3 P;
float ImageScale;
bool PerspectiveSwitch;
vec4 ChGreenK;
bool SoloGreen;
vec4 ChBlueK;
bool SoloBlue;
bool ChromaticAbrSwitch;
vec2 ChGreenOffsetL;
vec2 ChBlueOffsetL;
vec2 ChGreenOffsetR;
vec2 ChBlueOffsetR;
float Strength;
float Clamp;
float Offset;
bool Preview;
bool Sharpen;
bool Nose;
float Brightness;
vec2 Scale;
float imgzoom;
vec2 img_ar;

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
    gl_Position = global.MVP * Position;
    texcoord = TexCoord * 1.000010013580322265625;
}

