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
    highp float SHARPEN;
    highp float CONTR;
    highp float DETAILS;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp vec2 g10;
highp vec2 g01;
highp vec2 g12;
highp vec2 g21;

void main()
{
    g10 = vec2(0.33329999446868896484375, -1.0) * params.SourceSize.zw;
    g01 = vec2(-1.0, -0.33329999446868896484375) * params.SourceSize.zw;
    g12 = vec2(-0.33329999446868896484375, 1.0) * params.SourceSize.zw;
    g21 = vec2(1.0, 0.33329999446868896484375) * params.SourceSize.zw;
    highp vec3 c10 = texture(Source, vTexCoord + g10).xyz;
    highp vec3 c01 = texture(Source, vTexCoord + g01).xyz;
    highp vec3 c21 = texture(Source, vTexCoord + g21).xyz;
    highp vec3 c12 = texture(Source, vTexCoord + g12).xyz;
    highp vec3 c11 = texture(Source, vTexCoord).xyz;
    highp vec3 b11 = (((c10 + c01) + c12) + c21) * 0.25;
    highp float contrast = max(max(c11.x, c11.y), c11.z);
    contrast = mix(2.0 * params.CONTR, params.CONTR, contrast);
    highp vec3 mn1 = min(min(c10, c01), min(c12, c21));
    mn1 = min(mn1, c11 * (1.0 - contrast));
    highp vec3 mx1 = max(max(c10, c01), max(c12, c21));
    mx1 = max(mx1, c11 * (1.0 + contrast));
    highp vec3 dif = pow((mx1 - mn1) + vec3(9.9999997473787516355514526367188e-05), vec3(0.75));
    highp vec3 sharpen = mix(vec3(params.SHARPEN * params.DETAILS), vec3(params.SHARPEN), dif);
    c11 = clamp(mix(c11, b11, -sharpen), mn1, mx1);
    FragColor = vec4(c11, 1.0);
}

