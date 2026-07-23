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
    highp float diffusion;
    highp float out_gamma;
};

uniform Push params;

uniform highp sampler2D firstPass;
uniform highp sampler2D blurPass;
uniform highp sampler2D phosphorPass;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 scanlines = texture(firstPass, vTexCoord).xyz;
    highp vec3 blurH = texture(blurPass, vTexCoord).xyz;
    highp vec3 blurLines = (scanlines + blurH) / vec3(2.0);
    highp vec3 phosphors = texture(phosphorPass, vTexCoord).xyz;
    highp vec3 glow = (phosphors + blurH) / vec3(2.0);
    highp vec3 halation = mix(blurLines, phosphors, vec3(params.diffusion));
    halation = vec3(1.0) - ((vec3(1.0) - halation) * (vec3(1.0) - scanlines));
    FragColor = vec4(pow(halation, vec3(1.0 / params.out_gamma)), 1.0);
}

