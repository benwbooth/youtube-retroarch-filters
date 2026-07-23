#version 300 es
precision highp float;
precision highp int;



vec4 retrotubeUnpackUnorm4x8(uint value) {
  return vec4(
    float(value & 255u),
    float((value >> 8u) & 255u),
    float((value >> 16u) & 255u),
    float((value >> 24u) & 255u)) / 255.0;
}
struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
};

uniform UBO global;

uniform highp usampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 current = retrotubeUnpackUnorm4x8(texelFetch(Source, ivec2(vTexCoord * global.SourceSize.xy), 0).x);
    FragColor = current;
}

