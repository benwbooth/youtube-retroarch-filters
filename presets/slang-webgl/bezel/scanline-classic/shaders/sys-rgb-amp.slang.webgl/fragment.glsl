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
    highp float SYS_BIAS_R;
    highp float SYS_BIAS_G;
    highp float SYS_BIAS_B;
    highp float SYS_GAIN_R;
    highp float SYS_GAIN_G;
    highp float SYS_GAIN_B;
};

uniform Push config;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
in highp vec3 gain;
in highp vec3 bias;

void main()
{
    highp vec3 color = texture(Source, vTexCoord).xyz;
    if (false)
    {
        FragColor = vec4(color, 1.0);
        return;
    }
    color = gain * (color + bias);
    FragColor = vec4(color, 1.0);
}

