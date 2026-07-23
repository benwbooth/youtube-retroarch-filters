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
    highp vec3 c = texture(Source, vTexCoord).xyz;
    FragColor = vec4(((0.2125999927520751953125 * c.x) + (0.715200006961822509765625 * c.y)) + (0.072200000286102294921875 * c.z), 0.0, 0.0, 0.0);
}

