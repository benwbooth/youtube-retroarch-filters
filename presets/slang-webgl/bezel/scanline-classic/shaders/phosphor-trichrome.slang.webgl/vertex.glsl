#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    float OriginalFPS;
    uint TotalSubFrames;
    float PHOSPHOR_MANTISSA_R;
    float PHOSPHOR_MANTISSA_G;
    float PHOSPHOR_MANTISSA_B;
    float PHOSPHOR_EXPONENT_R;
    float PHOSPHOR_EXPONENT_G;
    float PHOSPHOR_EXPONENT_B;
    float PHOSPHOR_HOLD_R;
    float PHOSPHOR_HOLD_G;
    float PHOSPHOR_HOLD_B;
};

uniform Push config;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

