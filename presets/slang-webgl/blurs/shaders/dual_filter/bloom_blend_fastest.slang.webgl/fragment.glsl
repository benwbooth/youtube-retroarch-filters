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
    highp vec4 Downsample1Size;
    highp vec4 Downsample2Size;
    highp vec4 UpsampleSize;
    highp float BLUR_RADIUS;
    highp float MIN_EXP_INTENSITY;
    highp float EYE_ADAPTION;
    highp float MIN_EXP;
    highp float MAX_EXP;
};

uniform Push param;

uniform highp sampler2D MovingAverage;
uniform highp sampler2D Downsample1;
uniform highp sampler2D Downsample2;
uniform highp sampler2D Upsample;
uniform highp sampler2D Input;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 upsample(highp sampler2D tex, highp vec2 coord, highp vec2 offset)
{
    highp vec3 _138 = ((((texture(tex, coord + vec2(0.0, (-offset.y) * 2.0)).xyz + ((texture(tex, coord + vec2(-offset.x, -offset.y)).xyz + texture(tex, coord + vec2(offset.x, -offset.y)).xyz) * 2.0)) + texture(tex, coord + vec2((-offset.x) * 2.0, 0.0)).xyz) + texture(tex, coord + vec2(offset.x * 2.0, 0.0)).xyz) + ((texture(tex, coord + vec2(-offset.x, offset.y)).xyz + texture(tex, coord + vec2(offset.x, offset.y)).xyz) * 2.0)) + texture(tex, coord + vec2(0.0, offset.y * 2.0)).xyz;
    return _138 / vec3(12.0);
}

highp float ambient_to_intensity(highp vec3 ambient, highp float min_exp_intensity, highp float max_exp_intensity, highp float min_exp, highp float max_exp)
{
    highp float exposure = dot(vec3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375), ambient);
    exposure = sqrt(exposure);
    return mix(min_exp_intensity, max_exp_intensity, smoothstep(min_exp, max_exp, exposure));
}

highp float tonemap(inout highp float x)
{
    x = clamp(x, 0.0, 16.0);
    x *= 0.2466450035572052001953125;
    if (x < 0.02683999948203563690185546875)
    {
        highp float y0 = exp(4.324532985687255859375 + (2.0 * log(x + 9.9999999392252902907785028219223e-09)));
        return y0 * 0.529110014438629150390625;
    }
    else
    {
        if (x < 0.14345200359821319580078125)
        {
            highp float x0 = x - 0.013419999741017818450927734375;
            highp float y0_1 = 4.054409027099609375 * x0;
            return y0_1 * 0.529110014438629150390625;
        }
        else
        {
            highp float x0_1 = 5.0 - x;
            highp float y0_2 = exp((-20.7409191131591796875) + (13.3694286346435546875 * log(x0_1 + 9.9999999392252902907785028219223e-09)));
            return (y0_2 * (-0.529110014438629150390625)) + 1.05822098255157470703125;
        }
    }
}

highp vec3 tonemap(highp vec3 x)
{
    highp float param_1 = x.x;
    highp float _210 = tonemap(param_1);
    highp float param_2 = x.y;
    highp float _214 = tonemap(param_2);
    highp float param_3 = x.z;
    highp float _219 = tonemap(param_3);
    return vec3(_210, _214, _219);
}

highp vec3 blend_screen(highp vec3 a, highp vec3 b)
{
    return vec3(1.0) - ((vec3(1.0) - a) * (vec3(1.0) - b));
}

void main()
{
    highp vec3 ambient = texture(MovingAverage, vec2(0.5)).xyz;
    highp vec2 param_1 = vTexCoord;
    highp vec2 param_2 = (param.Downsample1Size.zw * 0.5) * param.BLUR_RADIUS;
    highp vec2 param_3 = vTexCoord;
    highp vec2 param_4 = (param.Downsample2Size.zw * 0.5) * param.BLUR_RADIUS;
    highp vec2 param_5 = vTexCoord;
    highp vec2 param_6 = (param.UpsampleSize.zw * 0.5) * param.BLUR_RADIUS;
    highp vec3 bloom = ((upsample(Downsample1, param_1, param_2) * 3.0) + (upsample(Downsample2, param_3, param_4) * 1.0)) + (upsample(Upsample, param_5, param_6) * 3.0);
    highp vec3 param_7 = ambient;
    highp float param_8 = param.MIN_EXP_INTENSITY;
    highp float param_9 = param.MIN_EXP_INTENSITY * (1.0 - param.EYE_ADAPTION);
    highp float param_10 = param.MIN_EXP;
    highp float param_11 = param.MAX_EXP;
    highp vec3 param_12 = bloom * ambient_to_intensity(param_7, param_8, param_9, param_10, param_11);
    bloom = tonemap(param_12);
    highp vec2 sharp_coord = (floor(vTexCoord * param.InputSize.xy) + vec2(0.5)) * param.InputSize.zw;
    highp vec3 param_13 = bloom;
    highp vec3 param_14 = texture(Input, sharp_coord).xyz;
    FragColor = vec4(blend_screen(param_13, param_14), 1.0);
}

