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
    highp float OriginalFPS;
    uint TotalSubFrames;
    highp float PHOSPHOR_MANTISSA_R;
    highp float PHOSPHOR_MANTISSA_G;
    highp float PHOSPHOR_MANTISSA_B;
    highp float PHOSPHOR_EXPONENT_R;
    highp float PHOSPHOR_EXPONENT_G;
    highp float PHOSPHOR_EXPONENT_B;
    highp float PHOSPHOR_HOLD_R;
    highp float PHOSPHOR_HOLD_G;
    highp float PHOSPHOR_HOLD_B;
};

uniform Push config;

uniform highp sampler2D Source;
uniform highp sampler2D Phosphor3Feedback;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 phosphor_inv_pow3(highp vec3 col, highp vec3 gamma, highp vec3 n)
{
    highp vec3 mask = step(vec3(1.1920928955078125e-07), col);
    highp vec3 safe = max(col, vec3(1.1920928955078125e-07));
    highp vec3 y = pow(pow(safe, vec3(-1.0) / n) + gamma, -n);
    return mask * min(y, col - vec3(1.1920928955078125e-07));
}

void main()
{
    highp vec2 Tex = vTexCoord;
    highp vec4 src = texture(Source, Tex);
    highp vec3 color = src.xyz;
    highp float alpha = src.w;
    highp vec3 n = vec3(1.0 / config.PHOSPHOR_HOLD_R, 1.0 / config.PHOSPHOR_HOLD_G, 1.0 / config.PHOSPHOR_HOLD_B);
    highp vec3 tau = vec3(config.PHOSPHOR_MANTISSA_R * pow(10.0, config.PHOSPHOR_EXPONENT_R), config.PHOSPHOR_MANTISSA_G * pow(10.0, config.PHOSPHOR_EXPONENT_G), config.PHOSPHOR_MANTISSA_B * pow(10.0, config.PHOSPHOR_EXPONENT_B));
    highp vec3 gamma_c = (pow(vec3(10.0), vec3(1.0) / n) - vec3(1.0)) / tau;
    highp float fps = max(config.OriginalFPS, 1.0);
    highp float subframes = max(float(config.TotalSubFrames), 1.0);
    highp vec3 gamma_frame = gamma_c / vec3(fps * subframes);
    highp vec3 color1 = texture(Phosphor3Feedback, Tex).xyz;
    highp vec3 param = color1;
    highp vec3 param_1 = gamma_frame;
    highp vec3 param_2 = n;
    color1 = phosphor_inv_pow3(param, param_1, param_2);
    color = max(color, color1);
    FragColor = vec4(color, alpha);
}

