#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    uint FrameCount;
};

uniform UBO global;

uniform highp sampler2D Source;
uniform highp sampler2D nestable;

in highp vec2 vTexCoord;
in highp float colorPhase;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 c = texture(Source, vTexCoord);
    highp vec2 pixmapCoord;
    pixmapCoord.x = ((c.x * 0.234375) + (c.y * 0.75)) + 0.0078125;
    pixmapCoord.y = 1.0 - (((floor(mod(colorPhase + 0.5, 12.0)) / 96.0) + (c.z * 0.875)) + 0.0052083334885537624359130859375);
    FragColor = vec4((texture(nestable, pixmapCoord).x * 1.3796312808990478515625) - 0.3587257564067840576171875);
}

