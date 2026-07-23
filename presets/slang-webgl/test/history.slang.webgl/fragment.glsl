#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalHistorySize1;
    highp vec4 OriginalHistorySize3;
};

uniform UBO global;

uniform highp sampler2D Source;
uniform highp sampler2D OriginalHistory1;
uniform highp sampler2D OriginalHistory3;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 tex = floor(global.OriginalHistorySize1.xy * vTexCoord);
    tex = (tex + vec2(0.5)) * global.OriginalHistorySize1.zw;
    highp vec3 current = texture(Source, tex).xyz;
    highp vec3 prev = texture(OriginalHistory1, tex).xyz;
    highp vec3 prev2 = texture(OriginalHistory3, tex).xyz;
    FragColor = vec4(abs((current - prev) + prev2), 1.0);
}

