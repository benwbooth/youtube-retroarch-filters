#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    uint FrameCount;
    highp float kernel_half;
    highp float ntsc_sat;
    highp float ntsc_res;
    highp float ntsc_bri;
    highp float ntsc_hue;
    highp float ntsc_sharp;
    highp float fring;
    highp float afacts;
    highp float ntsc_bleed;
    highp float LUMA_CUTOFF;
    highp float stat_ph;
    highp float dummy;
    highp float pi_mod;
    highp float vert_scal;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float blackman(highp float x)
{
    highp float b = (0.4199999868869781494140625 - (0.5 * cos(x))) + (0.07999999821186065673828125 * cos(x * 2.0));
    return b;
}

void main()
{
    highp vec2 size = params.SourceSize.xy;
    highp vec2 uv = vTexCoord;
    int i = int(params.kernel_half);
    highp float cutoff_factor = -0.03125;
    highp float cutoff = params.ntsc_bleed;
    if (cutoff < 0.0)
    {
        cutoff *= cutoff;
        cutoff *= cutoff;
        cutoff *= cutoff;
        cutoff *= (-46.15384674072265625);
    }
    cutoff = cutoff_factor - ((0.64999997615814208984375 * cutoff_factor) * cutoff);
    highp vec3 YUV = vec3(0.0);
    highp float sum = 0.0;
    highp float to_angle = params.ntsc_res + 1.0;
    highp float rolloff = 1.0 + (params.ntsc_sharp * 0.0320000015199184417724609375);
    highp float maxh = params.kernel_half * 2.0;
    highp float pow_a_n = pow(rolloff, maxh);
    to_angle = ((3.141592502593994140625 / maxh) * params.LUMA_CUTOFF) * ((to_angle * to_angle) + 1.0);
    for (int n = 0; n < ((i * 2) + 1); n++)
    {
        highp float a = (6.28318500518798828125 / (params.kernel_half * 2.0)) * float(n);
        highp float param = a;
        highp float w = blackman(param);
        highp vec2 pos = (uv - vec2(params.kernel_half / size.x, 0.0)) + vec2(float(n) / size.x, 0.0);
        highp float x = float(n) - params.kernel_half;
        highp float angle = x * to_angle;
        highp float kernel = 0.0;
        highp float fringing = 0.0;
        if (fract(float(n + 2) / 4.0) == 0.0)
        {
            if (params.fring > 0.0)
            {
                fringing = (-params.fring) * 0.800000011920928955078125;
            }
        }
        if (((x > 1.0559999942779541015625) || (pow_a_n > 1.0559999942779541015625)) || (pow_a_n < 0.981000006198883056640625))
        {
            highp float rolloff_cos_a = rolloff * cos(angle);
            highp float num = ((1.0 - rolloff_cos_a) - (pow_a_n * cos(maxh * angle))) + ((pow_a_n * rolloff) * cos((maxh - 1.0) * angle));
            highp float den = ((1.0 - rolloff_cos_a) - rolloff_cos_a) + (rolloff * rolloff);
            highp float dsf = num / den;
            kernel = dsf - 0.5;
        }
        YUV.x += (((texture(Source, pos).x * w) * kernel) * (1.0 + fringing));
        sum += (w * kernel);
    }
    YUV.x /= sum;
    highp float sumc = 0.0;
    int _283 = -i;
    for (int n_1 = _283; n_1 < i; n_1++)
    {
        highp vec2 pos_1 = uv + vec2(float(n_1) / size.x, 0.0);
        highp float modulo = 3.0;
        if (global.OriginalSize.x > 300.0)
        {
            modulo = 2.0;
        }
        highp float phase = (((floor(vTexCoord.x * params.SourceSize.x) + float(n_1)) * params.pi_mod) * 0.01745299994945526123046875) + ((mod(floor(vTexCoord.y * params.SourceSize.y), modulo) * 3.141592502593994140625) * params.vert_scal);
        if (params.stat_ph == 1.0)
        {
            phase += (sin(mod(float(params.FrameCount / 2u), 2.0)) * 3.141592502593994140625);
        }
        highp float r = exp((cutoff * float(n_1)) * float(n_1));
        highp float artifacts = 0.0;
        if (fract(float((n_1 + i) + 2) / 4.0) == 0.0)
        {
            if (params.afacts > 0.0)
            {
                artifacts = (-params.afacts) * 0.20000000298023223876953125;
            }
        }
        highp vec2 carrier = vec2(cos(phase), sin(phase)) * params.ntsc_sat;
        highp vec3 _415 = YUV;
        highp vec2 _417 = _415.yz + (((texture(Source, pos_1).yz * r) * carrier) * (1.0 + artifacts));
        YUV.y = _417.x;
        YUV.z = _417.y;
        sumc += r;
    }
    highp vec3 _428 = YUV;
    highp vec2 _431 = _428.yz / vec2(sumc);
    YUV.y = _431.x;
    YUV.z = _431.y;
    YUV *= mat3(vec3(1.0, 0.95599997043609619140625, 0.620999991893768310546875), vec3(1.0, -0.272000014781951904296875, -0.64740002155303955078125), vec3(1.0, -1.10599994659423828125, 1.70459997653961181640625));
    FragColor = vec4(YUV, 1.0);
}

