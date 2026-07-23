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
    highp vec4 InputSize;
    uint FrameCount;
    highp float MIN_EXP_INTENSITY;
    highp float EYE_ADAPTION;
    highp float MIN_EXP;
    highp float MAX_EXP;
    highp float SCALE_EMPH;
    highp float SCALE_SPREAD;
    highp float DEBUG_EXPOSURE_GRAPH;
};

uniform Push param;

uniform highp sampler2D Scale1;
uniform highp sampler2D Scale2;
uniform highp sampler2D Scale3;
uniform highp sampler2D Scale4;
uniform highp sampler2D Scale5;
uniform highp sampler2D Scale6;
uniform highp sampler2D MovingAverage;
uniform highp sampler2D Input;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float scale_gauss(highp float x)
{
    highp float dx = x - param.SCALE_EMPH;
    return exp(((-dx) * dx) / ((2.0 * param.SCALE_SPREAD) * param.SCALE_SPREAD));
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
    highp float _104 = tonemap(param_1);
    highp float param_2 = x.y;
    highp float _109 = tonemap(param_2);
    highp float param_3 = x.z;
    highp float _114 = tonemap(param_3);
    return vec3(_104, _109, _114);
}

highp vec3 blend_screen(highp vec3 a, highp vec3 b)
{
    return vec3(1.0) - ((vec3(1.0) - a) * (vec3(1.0) - b));
}

void main()
{
    highp float param_1 = 0.0;
    highp float w1 = scale_gauss(param_1);
    highp float param_2 = 1.0;
    highp float w2 = scale_gauss(param_2);
    highp float param_3 = 2.0;
    highp float w3 = scale_gauss(param_3);
    highp float param_4 = 3.0;
    highp float w4 = scale_gauss(param_4);
    highp float param_5 = 4.0;
    highp float w5 = scale_gauss(param_5);
    highp float param_6 = 5.0;
    highp float w6 = scale_gauss(param_6);
    highp vec3 bloom = (((((texture(Scale1, vTexCoord).xyz * w1) + (texture(Scale2, vTexCoord).xyz * w2)) + (texture(Scale3, vTexCoord).xyz * w3)) + (texture(Scale4, vTexCoord).xyz * w4)) + (texture(Scale5, vTexCoord).xyz * w5)) + ((texture(Scale6, vTexCoord).xyz * w6) / vec3(((((w1 + w2) + w3) + w4) + w5) + w6));
    highp vec3 ambient = texture(MovingAverage, vec2(0.5)).xyz;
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
    if (param.DEBUG_EXPOSURE_GRAPH > 0.5)
    {
        highp float exposure = sqrt(dot(vec3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375), ambient));
        highp vec3 param_15 = ambient;
        highp float param_16 = param.MIN_EXP_INTENSITY;
        highp float param_17 = param.MIN_EXP_INTENSITY * (1.0 - param.EYE_ADAPTION);
        highp float param_18 = param.MIN_EXP;
        highp float param_19 = param.MAX_EXP;
        highp float mapped_exp = ambient_to_intensity(param_15, param_16, param_17, param_18, param_19);
        highp float graph_x = vTexCoord.x * vTexCoord.x;
        highp float graph_y = mix(param.MIN_EXP_INTENSITY, param.MIN_EXP_INTENSITY * (1.0 - param.EYE_ADAPTION), smoothstep(param.MIN_EXP, param.MAX_EXP, sqrt(graph_x)));
        if (abs((1.0 - vTexCoord.y) - graph_y) < 0.00999999977648258209228515625)
        {
            FragColor = vec4(0.0, 0.0, 1.0, 1.0);
        }
        highp float dx = vTexCoord.x - exposure;
        highp float dy = (1.0 - vTexCoord.y) - mapped_exp;
        if (sqrt((dx * dx) + (dy * dy)) < 0.0199999995529651641845703125)
        {
            FragColor = vec4(0.20000000298023223876953125, 0.20000000298023223876953125, 1.0, 1.0);
        }
    }
}

