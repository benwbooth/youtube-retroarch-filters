#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    float Protanopia;
    float Deuteranopia;
    float Tritanopia;
    float D_factor;
    float D_contrast;
    float D_brightness;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
mat3 RGBtoLMS;
mat3 LMStoRGB;

void main()
{
    RGBtoLMS = mat3(vec3(17.8824005126953125, 43.516101837158203125, 4.11929988861083984375), vec3(3.455699920654296875, 27.155399322509765625, 3.8671000003814697265625), vec3(0.02996000088751316070556640625, 0.18431000411510467529296875, 1.46700000762939453125));
    LMStoRGB = mat3(vec3(0.08089999854564666748046875, -0.13050000369548797607421875, 0.116700001060962677001953125), vec3(-0.010200000368058681488037109375, 0.0540000014007091522216796875, -0.11360000073909759521484375), vec3(-0.0003000000142492353916168212890625, -0.0041000000201165676116943359375, 0.693499982357025146484375));
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

