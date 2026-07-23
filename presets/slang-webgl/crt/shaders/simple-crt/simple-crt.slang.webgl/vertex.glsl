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

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
flat out float osc_mul;
flat out vec2 noise_div;
flat out int noise_offset;
flat out vec3 flicker;
flat out float crt_add;
flat out float crt_mul;

float counter_to_angle(uint counter, float resolution)
{
    return (mod(float(counter), resolution) / resolution) * 6.283185482025146484375;
}

uvec4 pcg_hash4(uint x)
{
    uvec4 c = uvec4(12053u, 22837u, 30043u, 7631u) * uvec4(x);
    uvec4 state = (c * uvec4(747796405u)) + uvec4(2891336453u);
    uvec4 word = ((state >> ((state >> uvec4(28u)) + uvec4(4u))) ^ state) * uvec4(277803737u);
    return (word >> uvec4(22u)) ^ word;
}

vec4 simple_noise4(uint u)
{
    vec4 _75 = uintBitsToFloat((pcg_hash4(u) & uvec4(8388607u)) | uvec4(1065353216u)) - vec4(1.0);
    return _75;
}

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    float omax = 1.0 + (params.OSC_STRENGTH * 0.100000001490116119384765625);
    float omin = 1.0 - (params.OSC_STRENGTH * 0.100000001490116119384765625);
    float period = omax - omin;
    float amplitude = (period * 0.5) + omin;
    float phase = sin(counter_to_angle(params.FrameCount, (1.0 - pow(params.OSC_SPEED, 0.5)) * 10.0)) * period;
    osc_mul = (amplitude * sin(phase)) + omin;
    noise_div = vec2(1.0) / (params.OutputSize.xy * vec2(params.NOISE_SIZE));
    noise_offset = int(mod(float(pcg_hash4(params.FrameCount).x), 1021.0));
    flicker = vec3(dot(simple_noise4(params.FrameCount), vec4(0.25)));
    float arg = 16383.0;
    crt_add = counter_to_angle(params.FrameCount, arg);
    crt_mul = 1.0 + (params.CRT_MASK_STRENGTH * 1.5);
}

