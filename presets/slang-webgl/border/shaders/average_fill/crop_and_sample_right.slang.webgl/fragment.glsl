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
    highp vec4 InputSize;
    uint Rotation;
    highp float SAMPLE_SIZE;
    highp float OS_CROP_TOP;
    highp float OS_CROP_BOTTOM;
    highp float OS_CROP_LEFT;
    highp float OS_CROP_RIGHT;
};

uniform Push param;

uniform highp sampler2D Input;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

void main()
{
    FragColor = vec4(texture(Input, vTexCoord).xyz, 1.0);
}

