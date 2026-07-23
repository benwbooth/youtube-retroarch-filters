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
    highp float TILE_FORMAT;
    highp float TILE_DEPTH;
    highp float TILE_SIZE;
    highp float COLOR_BOOST;
    highp float OVERSCAN;
    highp float InputGamma;
    highp float OutputGamma;
};

uniform Push param;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float fade(inout highp float size)
{
    size = clamp(size, -param.TILE_DEPTH, 1.0);
    size = 1.0 - (((size * size) * size) * mix(size * size, 1.0, param.TILE_FORMAT));
    return size * size;
}

void main()
{
    highp vec2 pos = fract(vTexCoord * param.SourceSize.xy) - vec2(0.5);
    highp vec2 dir = sign(pos);
    highp vec2 g1 = dir * vec2(param.SourceSize.z, 0.0);
    highp vec2 g2 = dir * vec2(0.0, param.SourceSize.w);
    highp vec3 A = pow(texture(Source, vTexCoord).xyz, vec3(param.InputGamma, param.InputGamma, param.InputGamma));
    highp vec3 B = pow(texture(Source, vTexCoord + g1).xyz, vec3(param.InputGamma, param.InputGamma, param.InputGamma));
    highp vec3 C = pow(texture(Source, vTexCoord + g2).xyz, vec3(param.InputGamma, param.InputGamma, param.InputGamma));
    highp vec3 D = pow(texture(Source, (vTexCoord + g1) + g2).xyz, vec3(param.InputGamma, param.InputGamma, param.InputGamma));
    highp vec2 dx = vec2(pos.x, 1.0 - pos.x) / vec2(param.TILE_SIZE);
    highp vec2 dy = vec2(pos.y, 1.0 - pos.y) / vec2(param.TILE_SIZE);
    highp float param_1 = dx.x;
    highp float _175 = fade(param_1);
    highp float param_2 = dx.y;
    highp float _179 = fade(param_2);
    highp vec2 wx = vec2(_175, _179);
    highp float param_3 = dy.x;
    highp float _185 = fade(param_3);
    highp float param_4 = dy.y;
    highp float _189 = fade(param_4);
    highp vec2 wy = vec2(_185, _189);
    highp vec3 color = (((A * wx.x) + (B * wx.y)) * wy.x) + (((C * wx.x) + (D * wx.y)) * wy.y);
    color *= param.COLOR_BOOST;
    FragColor = vec4(pow(color, vec3(1.0 / param.OutputGamma, 1.0 / param.OutputGamma, 1.0 / param.OutputGamma)), 1.0);
}

