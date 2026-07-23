#version 300 es
precision highp float;
precision highp int;



uint retrotubePackUnorm4x8(vec4 value) {
  uvec4 bytes = uvec4(round(clamp(value, 0.0, 1.0) * 255.0));
  return bytes.x | (bytes.y << 8u) | (bytes.z << 16u) | (bytes.w << 24u);
}
struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out uint FragColor;

void main()
{
    highp vec3 current = texture(Source, vTexCoord).xyz;
    FragColor = retrotubePackUnorm4x8(vec4(current, 1.0) * 0.300000011920928955078125);
}

