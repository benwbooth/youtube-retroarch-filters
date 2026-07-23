#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO _36;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

void main()
{
    highp vec3 _21 = texture(Source, vTexCoord).xyz;
    FragColor.x = _21.x;
    FragColor.y = _21.y;
    FragColor.z = _21.z;
}

