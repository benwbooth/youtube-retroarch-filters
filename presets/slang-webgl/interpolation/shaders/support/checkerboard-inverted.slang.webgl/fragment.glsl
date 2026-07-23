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

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 pixel = floor(vTexCoord * params.SourceSize.xy);
    highp vec3 c = texture(Source, (pixel + vec2(0.5)) / params.SourceSize.xy).xyz;
    highp float flip = (pixel.x + pixel.y) * 0.5;
    flip -= floor(flip);
    if (flip > 0.25)
    {
        c = -c;
    }
    FragColor = vec4(c, 1.0);
}

