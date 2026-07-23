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
    uint FrameCount;
    highp float ambient_bright;
    highp float point_bright;
    highp float point_light_x;
    highp float point_light_y;
    highp float light_tilt;
    highp float tilt_mult_x;
    highp float tilt_mult_y;
    highp float green_bias;
    highp float focus;
    highp float schmutz;
    highp float car_mode;
    highp float fr_dummy1;
    highp float fr_dummy2;
    highp float tilt_correction_x;
    highp float tilt_correction_y;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D dirt;

in highp vec2 vTexCoord;
in highp vec2 lightCoord;
layout(location = 0) out highp vec4 FragColor;

highp float gaussianFalloff(highp vec2 uv, highp vec2 lightPos, highp float sigma)
{
    highp float aspect_ratio = params.SourceSize.x * params.SourceSize.w;
    highp vec2 d = (uv - lightPos) * vec2(aspect_ratio, 1.0);
    highp float r2 = dot(d, d);
    return exp((-r2) / ((2.0 * (1.0 - sigma)) * (1.0 - sigma)));
}

highp float computeIllumination(highp vec2 uv, highp float ambient_light, highp float point_light_intensity, highp vec2 point_light_pos, highp float sigma)
{
    highp vec2 param = uv;
    highp vec2 param_1 = point_light_pos;
    highp float param_2 = sigma;
    highp float point = gaussianFalloff(param, param_1, param_2);
    highp float L = max(ambient_light, 0.0) + (point_light_intensity * point);
    L = clamp(L, 0.0, 1.0);
    return L;
}

highp vec3 applyLCDToneResponse(inout highp vec3 color, highp float L)
{
    highp float black_floor = 0.3499999940395355224609375 * pow(L, 1.5);
    color = max(color, vec3(black_floor));
    highp float gamma = 1.0 - (0.60000002384185791015625 * pow(L, 1.2000000476837158203125));
    gamma = max(gamma, 0.4000000059604644775390625);
    color = pow(color, vec3(gamma));
    return clamp(color, vec3(0.0), vec3(1.0));
}

highp vec3 applyChannelBias(highp vec3 color, highp float L)
{
    highp float bias_strength = (params.green_bias * 5.0) * pow(L, 1.5);
    highp vec3 bias = vec3(1.0 - (0.0500000007450580596923828125 * L), 1.0, 1.0 - (0.07999999821186065673828125 * L));
    return color * mix(vec3(1.0), bias, vec3(bias_strength));
}

highp vec3 simulateReflectiveLCD(highp vec3 color_linear, highp vec2 uv, highp float ambient_light, highp float point_light_intensity, highp vec2 point_light_pos, highp float sigma)
{
    highp vec2 param = uv;
    highp float param_1 = ambient_light;
    highp float param_2 = point_light_intensity;
    highp vec2 param_3 = point_light_pos;
    highp float param_4 = sigma;
    highp float L = computeIllumination(param, param_1, param_2, param_3, param_4);
    highp vec3 c = color_linear;
    highp vec3 param_5 = c;
    highp float param_6 = L;
    highp vec3 _182 = applyLCDToneResponse(param_5, param_6);
    c = _182;
    highp vec3 param_7 = c;
    highp float param_8 = L;
    c = applyChannelBias(param_7, param_8);
    return c;
}

void main()
{
    highp float lightTime = float(params.FrameCount) * 0.0035000001080334186553955078125;
    highp float lightFreq = 0.0500000007450580596923828125;
    highp float lightPhase = lightTime + ((1.0 - (vTexCoord.y + vTexCoord.x)) * lightFreq);
    highp float streetlights = abs((fract(lightPhase) * 2.0) - 1.0);
    streetlights -= 0.5;
    streetlights = clamp(streetlights, params.ambient_bright, 1.0);
    highp float _235;
    if (params.car_mode > 0.5)
    {
        _235 = streetlights;
    }
    else
    {
        _235 = params.ambient_bright;
    }
    highp float ambLight = _235;
    highp vec3 color = pow(texture(Source, vTexCoord).xyz, vec3(2.2000000476837158203125));
    highp vec3 inverse_color = vec3(1.0) - color;
    highp vec3 param = color;
    highp vec2 param_1 = vTexCoord;
    highp float param_2 = ambLight;
    highp float param_3 = params.point_bright;
    highp vec2 param_4 = lightCoord;
    highp float param_5 = params.focus;
    color = simulateReflectiveLCD(param, param_1, param_2, param_3, param_4, param_5);
    color = pow(color, vec3(0.4545454680919647216796875));
    highp float luma = dot(color, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    highp vec3 black = pow(color, vec3(1.0 / ambLight));
    color = mix(black, color, vec3((ambLight + params.point_bright) / 2.0));
    highp vec2 param_6 = vTexCoord;
    highp float param_7 = params.ambient_bright;
    highp float param_8 = params.point_bright;
    highp vec2 param_9 = lightCoord;
    highp float param_10 = params.focus;
    highp float focal_light = computeIllumination(param_6, param_7, param_8, param_9, param_10);
    highp vec2 param_11 = vTexCoord;
    highp float param_12 = params.ambient_bright;
    highp float param_13 = params.point_bright;
    highp vec2 param_14 = lightCoord;
    highp float param_15 = params.focus / 1.25;
    highp float inverse_light = computeIllumination(param_11, param_12, param_13, param_14, param_15);
    color = mix(black, mix(inverse_color * luma, color, vec3(focal_light)), vec3(inverse_light));
    highp vec4 dirty_glass = texture(dirt, vTexCoord);
    color = mix(color, dirty_glass.xyz, vec3((dirty_glass.w * params.schmutz) * clamp(ambLight + focal_light, 0.0, 1.0)));
    FragColor = vec4(color, 1.0);
}

