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
    highp float Hsharpness;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 Color = vec3(0.0);
    highp float count = (-0.004999999888241291046142578125) / params.Hsharpness;
    highp float limit = 0.004999999888241291046142578125 / params.Hsharpness;
    highp float countAdd = 0.001000000047497451305389404296875 / params.Hsharpness;
    if (params.Hsharpness < 20.0)
    {
        for (highp float i = count; i < limit; i += countAdd)
        {
            Color += texture(Source, vec2(vTexCoord.x + i, vTexCoord.y)).xyz;
        }
        Color /= vec3(10.0);
    }
    else
    {
        Color = texture(Source, vTexCoord).xyz;
    }
    FragColor = vec4(Color, 1.0);
}

