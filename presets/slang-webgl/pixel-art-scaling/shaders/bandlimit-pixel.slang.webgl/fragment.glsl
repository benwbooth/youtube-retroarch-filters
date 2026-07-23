#version 300 es
precision highp float;
precision highp int;

struct BandlimitedPixelInfo
{
    highp vec2 uv0;
    highp vec2 uv1;
    highp vec2 uv2;
    highp vec2 uv3;
    vec4 weights;
    float l;
};

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp float SMOOTHNESS;
};

uniform UBO global;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out vec4 FragColor;

vec2 taylor_sin(vec2 p)
{
    vec2 p2 = p * p;
    vec2 p3 = p * p2;
    vec2 p5 = p2 * p3;
    vec2 _65 = (p - (p3 * 0.16666667163372039794921875)) + (p5 * 0.008333333767950534820556640625);
    highp vec2 hp_copy_65 = _65;
    vec2 _72 = clamp(hp_copy_65 * 0.995495498180389404296875, vec2(-1.0), vec2(1.0));
    return _72;
}

vec4 taylor_sin(vec4 p)
{
    vec4 p2 = p * p;
    vec4 p3 = p * p2;
    vec4 p5 = p2 * p3;
    vec4 _94 = (p - (p3 * 0.16666667163372039794921875)) + (p5 * 0.008333333767950534820556640625);
    highp vec4 hp_copy_94 = _94;
    vec4 _99 = clamp(hp_copy_94 * 0.995495498180389404296875, vec4(-1.0), vec4(1.0));
    return _99;
}

vec3 compute_uv_phase_weight(vec2 weights_u, vec2 weights_v)
{
    float w = dot(weights_u.xyxy, weights_v.xxyy);
    float x = weights_u.y / max(weights_u.x + weights_u.y, 0.001000000047497451305389404296875);
    float y = weights_v.y / max(weights_v.x + weights_v.y, 0.001000000047497451305389404296875);
    return vec3(x, y, w);
}

BandlimitedPixelInfo compute_pixel_weights(highp vec2 uv, highp vec2 size, highp vec2 inv_size)
{
    highp vec2 extent = max((fwidth(uv) * size) * (global.SMOOTHNESS + 0.5), vec2(0.00390625));
    highp vec2 pixel = (uv * size) - vec2(0.5);
    highp vec2 base_pixel = floor(pixel);
    highp vec2 phase = pixel - base_pixel;
    vec2 inv_extent = vec2(1.0) / extent;
    BandlimitedPixelInfo info;
    if (any(greaterThan(extent, vec2(1.5))))
    {
        info = BandlimitedPixelInfo(vec2(0.0), vec2(0.0), vec2(0.0), vec2(0.0), vec4(0.0), 0.0);
    }
    else
    {
        if (all(lessThanEqual(extent, vec2(0.5))))
        {
            vec2 param = clamp(inv_extent * (phase - vec2(0.5)), vec2(-1.0), vec2(1.0)) * 1.57079637050628662109375;
            vec2 shift = vec2(0.5) + (taylor_sin(param) * 0.5);
            info = BandlimitedPixelInfo(((base_pixel + vec2(0.5)) + shift) * inv_size, vec2(0.0), vec2(0.0), vec2(0.0), vec4(1.0, 0.0, 0.0, 0.0), 1.0);
        }
        else
        {
            float max_extent = max(extent.x, extent.y);
            float _231 = max_extent - 1.0;
            highp float hp_copy_231 = _231;
            float l = clamp(1.0 - (hp_copy_231 / 0.5), 0.0, 1.0);
            vec4 sine_phases_x = clamp((vec4(phase.x) + vec4(1.5, 0.5, -0.5, -1.5)) * inv_extent.x, vec4(-1.0), vec4(1.0)) * 1.57079637050628662109375;
            vec4 param_1 = sine_phases_x;
            vec4 sines_x = taylor_sin(param_1);
            vec4 sine_phases_y = clamp((vec4(phase.y) + vec4(1.5, 0.5, -0.5, -1.5)) * inv_extent.y, vec4(-1.0), vec4(1.0)) * 1.57079637050628662109375;
            vec4 param_2 = sine_phases_y;
            vec4 sines_y = taylor_sin(param_2);
            vec2 sine_phases_end = clamp(inv_extent * (phase - vec2(2.5)), vec2(-1.0), vec2(1.0)) * 1.57079637050628662109375;
            vec2 param_3 = sine_phases_end;
            vec2 sines_end = taylor_sin(param_3);
            vec4 weights_x = (sines_x - vec4(sines_x.yzw, sines_end.x)) * 0.5;
            vec4 weights_y = (sines_y - vec4(sines_y.yzw, sines_end.y)) * 0.5;
            vec2 param_4 = weights_x.xy;
            vec2 param_5 = weights_y.xy;
            vec3 w0 = compute_uv_phase_weight(param_4, param_5);
            vec2 param_6 = weights_x.zw;
            vec2 param_7 = weights_y.xy;
            vec3 w1 = compute_uv_phase_weight(param_6, param_7);
            vec2 param_8 = weights_x.xy;
            vec2 param_9 = weights_y.zw;
            vec3 w2 = compute_uv_phase_weight(param_8, param_9);
            vec2 param_10 = weights_x.zw;
            vec2 param_11 = weights_y.zw;
            vec3 w3 = compute_uv_phase_weight(param_10, param_11);
            info = BandlimitedPixelInfo(((base_pixel - vec2(0.5)) + w0.xy) * inv_size, ((base_pixel + vec2(1.5, -0.5)) + w1.xy) * inv_size, ((base_pixel + vec2(-0.5, 1.5)) + w2.xy) * inv_size, ((base_pixel + vec2(1.5)) + w3.xy) * inv_size, vec4(w0.z, w1.z, w2.z, w3.z), l);
        }
    }
    return info;
}

vec4 sample_bandlimited_pixel(highp sampler2D samp, highp vec2 uv, BandlimitedPixelInfo info, highp float lod)
{
    vec4 color = texture(samp, uv);
    if (info.l > 0.0)
    {
        vec4 bandlimited = textureLod(samp, info.uv0, lod) * info.weights.x;
        if (info.weights.x < 1.0)
        {
            bandlimited += (textureLod(samp, info.uv1, lod) * info.weights.y);
            bandlimited += (textureLod(samp, info.uv2, lod) * info.weights.z);
            bandlimited += (textureLod(samp, info.uv3, lod) * info.weights.w);
        }
        color = mix(color, bandlimited, vec4(info.l));
    }
    return color;
}

void main()
{
    highp vec2 param = vTexCoord;
    highp vec2 param_1 = global.SourceSize.xy;
    highp vec2 param_2 = global.SourceSize.zw;
    BandlimitedPixelInfo info = compute_pixel_weights(param, param_1, param_2);
    highp vec2 param_3 = vTexCoord;
    BandlimitedPixelInfo param_4 = info;
    highp float param_5 = 0.0;
    vec3 result = sample_bandlimited_pixel(Source, param_3, param_4, param_5).xyz;
    FragColor = vec4(sqrt(clamp(result, vec3(0.0), vec3(1.0))), 1.0);
}

