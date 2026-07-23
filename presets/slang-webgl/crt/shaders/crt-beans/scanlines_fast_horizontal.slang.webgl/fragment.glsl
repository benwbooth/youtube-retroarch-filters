#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO _205;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OutputSize;
    highp vec4 FinalViewportSize;
    highp float MaxSpotSize;
    highp float MinSpotSize;
    highp float OverscanHorizontal;
    highp float OverscanVertical;
    highp float OddFieldFirst;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
flat in highp float delta;
layout(location = 0) out highp vec4 FragColor;

highp vec3 spot_integral(highp vec3 sample_value, highp float x, highp float x0, highp float x1)
{
    highp vec3 w_rcp = vec3(1.0) / (vec3(params.MinSpotSize * params.MaxSpotSize) - (sqrt(sample_value) * ((params.MinSpotSize * params.MaxSpotSize) - params.MaxSpotSize)));
    highp vec3 u0 = clamp(w_rcp * (x - x0), vec3(-1.0), vec3(1.0));
    highp vec3 u1 = clamp(w_rcp * (x - x1), vec3(-1.0), vec3(1.0));
    return sample_value * ((((u0 * 3.1415927410125732421875) + sin(u0 * 3.1415927410125732421875)) - (u1 * 3.1415927410125732421875)) - sin(u1 * 3.1415927410125732421875));
}

void main()
{
    highp vec3 value = vec3(0.0);
    highp float start_x = params.SourceSize.z * (floor((vTexCoord.x * params.SourceSize.x) - (params.MaxSpotSize / delta)) + 0.5);
    highp float stop_x = params.SourceSize.z * (floor((vTexCoord.x * params.SourceSize.x) + (params.MaxSpotSize / delta)) + 1.0);
    highp float x = (vTexCoord.x * params.SourceSize.x) * delta;
    for (highp float sample_x = start_x; sample_x < stop_x; sample_x += params.SourceSize.z)
    {
        highp vec3 sample_value = textureLod(Source, vec2(sample_x, vTexCoord.y), 0.0).xyz;
        highp float x0 = delta * ((params.SourceSize.x * sample_x) - 0.5);
        highp float x1 = x0 + delta;
        highp vec3 param = sample_value;
        highp float param_1 = x;
        highp float param_2 = x0;
        highp float param_3 = x1;
        value += spot_integral(param, param_1, param_2, param_3);
    }
    value /= vec3(6.283185482025146484375);
    FragColor.x = value.x;
    FragColor.y = value.y;
    FragColor.z = value.z;
}

