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
    float eye_sep;
    float y_loc;
    float BOTH;
    float ana_zoom;
    float WIDTH;
    float HEIGHT;
    float warpX;
    float warpY;
    float pulfrich;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = ((((TexCoord - vec2(0.5)) * params.ana_zoom) + vec2(0.5)) * vec2(params.WIDTH, params.HEIGHT)) - vec2(params.BOTH, 0.0);
}

