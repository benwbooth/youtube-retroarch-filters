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
    highp float BRIGHTNESS;
    highp float SATURATION;
    highp float ARTIFACTING;
    highp float FRINGING;
    highp float RFNOISE;
    highp float RFNOISE1;
    highp float RFNOISE2;
    highp float PHMOD;
    highp float DLINE;
    highp float GCORR;
    highp float PAL_FILT;
};

uniform Push params;

uniform highp sampler2D InterlacePass;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp mat3 mmat;

highp vec3 rgb2yuv(highp vec3 rgb)
{
    return rgb * mat3(vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(-0.14712999761104583740234375, -0.2888599932193756103515625, 0.43599998950958251953125), vec3(0.6150000095367431640625, -0.51498997211456298828125, -0.100010000169277191162109375));
}

highp float edge_cycles(int line, uint frameCount)
{
    highp float cycles = float(line) * (-0.25);
    bool _84 = params.PHMOD == 2.0;
    bool _100;
    if (!_84)
    {
        bool _90 = params.PHMOD == 0.0;
        bool _99;
        if (_90)
        {
            _99 = params.OriginalSize.y > 375.0;
        }
        else
        {
            _99 = _90;
        }
        _100 = _99;
    }
    else
    {
        _100 = _84;
    }
    if (_100)
    {
        cycles += (float(frameCount & 7u) * (-0.125));
    }
    return cycles;
}

void main()
{
    mmat = mat3(vec3(params.BRIGHTNESS, params.FRINGING, params.FRINGING), vec3(params.ARTIFACTING, 2.0 * params.SATURATION, 0.0), vec3(params.ARTIFACTING, 0.0, 2.0 * params.SATURATION));
    highp vec3 rgb = texture(InterlacePass, vTexCoord).xyz;
    highp vec3 param = rgb;
    highp vec3 yuv = rgb2yuv(param);
    yuv.x = pow(max(yuv.x, 0.0), params.GCORR);
    highp vec3 res4 = yuv;
    highp float lum = yuv.x;
    highp vec3 yuvd = vec3(yuv.x, texture(Source, vTexCoord).zw);
    if (params.DLINE < 2.5)
    {
        highp vec3 param_1 = texture(InterlacePass, vTexCoord - vec2(0.0, params.OriginalSize.w)).xyz;
        yuvd = rgb2yuv(param_1);
        yuvd.x = lum;
    }
    int line = int(floor(vTexCoord.y * params.OriginalSize.y));
    highp float xN = vTexCoord.x * 283.7515869140625;
    int param_2 = line;
    uint param_3 = params.FrameCount;
    highp float cycles = xN + edge_cycles(param_2, param_3);
    highp float phase = 6.283185482025146484375 * cycles;
    highp float linesign = ((line % 2) == 0) ? 1.0 : (-1.0);
    highp vec2 uvmod = vec2(cos(phase), sin(phase * linesign));
    highp vec3 _221 = yuv;
    highp vec2 _224 = _221.yz * uvmod;
    yuv.y = _224.x;
    yuv.z = _224.y;
    yuv *= mmat;
    highp vec3 _233 = yuv;
    highp vec2 _236 = _233.yz * uvmod;
    yuv.y = _236.x;
    yuv.z = _236.y;
    if (params.DLINE > 0.5)
    {
        if (params.DLINE > 4.5)
        {
            uvmod = vec2(-uvmod.x, -uvmod.y);
        }
        else
        {
            uvmod = vec2(uvmod.x, -uvmod.y);
        }
        highp vec3 _267 = yuvd;
        highp vec2 _270 = _267.yz * uvmod;
        yuvd.y = _270.x;
        yuvd.z = _270.y;
        yuvd *= mmat;
        highp vec3 _278 = yuvd;
        highp vec2 _281 = _278.yz * uvmod;
        yuvd.y = _281.x;
        yuvd.z = _281.y;
        bool _288 = params.DLINE == 2.0;
        bool _296;
        if (!_288)
        {
            _296 = params.DLINE == 4.0;
        }
        else
        {
            _296 = _288;
        }
        bool _304;
        if (!_296)
        {
            _304 = params.DLINE == 6.0;
        }
        else
        {
            _304 = _296;
        }
        if (_304)
        {
            yuv = mix(yuv, yuvd, vec3(0.5));
        }
        else
        {
            yuv.x = mix(yuv.x, yuvd.x, 0.5);
        }
    }
    if (params.PAL_FILT == 4.0)
    {
        yuv = res4;
    }
    FragColor = vec4(yuv, lum);
}

