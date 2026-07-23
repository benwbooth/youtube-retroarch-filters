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
    highp float dx = params.SourceSize.z;
    highp float dy = params.SourceSize.w;
    highp vec4 c0 = texture(Source, vTexCoord);
    highp float t = texture(Source, vTexCoord + vec2(0.0, -dy)).w;
    highp float tl = texture(Source, vTexCoord + vec2(-dx, -dy)).w;
    highp float tr = texture(Source, vTexCoord + vec2(dx, -dy)).w;
    highp float l = texture(Source, vTexCoord + vec2(-dx, 0.0)).w;
    highp float r = texture(Source, vTexCoord + vec2(dx, 0.0)).w;
    highp float b = texture(Source, vTexCoord + vec2(0.0, dy)).w;
    highp float bl = texture(Source, vTexCoord + vec2(-dx, dy)).w;
    highp float br = texture(Source, vTexCoord + vec2(dx, dy)).w;
    highp float xgrad = (((((((-tl) + tr) - l) - l) + r) + r) - bl) + br;
    highp float ygrad = (((((((-tl) - t) - t) - tr) + bl) + b) + b) + br;
    FragColor = vec4(c0.x, c0.y, c0.z, 1.0 - clamp(sqrt((xgrad * xgrad) + (ygrad * ygrad)), 0.0, 1.0));
}

