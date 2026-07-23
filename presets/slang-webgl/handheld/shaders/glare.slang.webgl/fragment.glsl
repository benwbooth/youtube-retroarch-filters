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
    highp vec4 OutputSize;
    highp float REFLECT_GLARE_ENABLE;
    highp float REFLECT_ENABLE;
    highp float REFLECT_INTENSITY;
    highp float REFLECT_SPREAD;
    highp float REFLECT_BIAS;
    highp float REFLECT_WARM;
    highp float GLARE_ENABLE;
    highp float GLARE_INTENSITY;
    highp float GLARE_SIZE;
    highp float GLARE_DITHER;
    highp float LIGHT_X;
    highp float LIGHT_Y;
    highp float LIGHT_RANGE;
    highp float ACCEL_ENABLE;
    highp float ACCEL_RELATIVE;
    highp float ACCEL_SENSITIVITY;
};

uniform Push param;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec2 light_pos;
layout(location = 0) out highp vec4 FragColor;

highp float hash(highp vec2 p)
{
    highp vec3 p3 = fract(p.xyx * 0.103100001811981201171875);
    p3 += vec3(dot(p3, p3.yzx + vec3(33.3300018310546875)));
    return fract((p3.x + p3.y) * p3.z);
}

highp vec3 triangularDither(highp vec2 p)
{
    highp vec2 param_1 = p + vec2(17.0, 3.0);
    highp vec2 param_2 = p + vec2(29.0, 11.0);
    highp vec2 param_3 = p + vec2(43.0, 19.0);
    highp vec3 a = vec3(hash(param_1), hash(param_2), hash(param_3));
    highp vec2 param_4 = p + vec2(59.0, 23.0);
    highp vec2 param_5 = p + vec2(71.0, 31.0);
    highp vec2 param_6 = p + vec2(83.0, 37.0);
    highp vec3 b = vec3(hash(param_4), hash(param_5), hash(param_6));
    return a - b;
}

void main()
{
    highp vec3 color = texture(Source, vTexCoord).xyz;
    if (param.REFLECT_GLARE_ENABLE > 0.5)
    {
        highp float aspect_ratio = param.OutputSize.x / param.OutputSize.y;
        highp vec2 to_light = (vTexCoord - light_pos) * vec2(aspect_ratio, 1.0);
        highp float dist_sq = dot(to_light, to_light);
        if (param.REFLECT_ENABLE > 0.5)
        {
            highp float spread_sq = param.REFLECT_SPREAD * param.REFLECT_SPREAD;
            highp float reflect_strength = exp((-dist_sq) / (2.0 * spread_sq));
            reflect_strength = (reflect_strength * param.REFLECT_INTENSITY) + param.REFLECT_BIAS;
            highp vec3 reflect_color = mix(vec3(1.0), vec3(1.0, 0.949999988079071044921875, 0.85000002384185791015625), vec3(param.REFLECT_WARM));
            color += (reflect_color * reflect_strength);
        }
        bool _195 = param.GLARE_ENABLE > 0.5;
        bool _203;
        if (_195)
        {
            _203 = param.GLARE_INTENSITY > 0.001000000047497451305389404296875;
        }
        else
        {
            _203 = _195;
        }
        if (_203)
        {
            highp float size_sq = param.GLARE_SIZE * param.GLARE_SIZE;
            highp float glare_strength = exp((-dist_sq) / (2.0 * size_sq)) * param.GLARE_INTENSITY;
            color = mix(color, vec3(1.0), vec3(clamp(glare_strength, 0.0, 0.85000002384185791015625)));
        }
        highp vec2 param_1 = gl_FragCoord.xy;
        color += (triangularDither(param_1) * (param.GLARE_DITHER / 255.0));
    }
    FragColor = vec4(color, 1.0);
}

