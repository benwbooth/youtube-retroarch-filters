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
    highp float bgMode;
    highp float ledMode;
};

uniform Push params;

uniform highp sampler2D maximus_refpass;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 BColor = vec3(0.0);
    bool _22 = params.bgMode > 1.0;
    bool _31;
    if (!_22)
    {
        _31 = params.ledMode == 3.0;
    }
    else
    {
        _31 = _22;
    }
    if (_31)
    {
        for (highp float i = 0.0199999995529651641845703125; i <= 1.0; i += 0.0199999995529651641845703125)
        {
            BColor += texture(maximus_refpass, vec2(i, vTexCoord.y)).xyz;
        }
    }
    FragColor = vec4(BColor / vec3(50.0), 1.0);
}

