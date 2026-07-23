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
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D COLOR_PALETTE;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 out_color = texture(Source, vTexCoord);
    highp vec2 palette_coordinate = vec2(0.5, (abs(1.0 - out_color.x) * 0.75) + 0.125);
    out_color = vec4(texture(COLOR_PALETTE, palette_coordinate).xyz, ceil(abs(1.0 - out_color.x)));
    FragColor = out_color;
}

