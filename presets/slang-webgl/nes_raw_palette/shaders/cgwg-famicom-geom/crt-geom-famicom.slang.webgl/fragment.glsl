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
    uint FrameCount;
    highp float CURVATURE_toggle;
    highp float CRTgamma;
    highp float overscan_x;
    highp float overscan_y;
    highp float distance_cgwg;
    highp float radius;
    highp float tiltangle_x;
    highp float tiltangle_y;
    highp float cornersize;
    highp float cornersmooth;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec3 stretch;
in highp vec2 texCoord;
layout(location = 0) out highp vec4 FragColor;
highp float d;
highp float R;
highp vec2 sinangle;
highp vec2 cosangle;

highp float intersect(highp vec2 xy)
{
    highp float A = dot(xy, xy) + (d * d);
    highp float B = 2.0 * ((R * (dot(xy, sinangle) - ((d * cosangle.x) * cosangle.y))) - (d * d));
    highp float C = (d * d) + ((((2.0 * R) * d) * cosangle.x) * cosangle.y);
    return ((-B) - sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
}

highp vec2 bkwtrans(highp vec2 xy)
{
    highp vec2 param = xy;
    highp float c = intersect(param);
    highp vec2 point = vec2(c) * xy;
    point -= (vec2(-R) * sinangle);
    point /= vec2(R);
    highp vec2 tang = sinangle / cosangle;
    highp vec2 poc = point / cosangle;
    highp float A = dot(tang, tang) + 1.0;
    highp float B = (-2.0) * dot(poc, tang);
    highp float C = dot(poc, poc) - 1.0;
    highp float a = ((-B) + sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    highp vec2 uv = (point - (sinangle * a)) / cosangle;
    highp float r = max(abs(R * acos(a)), 9.9999997473787516355514526367188e-06);
    return (uv * r) / vec2(sin(r / R));
}

highp vec2 transform(inout highp vec2 coord)
{
    coord = (((coord - vec2(0.5)) * vec2(1.0, 0.75)) * stretch.z) + stretch.xy;
    highp vec2 param = coord;
    return ((bkwtrans(param) / vec2(params.overscan_x, params.overscan_y)) / vec2(1.0, 0.75)) + vec2(0.5);
}

highp float corner(inout highp vec2 coord)
{
    coord = ((coord - vec2(0.5)) * vec2(params.overscan_x, params.overscan_y)) + vec2(0.5);
    coord = min(coord, vec2(1.0) - coord) * vec2(1.0, 0.75);
    highp vec2 cdist = vec2(params.cornersize);
    coord = cdist - min(coord, cdist);
    highp float dist = sqrt(dot(coord, coord));
    return clamp((cdist.x - dist) * params.cornersmooth, 0.0, 1.0);
}

highp vec4 scanlineWeights(highp float dist, highp vec4 color)
{
    highp vec4 wid = vec4(2.0) + (pow(color, vec4(4.0)) * 2.0);
    highp vec4 weights = vec4(dist / 0.300000011920928955078125);
    return (exp(-pow(weights * inversesqrt(wid * 0.5), wid)) * 1.39999997615814208984375) / (vec4(0.60000002384185791015625) + (wid * 0.20000000298023223876953125));
}

void main()
{
    d = params.distance_cgwg;
    R = params.radius;
    sinangle = sin(vec2(params.tiltangle_x, params.tiltangle_y) + vec2(0.001000000047497451305389404296875));
    cosangle = cos(vec2(params.tiltangle_x, params.tiltangle_y) + vec2(0.001000000047497451305389404296875));
    highp vec2 _332;
    if (params.CURVATURE_toggle != 0.0)
    {
        highp vec2 param = texCoord;
        highp vec2 _339 = transform(param);
        _332 = _339;
    }
    else
    {
        _332 = texCoord;
    }
    highp vec2 xy = _332;
    highp vec2 param_1 = xy;
    highp float _346 = corner(param_1);
    highp float cval = _346;
    highp vec2 ratio_scale = (xy * params.SourceSize.xy) - vec2(0.5);
    highp float filter_ = fwidth(ratio_scale.y);
    highp vec2 uv_ratio = fract(ratio_scale);
    xy = (floor(ratio_scale) + vec2(0.5)) / params.SourceSize.xy;
    highp vec4 coeffs = vec4(1.0 + uv_ratio.x, uv_ratio.x, 1.0 - uv_ratio.x, 2.0 - uv_ratio.x) * 3.1415927410125732421875;
    coeffs = max(abs(coeffs), vec4(9.9999997473787516355514526367188e-06));
    coeffs = ((sin(coeffs) * 2.0) * sin(coeffs / vec4(2.0))) / (coeffs * coeffs);
    coeffs /= vec4(dot(coeffs, vec4(1.0)));
    highp vec4 col = clamp(mat4(vec4(texture(Source, xy + vec2(-params.SourceSize.z, 0.0))), vec4(texture(Source, xy)), vec4(texture(Source, xy + vec2(params.SourceSize.z, 0.0))), vec4(texture(Source, xy + vec2(2.0 * params.SourceSize.z, 0.0)))) * coeffs, vec4(0.0), vec4(1.0));
    highp vec4 col2 = clamp(mat4(vec4(texture(Source, xy + vec2(-params.SourceSize.z, params.SourceSize.w))), vec4(texture(Source, xy + vec2(0.0, params.SourceSize.w))), vec4(texture(Source, xy + params.SourceSize.zw)), vec4(texture(Source, xy + vec2(2.0 * params.SourceSize.z, params.SourceSize.w)))) * coeffs, vec4(0.0), vec4(1.0));
    col = pow(col, vec4(params.CRTgamma));
    col2 = pow(col2, vec4(params.CRTgamma));
    highp float param_2 = uv_ratio.y;
    highp vec4 param_3 = col;
    highp vec4 weights = scanlineWeights(param_2, param_3);
    highp float param_4 = 1.0 - uv_ratio.y;
    highp vec4 param_5 = col2;
    highp vec4 weights2 = scanlineWeights(param_4, param_5);
    uv_ratio.y += (0.3333333432674407958984375 * filter_);
    highp float param_6 = uv_ratio.y;
    highp vec4 param_7 = col;
    weights = (weights + scanlineWeights(param_6, param_7)) / vec4(3.0);
    highp float param_8 = abs(1.0 - uv_ratio.y);
    highp vec4 param_9 = col2;
    weights2 = (weights2 + scanlineWeights(param_8, param_9)) / vec4(3.0);
    uv_ratio.y -= (0.666666686534881591796875 * filter_);
    highp float param_10 = abs(uv_ratio.y);
    highp vec4 param_11 = col;
    weights += (scanlineWeights(param_10, param_11) / vec4(3.0));
    highp float param_12 = abs(1.0 - uv_ratio.y);
    highp vec4 param_13 = col2;
    weights2 += (scanlineWeights(param_12, param_13) / vec4(3.0));
    highp vec3 mul_res = ((col * weights) + (col2 * weights2)).xyz * vec3(cval);
    highp vec3 dotMaskWeights = mix(vec3(1.0, 0.699999988079071044921875, 1.0), vec3(0.699999988079071044921875, 1.0, 0.699999988079071044921875), vec3(floor(mod(texCoord.x * params.OutputSize.x, 2.0))));
    mul_res *= dotMaskWeights;
    mul_res = pow(mul_res, vec3(0.4545454680919647216796875));
    FragColor = vec4(mul_res, 1.0);
}

