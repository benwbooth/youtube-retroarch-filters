#version 300 es
precision highp float;
precision highp int;

struct UBO1
{
    highp mat4 MVP;
};

uniform UBO1 _140;

struct UBO
{
    highp vec4 SourceSize;
    highp float OUT_GAMMA;
    highp float BOOST;
};

uniform UBO global;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float sinc(highp float x)
{
    return sin(x) / x;
}

highp float kernel_(inout highp float x)
{
    x = max(abs(x) * 3.1415927410125732421875, 9.9999997473787516355514526367188e-05);
    highp float param = x;
    highp float param_1 = 0.5 * x;
    return sinc(param) * sinc(param_1);
}

void main()
{
    highp float u = (vTexCoord.x * global.SourceSize.x) - 0.5;
    highp float a = fract(u);
    highp vec2 tex = vec2((floor(u) + 0.5) * global.SourceSize.z, vTexCoord.y);
    highp float param = a + 1.0;
    highp float _81 = kernel_(param);
    highp float param_1 = a;
    highp float _97 = kernel_(param_1);
    highp float param_2 = a - 1.0;
    highp float _108 = kernel_(param_2);
    highp float param_3 = a - 2.0;
    highp float _121 = kernel_(param_3);
    highp vec3 color = (((textureLodOffset(Source, tex, 0.0, ivec2(-1, 0)).xyz * _81) + (textureLodOffset(Source, tex, 0.0, ivec2(0)).xyz * _97)) + (textureLodOffset(Source, tex, 0.0, ivec2(1, 0)).xyz * _108)) + (textureLodOffset(Source, tex, 0.0, ivec2(2, 0)).xyz * _121);
    FragColor = vec4(color, 1.0);
}

