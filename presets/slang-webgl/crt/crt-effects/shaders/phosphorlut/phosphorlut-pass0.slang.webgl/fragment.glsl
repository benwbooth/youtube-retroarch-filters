#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float PHOSPHOR_SCALE_X;
    highp float PHOSPHOR_SCALE_Y;
    highp float phosphor_layout;
};

uniform Push params;

uniform highp sampler2D firstPass;
uniform highp sampler2D shadow;
uniform highp sampler2D aperture;
uniform highp sampler2D slot;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 screen = vec4(texture(firstPass, vTexCoord).xyz, 1.0);
    highp vec2 LUTeffectiveCoord = vec2(fract((vTexCoord.x * params.SourceSize.x) / params.PHOSPHOR_SCALE_X), fract((vTexCoord.y * params.SourceSize.y) / params.PHOSPHOR_SCALE_Y));
    highp vec4 phosphor_grid;
    if (params.phosphor_layout == 1.0)
    {
        phosphor_grid = vec4(texture(shadow, LUTeffectiveCoord).xyz, 1.0);
    }
    if (params.phosphor_layout == 2.0)
    {
        phosphor_grid = vec4(texture(aperture, LUTeffectiveCoord).xyz, 1.0);
    }
    if (params.phosphor_layout == 3.0)
    {
        phosphor_grid = vec4(texture(slot, LUTeffectiveCoord).xyz, 1.0);
    }
    FragColor = screen * phosphor_grid;
}

