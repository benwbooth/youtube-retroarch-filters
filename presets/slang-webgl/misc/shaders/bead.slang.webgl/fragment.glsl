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
    highp float BEAD_HIGH;
    highp float BEAD_LOW;
    highp float scale_factor;
    highp float BEAD_SHARP;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 pixel_no;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
int scale_factor;

highp float dist(highp vec2 coord, highp vec2 source)
{
    highp vec2 delta = coord - source;
    return sqrt(dot(delta, delta));
}

highp float rolloff(highp float len)
{
    return exp((-params.BEAD_SHARP) * len);
}

highp vec3 lookup(highp vec2 pixel_no_1, highp vec3 color)
{
    highp vec2 param = fract(pixel_no_1);
    highp vec2 param_1 = vec2(0.5);
    highp float delta = dist(param, param_1);
    bool _71 = delta > params.BEAD_LOW;
    bool _79;
    if (_71)
    {
        _79 = delta < params.BEAD_HIGH;
    }
    else
    {
        _79 = _71;
    }
    if (_79)
    {
        return color;
    }
    else
    {
        if (delta >= params.BEAD_HIGH)
        {
            highp float param_2 = delta - params.BEAD_HIGH;
            return color * rolloff(param_2);
        }
        else
        {
            if (delta <= params.BEAD_LOW)
            {
                highp float param_3 = params.BEAD_LOW - delta;
                return color * rolloff(param_3);
            }
            else
            {
                return vec3(0.0);
            }
        }
    }
}

void main()
{
    scale_factor = int(params.scale_factor);
    highp vec2 param = pixel_no;
    highp vec3 param_1 = texelFetch(Source, ivec2(vTexCoord * params.SourceSize.xy), 0).xyz;
    highp vec3 mid_color = lookup(param, param_1);
    FragColor = vec4(mid_color, 1.0);
}

