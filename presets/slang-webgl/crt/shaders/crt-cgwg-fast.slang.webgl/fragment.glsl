#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    highp float CRTCGWG_GAMMA;
};

uniform Push param;

uniform highp sampler2D Source;

in highp vec2 ratio_scale;
in highp vec2 c01;
in highp vec2 c11;
in highp vec2 c21;
in highp vec2 c31;
in highp vec2 c02;
in highp vec2 c12;
in highp vec2 c22;
in highp vec2 c32;
in highp float mod_factor;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

void main()
{
    highp vec2 uv_ratio = fract(ratio_scale);
    highp mat4x3 texes0 = mat4x3(vec3(texture(Source, c01).xyz), vec3(texture(Source, c11).xyz), vec3(texture(Source, c21).xyz), vec3(texture(Source, c31).xyz));
    highp mat4x3 texes1 = mat4x3(vec3(texture(Source, c02).xyz), vec3(texture(Source, c12).xyz), vec3(texture(Source, c22).xyz), vec3(texture(Source, c32).xyz));
    highp vec4 coeffs = vec4(1.0 + uv_ratio.x, uv_ratio.x, 1.0 - uv_ratio.x, 2.0 - uv_ratio.x) + vec4(0.004999999888241291046142578125);
    coeffs = (sin(coeffs * 3.1415927410125732421875) * sin(coeffs * 1.57079637050628662109375)) / (coeffs * coeffs);
    coeffs /= vec4(dot(coeffs, vec4(1.0)));
    highp vec3 weights = vec3(3.3299999237060546875 * uv_ratio.y, uv_ratio.y * 3.3299999237060546875, uv_ratio.y * 3.3299999237060546875);
    highp vec3 weights2 = vec3(((-3.3299999237060546875) * uv_ratio.y) + 3.3299999237060546875, (uv_ratio.y * (-3.3299999237060546875)) + 3.3299999237060546875, (uv_ratio.y * (-3.3299999237060546875)) + 3.3299999237060546875);
    highp vec3 col = clamp(texes0 * coeffs, vec3(0.0), vec3(1.0));
    highp vec3 col2 = clamp(texes1 * coeffs, vec3(0.0), vec3(1.0));
    highp vec3 wid = (pow(col, vec3(4.0)) * 2.0) + vec3(2.0);
    highp vec3 wid2 = (pow(col2, vec3(4.0)) * 2.0) + vec3(2.0);
    col = pow(col, vec3(param.CRTCGWG_GAMMA));
    col2 = pow(col2, vec3(param.CRTCGWG_GAMMA));
    highp vec3 sqrt1 = inversesqrt(wid * 0.5);
    highp vec3 sqrt2 = inversesqrt(wid2 * 0.5);
    highp vec3 pow_mul1 = weights * sqrt1;
    highp vec3 pow_mul2 = weights2 * sqrt2;
    highp vec3 div1 = (wid * 0.1319999992847442626953125) + vec3(0.3919999897480010986328125);
    highp vec3 div2 = (wid2 * 0.1319999992847442626953125) + vec3(0.3919999897480010986328125);
    highp vec3 pow1 = -pow(pow_mul1, wid);
    highp vec3 pow2 = -pow(pow_mul2, wid2);
    weights = exp(pow1) / div1;
    weights2 = exp(pow2) / div2;
    highp vec3 multi = (col * weights) + (col2 * weights2);
    highp vec3 mcol = mix(vec3(1.0, 0.699999988079071044921875, 1.0), vec3(0.699999988079071044921875, 1.0, 0.699999988079071044921875), vec3(floor(mod(mod_factor, 2.0))));
    FragColor = vec4(pow(mcol * multi, vec3(0.4545449912548065185546875)), 1.0);
}

