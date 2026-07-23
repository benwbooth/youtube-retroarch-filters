#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    float OSC_STRENGTH;
    float OSC_SPEED;
    float NOISE_STRENGTH;
    float NOISE_SIZE;
    float NOISE_MIN;
    float NOISE_MAX;
    float FLICKER_STRENGTH;
    float FLICKER_MIN;
    float FLICKER_MAX;
    float CRT_MASK_STRENGTH;
    float CRT_MASK_RES_X;
    float CRT_MASK_RES_Y;
    float CRT_MASK_MODE;
    float LUMA_INTENSITY;
    float LUMA_THRESHOLD;
};

uniform Push params;

uniform highp sampler2D Source;

in vec2 vTexCoord;
flat in float osc_mul;
flat in vec2 noise_div;
flat in int noise_offset;
flat in vec3 flicker;
flat in float crt_add;
flat in float crt_mul;
layout(location = 0) out vec4 FragColor;

uvec4 pcg_hash4(uint x)
{
    uvec4 c = uvec4(12053u, 22837u, 30043u, 7631u) * uvec4(x);
    uvec4 state = (c * uvec4(747796405u)) + uvec4(2891336453u);
    uvec4 word = ((state >> ((state >> uvec4(28u)) + uvec4(4u))) ^ state) * uvec4(277803737u);
    return (word >> uvec4(22u)) ^ word;
}

vec4 simple_noise4(float f)
{
    vec4 _71 = uintBitsToFloat((pcg_hash4(floatBitsToUint(f)) & uvec4(8388607u)) | uvec4(1065353216u)) - vec4(1.0);
    return _71;
}

void main()
{
    vec4 ca = texture(Source, vTexCoord);
    vec3 color = ca.xyz;
    color *= osc_mul;
    int _112 = noise_offset;
    highp int mp_copy_112 = _112;
    vec2 no = mod(round(fract(gl_FragCoord.xy * noise_div) * 1021.0) + vec2(float(mp_copy_112)), vec2(1021.0)) + vec2(1.0);
    vec3 _noise = simple_noise4((5000.0 + no.x) * no.y).xyz;
    color = mix(color, _noise * clamp(color, vec3(params.NOISE_MIN), vec3(params.NOISE_MAX)), vec3(params.NOISE_STRENGTH));
    color = mix(color, flicker * clamp(color, vec3(params.FLICKER_MIN), vec3(params.FLICKER_MAX)), vec3(params.FLICKER_STRENGTH));
    float luma = ca.w;
    float diff = luma - params.LUMA_THRESHOLD;
    color = (mix(color, color * ((luma * params.LUMA_INTENSITY) + 1.0), vec3(pow(diff, 3.0))) * float(diff > 0.0)) + (color * float(diff <= 0.0));
    vec2 mask_offset = mod((gl_FragCoord.xy / vec2(params.CRT_MASK_RES_X, params.CRT_MASK_RES_Y)) + vec2(crt_add), vec2(6.283185482025146484375));
    vec2 csm = vec2(cos(mask_offset.x), sin(mask_offset.y));
    vec3 mask = vec3(dot(csm, vec2(0.5)));
    mask = ((mask * mask) * float(params.CRT_MASK_MODE > 1.5)) + (mask * float(params.CRT_MASK_MODE <= 1.5));
    color = mix(color, mask * color, vec3(params.CRT_MASK_STRENGTH)) * crt_mul;
    FragColor.x = color.x;
    FragColor.y = color.y;
    FragColor.z = color.z;
}

