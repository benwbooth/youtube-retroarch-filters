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
    float flip_eye_toggle;
    float green;
    float blue;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float oscillator;
bool flip_eye;

void main()
{
    flip_eye = params.flip_eye_toggle != 0.0;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    oscillator = mod(float(params.FrameCount), 2.0);
    float _58;
    if (flip_eye)
    {
        _58 = oscillator;
    }
    else
    {
        _58 = 1.0 - oscillator;
    }
    oscillator = _58;
}

