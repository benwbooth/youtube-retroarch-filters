#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
};

uniform UBO global;

struct Push
{
    highp float GLOW_RADIUS;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 get_bloom(highp sampler2D src, highp vec2 tex, highp vec2 dxy)
{
    highp vec3 bloom = vec3(0.0);
    bloom += (texture(src, tex - (dxy * 4.0)).xyz * 0.001234402996487915515899658203125);
    bloom += (texture(src, tex - (dxy * 3.0)).xyz * 0.01430468820035457611083984375);
    bloom += (texture(src, tex - (dxy * 2.0)).xyz * 0.0823177993297576904296875);
    bloom += (texture(src, tex - dxy).xyz * 0.2352355420589447021484375);
    bloom += (texture(src, tex).xyz * 0.3338151276111602783203125);
    bloom += (texture(src, tex + dxy).xyz * 0.2352355420589447021484375);
    bloom += (texture(src, tex + (dxy * 2.0)).xyz * 0.0823177993297576904296875);
    bloom += (texture(src, tex + (dxy * 3.0)).xyz * 0.01430468820035457611083984375);
    bloom += (texture(src, tex + (dxy * 4.0)).xyz * 0.001234402996487915515899658203125);
    return bloom;
}

void main()
{
    highp vec2 dx = vec2(params.GLOW_RADIUS * global.SourceSize.z, 0.0);
    highp vec2 param = vTexCoord;
    highp vec2 param_1 = dx;
    highp vec3 bloom = get_bloom(Source, param, param_1);
    FragColor = vec4(bloom, 1.0);
}

