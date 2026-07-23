#version 300 es
precision highp float;
precision highp int;

struct ResType
{
    highp float _m0;
    highp float _m1;
};

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 OutputSize;
    highp vec4 SourceSize;
    highp float MIN_THICK;
    highp float MAX_THICK;
    highp float V_SHARP;
    highp float H_SHARP;
    highp float SUBPX_POS;
    highp float THICK_FALLOFF;
};

uniform Push param;

uniform highp sampler2D Source;
uniform highp sampler2D Original;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    ResType _31;
    _31._m0 = modf((vTexCoord.x * param.SourceSize.x) - 0.5, _31._m1);
    highp float src_x_int = _31._m1;
    highp float src_x_fract = _31._m0;
    ResType _46;
    _46._m0 = modf((vTexCoord.y * param.SourceSize.y) - param.SUBPX_POS, _46._m1);
    highp float src_y_int = _46._m1;
    highp float src_y_fract = _46._m0 - 0.5;
    highp float s = sign(src_x_fract - 0.5);
    highp float o = (1.0 + s) * 0.5;
    highp float src_x = (src_x_int + o) - ((0.5 * s) * pow(2.0 * (o - (s * src_x_fract)), mix(1.0, 6.0, param.H_SHARP)));
    highp vec3 signal = texture(Source, vec2((src_x + 0.5) * param.SourceSize.z, (src_y_int + 0.5) * param.SourceSize.w)).xyz;
    highp float eff_v_sharp = 3.0 + ((50.0 * param.V_SHARP) * param.V_SHARP);
    highp vec3 radius = pow(mix(vec3(param.MIN_THICK), vec3(param.MAX_THICK), signal), vec3(param.THICK_FALLOFF)) * 0.5;
    highp vec3 _151 = signal * clamp(vec3(0.25) - ((vec3(src_y_fract * src_y_fract) - (radius * radius)) * eff_v_sharp), vec3(0.0), vec3(1.0));
    FragColor.x = _151.x;
    FragColor.y = _151.y;
    FragColor.z = _151.z;
}

