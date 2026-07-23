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
    highp vec4 crt_interlaced_halation_refpassSize;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D crt_interlaced_halation_refpass;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec3 stretch;
in highp vec2 sinangle;
in highp vec2 cosangle;
in highp vec2 ilfac;
in highp vec2 one;
in highp float mod_factor;
layout(location = 0) out highp vec4 FragColor;
highp float CRTgamma;
highp float monitorgamma;
highp vec2 overscan;
highp vec2 aspect;
highp float d;
highp float R;
highp float cornersize;
highp float cornersmooth;

highp float intersect(highp vec2 xy, highp vec2 sinangle_1, highp vec2 cosangle_1)
{
    highp float A = dot(xy, xy) + (d * d);
    highp float B = 2.0 * ((R * (dot(xy, sinangle_1) - ((d * cosangle_1.x) * cosangle_1.y))) - (d * d));
    highp float C = (d * d) + ((((2.0 * R) * d) * cosangle_1.x) * cosangle_1.y);
    return ((-B) - sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
}

highp vec2 bkwtrans(highp vec2 xy, highp vec2 sinangle_1, highp vec2 cosangle_1)
{
    highp vec2 param = xy;
    highp vec2 param_1 = sinangle_1;
    highp vec2 param_2 = cosangle_1;
    highp float c = intersect(param, param_1, param_2);
    highp vec2 point = vec2(c) * xy;
    point -= (vec2(-R) * sinangle_1);
    point /= vec2(R);
    highp vec2 tang = sinangle_1 / cosangle_1;
    highp vec2 poc = point / cosangle_1;
    highp float A = dot(tang, tang) + 1.0;
    highp float B = (-2.0) * dot(poc, tang);
    highp float C = dot(poc, poc) - 1.0;
    highp float a = ((-B) + sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    highp vec2 uv = (point - (sinangle_1 * a)) / cosangle_1;
    highp float r = max(abs(R * acos(a)), 9.9999997473787516355514526367188e-06);
    return (uv * r) / vec2(sin(r / R));
}

highp vec4 scanlineWeights(highp float _distance, highp vec4 color)
{
    highp vec4 wid = vec4(0.300000011920928955078125) + (pow(color, vec4(3.0)) * 0.100000001490116119384765625);
    highp vec4 weights = vec4(_distance) / wid;
    return (exp((-weights) * weights) * 0.4000000059604644775390625) / wid;
}

void main()
{
    CRTgamma = 2.400000095367431640625;
    monitorgamma = 2.2000000476837158203125;
    overscan = vec2(1.0);
    aspect = vec2(1.0, 0.75);
    d = 2.0;
    R = 2.0;
    cornersize = 0.00999999977648258209228515625;
    cornersmooth = 800.0;
    highp vec2 cd = vTexCoord;
    cd = (((cd - vec2(0.5)) * aspect) * stretch.z) + stretch.xy;
    highp vec2 param = cd;
    highp vec2 param_1 = sinangle;
    highp vec2 param_2 = cosangle;
    highp vec2 xy = ((bkwtrans(param, param_1, param_2) / overscan) / aspect) + vec2(0.5);
    highp vec2 cd2 = xy;
    cd2 = ((cd2 - vec2(0.5)) * overscan) + vec2(0.5);
    cd2 = min(cd2, vec2(1.0) - cd2) * aspect;
    highp vec2 cdist = vec2(cornersize);
    cd2 = cdist - min(cd2, cdist);
    highp float dist = sqrt(dot(cd2, cd2));
    highp float cval = clamp((cdist.x - dist) * cornersmooth, 0.0, 1.0);
    highp vec2 xy2 = ((xy - vec2(0.5)) * vec2(1.0)) + vec2(0.5);
    highp float _311;
    if (ilfac.y > 1.5)
    {
        _311 = mod(vec2(float(params.FrameCount), float(params.FrameCount)).x, 2.0);
    }
    else
    {
        _311 = 0.0;
    }
    highp vec2 ilfloat = vec2(0.0, _311);
    highp vec2 ratio_scale = (((xy * params.SourceSize.xy) - vec2(0.5)) + ilfloat) / ilfac;
    highp vec2 uv_ratio = fract(ratio_scale);
    xy = (((floor(ratio_scale) * ilfac) + vec2(0.5)) - ilfloat) / params.SourceSize.xy;
    highp vec4 coeffs = vec4(1.0 + uv_ratio.x, uv_ratio.x, 1.0 - uv_ratio.x, 2.0 - uv_ratio.x) * 3.1415927410125732421875;
    coeffs = max(abs(coeffs), vec4(9.9999997473787516355514526367188e-06));
    coeffs = ((sin(coeffs) * 2.0) * sin(coeffs / vec4(2.0))) / (coeffs * coeffs);
    coeffs /= vec4(dot(coeffs, vec4(1.0)));
    highp vec4 col = clamp(mat4(vec4(pow(texture(crt_interlaced_halation_refpass, xy + vec2(-one.x, 0.0)), vec4(CRTgamma))), vec4(pow(texture(crt_interlaced_halation_refpass, xy), vec4(CRTgamma))), vec4(pow(texture(crt_interlaced_halation_refpass, xy + vec2(one.x, 0.0)), vec4(CRTgamma))), vec4(pow(texture(crt_interlaced_halation_refpass, xy + vec2(2.0 * one.x, 0.0)), vec4(CRTgamma)))) * coeffs, vec4(0.0), vec4(1.0));
    highp vec4 col2 = clamp(mat4(vec4(pow(texture(crt_interlaced_halation_refpass, xy + vec2(-one.x, one.y)), vec4(CRTgamma))), vec4(pow(texture(crt_interlaced_halation_refpass, xy + vec2(0.0, one.y)), vec4(CRTgamma))), vec4(pow(texture(crt_interlaced_halation_refpass, xy + one), vec4(CRTgamma))), vec4(pow(texture(crt_interlaced_halation_refpass, xy + vec2(2.0 * one.x, one.y)), vec4(CRTgamma)))) * coeffs, vec4(0.0), vec4(1.0));
    highp float param_3 = uv_ratio.y;
    highp vec4 param_4 = col;
    highp vec4 weights = scanlineWeights(param_3, param_4);
    highp float param_5 = 1.0 - uv_ratio.y;
    highp vec4 param_6 = col2;
    highp vec4 weights2 = scanlineWeights(param_5, param_6);
    highp vec3 mul_res = ((col * weights) + (col2 * weights2)).xyz;
    mul_res += (pow(texture(Source, xy2).xyz, vec3(monitorgamma)) * 0.100000001490116119384765625);
    mul_res *= vec3(cval);
    highp vec3 dotMaskWeights = mix(vec3(1.0), vec3(1.0), vec3(floor(mod(mod_factor, 2.0))));
    mul_res *= dotMaskWeights;
    mul_res = pow(mul_res, vec3(1.0 / monitorgamma));
    FragColor = vec4(mul_res, 1.0);
}

