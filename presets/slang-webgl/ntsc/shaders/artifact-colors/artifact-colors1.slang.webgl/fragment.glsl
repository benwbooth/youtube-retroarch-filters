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
    highp float FIR_SIZE;
    highp float F_COL;
    highp float F_LUMA_LP;
    highp float F_COL_BW;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float pi;
highp float tau;

highp vec2 Oscillator(highp float Fo, highp float Fs, highp float N)
{
    highp float phase = ((tau * Fo) * floor(N)) / Fs;
    return vec2(cos(phase), sin(phase));
}

highp float WindowBlackman(highp float a, int N, int i)
{
    highp float a0 = (1.0 - a) / 2.0;
    highp float a1 = 0.5;
    highp float a2 = a / 2.0;
    highp float wnd = a0;
    wnd -= (a1 * cos((2.0 * pi) * (float(i) / float(N - 1))));
    wnd += (a2 * cos((4.0 * pi) * (float(i) / float(N - 1))));
    return wnd;
}

highp float sinc(highp float x)
{
    highp float _102;
    if (x == 0.0)
    {
        _102 = 1.0;
    }
    else
    {
        _102 = sin(x * pi) / (x * pi);
    }
    return _102;
}

highp float Lowpass(highp float Fc, highp float Fs, int N, int i)
{
    highp float wc = Fc / Fs;
    highp float param = 0.1599999964237213134765625;
    int param_1 = N;
    int param_2 = i;
    highp float wnd = WindowBlackman(param, param_1, param_2);
    highp float param_3 = (2.0 * wc) * float(i - (N / 2));
    return ((2.0 * wc) * wnd) * sinc(param_3);
}

highp float Bandpass(highp float Fa, highp float Fb, highp float Fs, int N, int i)
{
    highp float wa = Fa / Fs;
    highp float wb = Fb / Fs;
    highp float param = 0.1599999964237213134765625;
    int param_1 = N;
    int param_2 = i;
    highp float wnd = WindowBlackman(param, param_1, param_2);
    highp float param_3 = (2.0 * wb) * float(i - (N / 2));
    highp float param_4 = (2.0 * wa) * float(i - (N / 2));
    return ((2.0 * (wb - wa)) * wnd) * (sinc(param_3) - sinc(param_4));
}

highp vec4 sample2D(highp sampler2D tex, highp vec2 resolution, highp vec2 uv)
{
    return texture(tex, uv / resolution);
}

highp vec2 cmul(highp vec2 a, highp vec2 b)
{
    return vec2((a.x * b.x) - (a.y * b.y), (a.x * b.y) + (a.y * b.x));
}

void main()
{
    pi = 3.1415927410125732421875;
    tau = 6.283185482025146484375;
    highp float Fs = params.SourceSize.x;
    highp float Fcol = Fs * params.F_COL;
    highp float Fcolbw = Fs * (1.0 / params.F_COL_BW);
    highp float Flumlp = Fs * params.F_LUMA_LP;
    highp float n = floor(vTexCoord.x * params.OutputSize.x);
    highp float y_sig = 0.0;
    highp float iq_sig = 0.0;
    highp float param = Fcol;
    highp float param_1 = Fs;
    highp float param_2 = n;
    highp vec2 cOsc = Oscillator(param, param_1, param_2);
    n += (params.FIR_SIZE / 2.0);
    for (int i = 0; float(i) < params.FIR_SIZE; i++)
    {
        int tpidx = (int(params.FIR_SIZE) - i) - 1;
        highp float param_3 = Flumlp;
        highp float param_4 = Fs;
        int param_5 = int(params.FIR_SIZE);
        int param_6 = tpidx;
        highp float lp = Lowpass(param_3, param_4, param_5, param_6);
        highp float param_7 = Fcol - Fcolbw;
        highp float param_8 = Fcol + Fcolbw;
        highp float param_9 = Fs;
        int param_10 = int(params.FIR_SIZE);
        int param_11 = tpidx;
        highp float bp = Bandpass(param_7, param_8, param_9, param_10, param_11);
        highp vec2 param_12 = params.SourceSize.xy;
        highp vec2 param_13 = vec2(n - float(i), vTexCoord.y * params.OutputSize.y);
        y_sig += (sample2D(Source, param_12, param_13).x * lp);
        highp vec2 param_14 = params.SourceSize.xy;
        highp vec2 param_15 = vec2(n - float(i), vTexCoord.y * params.OutputSize.y);
        iq_sig += (sample2D(Source, param_14, param_15).x * bp);
    }
    highp vec2 param_16 = vec2(iq_sig, 0.0);
    highp vec2 param_17 = cOsc;
    highp vec2 iq_sig_mix = cmul(param_16, param_17);
    FragColor = vec4(y_sig, iq_sig_mix, 0.0);
}

