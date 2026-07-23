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
    highp float DEFLICKER_EMPHASIS;
};

uniform Push registers;

uniform highp sampler2D Source;
uniform highp sampler2D OriginalHistory1;
uniform highp sampler2D OriginalHistory2;
uniform highp sampler2D OriginalHistory3;
uniform highp sampler2D OriginalHistory4;
uniform highp sampler2D OriginalHistory5;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float is_equal(highp vec3 x, highp vec3 y)
{
    highp vec3 result = vec3(1.0) - abs(sign(x - y));
    return min(min(result.x, result.y), result.z);
}

highp float is_approx_equal(highp vec3 x, highp vec3 y)
{
    highp vec3 result = vec3(1.0) - step(vec3(9.9999999747524270787835121154785e-07 + registers.DEFLICKER_EMPHASIS), abs(x - y));
    return min(min(result.x, result.y), result.z);
}

void main()
{
    highp vec3 colour0 = texture(Source, vTexCoord).xyz;
    highp vec3 colour1 = texture(OriginalHistory1, vTexCoord).xyz;
    highp vec3 colour2 = texture(OriginalHistory2, vTexCoord).xyz;
    highp vec3 colour3 = texture(OriginalHistory3, vTexCoord).xyz;
    highp vec3 colour4 = texture(OriginalHistory4, vTexCoord).xyz;
    highp vec3 colour5 = texture(OriginalHistory5, vTexCoord).xyz;
    highp vec3 param = colour0;
    highp vec3 param_1 = colour3;
    highp vec3 param_2 = colour0;
    highp vec3 param_3 = colour5;
    highp vec3 param_4 = colour1;
    highp vec3 param_5 = colour2;
    highp vec3 param_6 = colour1;
    highp vec3 param_7 = colour4;
    highp vec3 param_8 = colour2;
    highp vec3 param_9 = colour3;
    highp vec3 param_10 = colour2;
    highp vec3 param_11 = colour5;
    highp vec3 param_12 = colour0;
    highp vec3 param_13 = colour2;
    highp vec3 param_14 = colour2;
    highp vec3 param_15 = colour4;
    highp vec3 param_16 = colour1;
    highp vec3 param_17 = colour3;
    highp vec3 param_18 = colour3;
    highp vec3 param_19 = colour5;
    highp float doMix = ((((((1.0 - is_equal(param, param_1)) * (1.0 - is_equal(param_2, param_3))) * (1.0 - is_equal(param_4, param_5))) * (1.0 - is_equal(param_6, param_7))) * (1.0 - is_equal(param_8, param_9))) * (1.0 - is_equal(param_10, param_11))) * min((is_approx_equal(param_12, param_13) * is_approx_equal(param_14, param_15)) + (is_approx_equal(param_16, param_17) * is_approx_equal(param_18, param_19)), 1.0);
    colour0 = mix(colour0, colour1, vec3(doMix * 0.5));
    FragColor = vec4(colour0, 1.0);
}

