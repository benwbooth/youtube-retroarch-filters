#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 FinalViewportSize;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    highp float C_STR;
    highp float Rx;
    highp float Ry;
    highp float Gx;
    highp float Gy;
    highp float Bx;
    highp float By;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 dx = vec2(params.SourceSize.z, 0.0);
    highp vec2 dy = vec2(0.0, params.SourceSize.w);
    highp vec2 pos = vTexCoord;
    highp vec3 res0 = texture(Source, pos).xyz;
    highp float resr = texture(Source, (pos + (dx * params.Rx)) + (dy * params.Ry)).x;
    highp float resg = texture(Source, (pos + (dx * params.Gx)) + (dy * params.Gy)).y;
    highp float resb = texture(Source, (pos + (dx * params.Bx)) + (dy * params.By)).z;
    highp vec3 res = vec3((res0.x * (1.0 - params.C_STR)) + (resr * params.C_STR), (res0.y * (1.0 - params.C_STR)) + (resg * params.C_STR), (res0.z * (1.0 - params.C_STR)) + (resb * params.C_STR));
    FragColor.x = res.x;
    FragColor.y = res.y;
    FragColor.z = res.z;
}

