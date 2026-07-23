#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OutputSize;
    float REFLECT_GLARE_ENABLE;
    float REFLECT_ENABLE;
    float REFLECT_INTENSITY;
    float REFLECT_SPREAD;
    float REFLECT_BIAS;
    float REFLECT_WARM;
    float GLARE_ENABLE;
    float GLARE_INTENSITY;
    float GLARE_SIZE;
    float GLARE_DITHER;
    float LIGHT_X;
    float LIGHT_Y;
    float LIGHT_RANGE;
    float ACCEL_ENABLE;
    float ACCEL_RELATIVE;
    float ACCEL_SENSITIVITY;
};

uniform Push param;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 light_pos;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    light_pos = vec2(param.LIGHT_X, param.LIGHT_Y);
}

