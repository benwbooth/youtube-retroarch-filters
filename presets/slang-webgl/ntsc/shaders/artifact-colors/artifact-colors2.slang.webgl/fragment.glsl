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
    highp float SATURATION;
    highp float BRIGHTNESS;
    highp float F_LUMA_LP;
    highp float HUE;
    highp float split;
    highp float split_line;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D Pass1;
uniform highp sampler2D artifact_colors_refpass;
uniform highp sampler2D Pass2;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float pi;
highp float tau;
highp mat3 yiq2rgb;

highp vec4 sample2D(highp sampler2D tex, highp vec2 resolution, highp vec2 uv)
{
    return texture(tex, uv / resolution);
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
    highp float _89;
    if (x == 0.0)
    {
        _89 = 1.0;
    }
    else
    {
        _89 = sin(x * pi) / (x * pi);
    }
    return _89;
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

highp mat2 rotate(highp float a)
{
    return mat2(vec2(cos(a), sin(a)), vec2(-sin(a), cos(a)));
}

void main()
{
    pi = 3.1415927410125732421875;
    tau = 6.283185482025146484375;
    yiq2rgb = mat3(vec3(1.0), vec3(0.95599997043609619140625, -0.272000014781951904296875, -1.10599994659423828125), vec3(0.620999991893768310546875, -0.647000014781951904296875, 1.70299994945526123046875));
    highp float Fs = params.SourceSize.x;
    highp float Fcol = Fs * params.F_COL;
    highp float Flumlp = Fs * params.F_LUMA_LP;
    highp float n = floor(vTexCoord.x * params.OutputSize.x);
    highp vec2 uv = vTexCoord * params.OutputSize.xy;
    highp vec2 param = params.SourceSize.xy;
    highp vec2 param_1 = uv;
    highp float luma = sample2D(Source, param, param_1).x;
    highp vec2 chroma = vec2(0.0);
    for (int i = 0; i < int(params.FIR_SIZE); i++)
    {
        int tpidx = (int(params.FIR_SIZE) - i) - 1;
        highp float param_2 = Flumlp;
        highp float param_3 = Fs;
        int param_4 = int(params.FIR_SIZE);
        int param_5 = tpidx;
        highp float lp = Lowpass(param_2, param_3, param_4, param_5);
        highp vec2 param_6 = params.SourceSize.xy;
        highp vec2 param_7 = uv - vec2(float(i) - (params.FIR_SIZE / 2.0), 0.0);
        chroma += (sample2D(Source, param_6, param_7).yz * lp);
    }
    highp float param_8 = tau * params.HUE;
    chroma *= rotate(param_8);
    highp vec3 color = yiq2rgb * vec3(params.BRIGHTNESS * luma, chroma * params.SATURATION);
    FragColor = vec4(color, 0.0);
    if (params.split > 0.5)
    {
        FragColor = vec4(texture(Pass1, uv / params.SourceSize.xy).x);
    }
    highp vec4 _339;
    if (vTexCoord.x > params.split_line)
    {
        _339 = vec4(color, 0.0);
    }
    else
    {
        _339 = FragColor;
    }
    FragColor = _339;
}

