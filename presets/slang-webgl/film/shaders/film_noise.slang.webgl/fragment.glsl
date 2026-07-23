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
    highp float x_off_r;
    highp float y_off_r;
    highp float x_off_g;
    highp float y_off_g;
    highp float x_off_b;
    highp float y_off_b;
    highp float grain_str;
    highp float hotspot;
    highp float vignette;
    highp float noise_toggle;
    highp float jitter;
    highp float vig_flicker;
    highp float vig_amt;
    highp float technicolor;
};

uniform Push params;

uniform highp sampler2D _noise1;
uniform highp sampler2D Source;

in highp vec2 centerCoord;
in highp vec2 noiseCoord;
in highp float hash_num1;
in highp float hash_num3;
in highp float hash_num2;
in highp vec2 vTexCoord;
in highp float frame_hash;
layout(location = 0) out highp vec4 FragColor;
highp float time;

highp float filmGrain(highp vec2 uv, highp float strength, highp float timer)
{
    highp float x = ((uv.x + 4.0) * (uv.y + 4.0)) * ((mod(timer, 800.0) + 10.0) * 10.0);
    return (mod((mod(x, 13.0) + 1.0) * (mod(x, 123.0) + 1.0), 0.00999999977648258209228515625) - 0.004999999888241291046142578125) * strength;
}

void main()
{
    time = mod(float(params.FrameCount), 4268.0);
    highp vec2 middle = centerCoord;
    highp float len = length(middle) / 1.25;
    highp float vig = smoothstep(0.0, 1.0 - params.vig_amt, len);
    highp vec4 film_noise1 = texture(_noise1, noiseCoord.xx + vec2((hash_num1 + hash_num3) - 0.85000002384185791015625));
    highp vec4 film_noise2 = texture(_noise1, noiseCoord + vec2((hash_num1 + hash_num2) - 0.85000002384185791015625));
    highp vec2 red_coord = (centerCoord + (vec2(params.x_off_r, params.y_off_r) * 0.00999999977648258209228515625)) + vec2(0.5);
    highp vec3 red_light = texture(Source, red_coord).xyz;
    highp vec2 green_coord = (centerCoord + (vec2(params.x_off_g, params.y_off_g) * 0.00999999977648258209228515625)) + vec2(0.5);
    highp vec3 green_light = texture(Source, green_coord).xyz;
    highp vec2 blue_coord = (centerCoord + (vec2(params.x_off_r, params.y_off_r) * 0.00999999977648258209228515625)) + vec2(0.5);
    highp vec3 blue_light = texture(Source, blue_coord).xyz;
    highp vec3 film = vec3(red_light.x, green_light.y, blue_light.z);
    highp vec3 redrecord = film * vec3(1.0, 0.0, 0.0);
    highp vec3 bluegreenrecord = film * vec3(0.0, 1.0, 0.699999988079071044921875);
    highp vec3 rednegative = vec3(redrecord.x);
    highp vec3 bluegreennegative = vec3((bluegreenrecord.y + bluegreenrecord.z) / 2.0);
    highp vec3 redoutput = rednegative * vec3(1.0, 0.0, 0.0);
    highp vec3 bluegreenoutput = bluegreennegative * vec3(0.0, 1.0, 0.699999988079071044921875);
    highp vec3 result = redoutput + bluegreenoutput;
    film = mix(film, result, vec3(params.technicolor));
    highp vec2 param = vTexCoord;
    highp float param_1 = params.grain_str;
    highp float param_2 = time / 10.0;
    film += vec3(filmGrain(param, param_1, param_2));
    highp float vig_mod = 1.0 + ((0.100000001490116119384765625 * hash_num3) * params.vig_flicker);
    film *= mix(1.0, 1.0 - vig, params.vignette * vig_mod);
    film += vec3((((1.0 - vig) * 0.20000000298023223876953125) * params.hotspot) * vig_mod);
    bool _271 = frame_hash > 0.9900000095367431640625;
    bool _278;
    if (_271)
    {
        _278 = params.noise_toggle > 0.5;
    }
    else
    {
        _278 = _271;
    }
    if (_278)
    {
        FragColor = vec4(mix(film, film_noise1.xyz, vec3(film_noise1.w)), 1.0);
    }
    else
    {
        bool _297 = frame_hash < 0.00999999977648258209228515625;
        bool _303;
        if (_297)
        {
            _303 = params.noise_toggle > 0.5;
        }
        else
        {
            _303 = _297;
        }
        if (_303)
        {
            FragColor = vec4(mix(film, film_noise2.xyz, vec3(film_noise2.w)), 1.0);
        }
        else
        {
            FragColor = vec4(film, 1.0);
        }
    }
}

