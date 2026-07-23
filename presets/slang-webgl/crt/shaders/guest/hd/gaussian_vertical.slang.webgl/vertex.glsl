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
    float SIZEV;
    float SIGMA_V;
    float FINE_GLOW;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
float FINE_GLOW;

void main()
{
    float _23;
    if (params.FINE_GLOW > 0.5)
    {
        _23 = params.FINE_GLOW;
    }
    else
    {
        _23 = mix(0.75, 0.5, -params.FINE_GLOW);
    }
    FINE_GLOW = _23;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

