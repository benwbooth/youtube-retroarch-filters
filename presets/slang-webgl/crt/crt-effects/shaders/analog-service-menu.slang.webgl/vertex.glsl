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
    float scurveStrengthY;
    float inflectionY;
    float pinPhaseStrengthX;
    float pinPhaseStrengthY;
    float pinCushionStrengthX;
    float pinCushionStrengthY;
    float vAngleStrengthX;
    float vAngleStrengthY;
    float vCenter;
    float hCenter;
    float hSize;
    float vSize;
    float scurveStrengthX;
    float inflectionX;
    float dummy1;
    float dummy2;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
vec2 vAngleStrength;
vec2 pinPhaseStrength;
vec2 pinCushionStrength;

void main()
{
    vAngleStrength = vec2(params.vAngleStrengthX, params.vAngleStrengthY);
    pinPhaseStrength = vec2(params.pinPhaseStrengthX, params.pinPhaseStrengthY);
    pinCushionStrength = vec2(params.pinCushionStrengthX, params.pinCushionStrengthY);
    gl_Position = global.MVP * Position;
    vTexCoord = ((TexCoord - vec2(0.5)) / vec2(params.hSize, params.vSize)) + vec2(0.5);
    vTexCoord += vec2(-params.hCenter, params.vCenter);
}

