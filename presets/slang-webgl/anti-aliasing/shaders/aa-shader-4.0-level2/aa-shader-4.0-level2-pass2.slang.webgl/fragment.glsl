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
    highp float AAOFFSET2;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 texsize = params.SourceSize.xy;
    highp float dx = pow(texsize.x, -1.0) * params.AAOFFSET2;
    highp float dy = pow(texsize.y, -1.0) * params.AAOFFSET2;
    highp vec3 dt = vec3(1.0);
    highp vec2 UL = vTexCoord + vec2(-dx, -dy);
    highp vec2 UR = vTexCoord + vec2(dx, -dy);
    highp vec2 DL = vTexCoord + vec2(-dx, dy);
    highp vec2 DR = vTexCoord + vec2(dx, dy);
    highp vec3 c00 = texture(Source, UL).xyz;
    highp vec3 c20 = texture(Source, UR).xyz;
    highp vec3 c02 = texture(Source, DL).xyz;
    highp vec3 c22 = texture(Source, DR).xyz;
    highp float m1 = dot(abs(c00 - c22), dt) + 0.001000000047497451305389404296875;
    highp float m2 = dot(abs(c02 - c20), dt) + 0.001000000047497451305389404296875;
    FragColor = vec4((((c02 + c20) * m1) + ((c22 + c00) * m2)) / vec3(2.0 * (m1 + m2)), 1.0);
}

