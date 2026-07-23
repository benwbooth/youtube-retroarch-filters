#version 300 es
precision highp float;
precision highp int;

struct ResType
{
    highp vec2 _m0;
    highp vec2 _m1;
};

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OutputSize;
};

uniform Push param;

uniform highp sampler2D Source;

in highp vec2 tx_coord;
in highp vec2 px_per_tx;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    ResType _15;
    _15._m0 = modf(tx_coord, _15._m1);
    highp vec2 period = _15._m1;
    highp vec2 phase = _15._m0;
    highp vec2 t = clamp(((phase - vec2(0.5)) * px_per_tx) + vec2(0.5), vec2(0.0), vec2(1.0));
    highp vec2 offset = (t * t) * (vec2(3.0) - (t * 2.0));
    highp vec3 res = texture(Source, ((period + vec2(0.5)) + offset) * param.SourceSize.zw).xyz;
    FragColor = vec4(sqrt(res), 1.0);
}

