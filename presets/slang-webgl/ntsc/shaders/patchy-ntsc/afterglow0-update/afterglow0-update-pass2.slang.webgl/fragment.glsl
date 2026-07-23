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
    highp float PR_upd;
    highp float PG_upd;
    highp float PB_upd;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D AfterglowUpdFeedback;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 dx = vec2(params.OriginalSize.z, 0.0);
    highp vec2 dy = vec2(0.0, params.OriginalSize.w);
    highp vec3 color0 = texture(Source, vTexCoord).xyz;
    highp vec3 color1 = texture(Source, vTexCoord - dx).xyz;
    highp vec3 color2 = texture(Source, vTexCoord + dx).xyz;
    highp vec3 color3 = texture(Source, vTexCoord - dy).xyz;
    highp vec3 color4 = texture(Source, vTexCoord + dy).xyz;
    highp vec3 color = color0;
    highp vec3 accumulate = texture(AfterglowUpdFeedback, vTexCoord).xyz;
    highp float w = 1.0;
    if (((color0.x + color0.y) + color0.z) < 0.01960784383118152618408203125)
    {
        w = 0.0;
    }
    highp vec3 result = mix(max(mix(color, accumulate, vec3(0.4900000095367431640625) + vec3(params.PR_upd, params.PG_upd, params.PB_upd)) - vec3(0.0049019609577953815460205078125), vec3(0.0)), color, vec3(w));
    FragColor = vec4(result, w);
}

