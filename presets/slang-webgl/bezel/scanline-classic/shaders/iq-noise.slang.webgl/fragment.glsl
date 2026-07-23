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
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    uint CurrentSubFrame;
    uint TotalSubFrames;
    highp float OriginalFPS;
    highp float NOISE_MODE;
    highp float NOISE_AWGN_DB;
    highp float NOISE_PHASE_JITTER_DEG;
    highp float NOISE_GHOST1_DB;
    highp float NOISE_GHOST1_PIX;
    highp float NOISE_IMPULSE_RATE;
    highp float NOISE_IMPULSE_DB;
};

uniform Push config;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

uint hash_u32(inout uint x)
{
    x ^= (x >> uint(17));
    x *= 3982152891u;
    x ^= (x >> uint(11));
    x *= 2890668881u;
    x ^= (x >> uint(15));
    x *= 830770091u;
    x ^= (x >> uint(14));
    return x;
}

highp float hash_float(uvec2 v)
{
    uint param = (v.x * 2654435769u) ^ v.y;
    uint _68 = hash_u32(param);
    return float(_68) * 2.3283064365386962890625e-10;
}

highp vec2 box_muller(inout highp vec2 u)
{
    u = max(u, vec2(9.9999999747524270787835121154785e-07));
    highp float r = sqrt((-2.0) * log(u.x));
    highp float th = 6.283185482025146484375 * u.y;
    return vec2(r * cos(th), r * sin(th));
}

void main()
{
    highp vec2 iq = texture(Source, vTexCoord).xy;
    highp float awgn_amp = exp(config.NOISE_AWGN_DB * 0.115129254758358001708984375);
    ivec2 icoord = ivec2(floor(vTexCoord * config.OutputSize.xy));
    uint frame;
    if (config.TotalSubFrames > 1u)
    {
        frame = (config.FrameCount << uint(4)) + ((config.CurrentSubFrame << uint(4)) / config.TotalSubFrames);
    }
    else
    {
        frame = config.FrameCount;
    }
    uvec2 param = uvec2(uint(icoord.x) ^ frame, uint(icoord.y));
    uvec2 param_1 = uvec2((uint(icoord.x) + 13u) ^ frame, uint(icoord.y) + 7u);
    highp vec2 u1 = vec2(hash_float(param), hash_float(param_1));
    highp vec2 param_2 = u1;
    highp vec2 _193 = box_muller(param_2);
    highp vec2 gauss = _193;
    highp vec2 noise_fast = gauss * awgn_amp;
    highp vec2 noise_adv = noise_fast;
    if (config.NOISE_MODE > 0.5)
    {
        highp vec2 off = vec2(config.OutputSize.z, 0.0);
        highp vec2 iq_l = texture(Source, vTexCoord - off).xy;
        highp vec2 iq_r = texture(Source, vTexCoord + off).xy;
        uvec2 param_3 = uvec2(uint(icoord.x - 1) ^ frame, uint(icoord.y));
        uvec2 param_4 = uvec2((uint(icoord.x - 1) + 23u) ^ frame, uint(icoord.y) + 3u);
        highp vec2 uL = vec2(hash_float(param_3), hash_float(param_4));
        uvec2 param_5 = uvec2(uint(icoord.x + 1) ^ frame, uint(icoord.y));
        uvec2 param_6 = uvec2((uint(icoord.x + 1) + 29u) ^ frame, uint(icoord.y) + 11u);
        highp vec2 uR = vec2(hash_float(param_5), hash_float(param_6));
        highp vec2 param_7 = uL;
        highp vec2 _290 = box_muller(param_7);
        highp vec2 gL = _290 * awgn_amp;
        highp vec2 param_8 = uR;
        highp vec2 _296 = box_muller(param_8);
        highp vec2 gR = _296 * awgn_amp;
        noise_adv = (noise_fast * 0.5) + ((gL + gR) * 0.25);
        highp float ghost_amp = exp(config.NOISE_GHOST1_DB * 0.115129254758358001708984375);
        bool _314 = ghost_amp > 0.0;
        bool _321;
        if (_314)
        {
            _321 = config.NOISE_GHOST1_PIX > 0.5;
        }
        else
        {
            _321 = _314;
        }
        if (_321)
        {
            highp float delay_px = config.NOISE_GHOST1_PIX;
            highp vec2 ghost_coord = vTexCoord - vec2(delay_px * config.OutputSize.z, 0.0);
            highp vec2 ghost_iq = texture(Source, ghost_coord).xy;
            iq += (ghost_iq * ghost_amp);
        }
        highp float impulse_prob = config.NOISE_IMPULSE_RATE * 9.9999999747524270787835121154785e-07;
        uvec2 param_9 = uvec2((uint(icoord.x) * 57u) ^ frame, uint(icoord.y) * 131u);
        highp float hImpulse = hash_float(param_9);
        if (hImpulse > (1.0 - impulse_prob))
        {
            highp float impulse_amp = exp(config.NOISE_IMPULSE_DB * 0.115129254758358001708984375);
            uvec2 param_10 = uvec2(uint(icoord.x) * 911u, uint(icoord.y) * 353u);
            highp float signv = (hash_float(param_10) < 0.5) ? (-1.0) : 1.0;
            iq += vec2(signv * impulse_amp, (signv * impulse_amp) * 0.699999988079071044921875);
        }
        uvec2 param_11 = uvec2(frame, uint(icoord.y));
        highp float lineSeed = hash_float(param_11);
        highp float jitter_deg = (config.NOISE_PHASE_JITTER_DEG * (lineSeed - 0.5)) * 2.0;
        highp float jitter_rad = jitter_deg * 0.01745329238474369049072265625;
        highp float c = cos(jitter_rad);
        highp float s = sin(jitter_rad);
        iq = vec2((c * iq.x) - (s * iq.y), (s * iq.x) + (c * iq.y));
    }
    bvec2 _458 = bvec2(config.NOISE_MODE > 0.5);
    iq += vec2(_458.x ? noise_adv.x : noise_fast.x, _458.y ? noise_adv.y : noise_fast.y);
    FragColor = vec4(iq, 0.0, 1.0);
}

