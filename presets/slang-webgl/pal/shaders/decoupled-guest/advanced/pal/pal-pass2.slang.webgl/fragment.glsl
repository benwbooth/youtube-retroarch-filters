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
    highp float ntsc_pseudo;
};

uniform Push params;

uniform highp sampler2D InterlacePass;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp mat3 mmat;
highp float auto_rez;

highp vec3 rgb2yuv(highp vec3 rgb)
{
    return rgb * mat3(vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(-0.14712999761104583740234375, -0.2888599932193756103515625, 0.43599998950958251953125), vec3(0.6150000095367431640625, -0.51498997211456298828125, -0.100010000169277191162109375));
}

highp float edge_cycles(int line, uint frameCount)
{
    highp float cycles = float(line) * (-0.25);
    bool _126 = params.PHMOD == 2.0;
    bool _142;
    if (!_126)
    {
        bool _132 = params.PHMOD == 0.0;
        bool _141;
        if (_132)
        {
            _141 = (params.OriginalSize.y / auto_rez) > 375.0;
        }
        else
        {
            _141 = _132;
        }
        _142 = _141;
    }
    else
    {
        _142 = _126;
    }
    if (_142)
    {
        cycles += (float(frameCount & 7u) * (-0.125));
    }
    return cycles;
}

void main()
{
    mmat = mat3(vec3(params.BRIGHTNESS, params.FRINGING, params.FRINGING), vec3(params.ARTIFACTING, 2.0 * params.SATURATION, 0.0), vec3(params.ARTIFACTING, 0.0, 2.0 * params.SATURATION));
    highp float _65;
    if (params.ntsc_pseudo == 1.0)
    {
        _65 = 1.0;
    }
    else
    {
        bool _71 = params.ntsc_pseudo == 2.0;
        bool _83;
        if (_71)
        {
            _83 = (params.OriginalSize.x / params.OriginalSize.y) >= 2.0;
        }
        else
        {
            _83 = _71;
        }
        bool _98;
        if (!_83)
        {
            bool _90 = params.ntsc_pseudo == 3.0;
            bool _97;
            if (_90)
            {
                _97 = params.OriginalSize.x >= 480.0;
            }
            else
            {
                _97 = _90;
            }
            _98 = _97;
        }
        else
        {
            _98 = _83;
        }
        _65 = _98 ? 2.0 : 1.0;
    }
    auto_rez = _65;
    highp vec3 rgb = texture(InterlacePass, vTexCoord).xyz;
    highp vec3 param = rgb;
    highp vec3 yuv = rgb2yuv(param);
    yuv.x = pow(max(yuv.x, 0.0), params.GCORR);
    highp vec3 res4 = yuv;
    highp float lum = yuv.x;
    highp vec3 yuvd = vec3(yuv.x, texture(Source, vTexCoord).zw);
    if (params.DLINE < 2.5)
    {
        highp vec3 param_1 = texture(InterlacePass, vTexCoord - vec2(0.0, params.OriginalSize.w * auto_rez)).xyz;
        yuvd = rgb2yuv(param_1);
        yuvd.x = lum;
    }
    int line = int(floor((vTexCoord.y * params.OriginalSize.y) / auto_rez));
    highp float xN = vTexCoord.x * 283.7515869140625;
    int param_2 = line;
    uint param_3 = params.FrameCount;
    highp float cycles = xN + edge_cycles(param_2, param_3);
    highp float phase = 6.283185482025146484375 * cycles;
    highp float linesign = ((line % 2) == 0) ? 1.0 : (-1.0);
    highp vec2 uvmod = vec2(cos(phase), sin(phase * linesign));
    highp vec3 _266 = yuv;
    highp vec2 _269 = _266.yz * uvmod;
    yuv.y = _269.x;
    yuv.z = _269.y;
    yuv *= mmat;
    highp vec3 _278 = yuv;
    highp vec2 _281 = _278.yz * uvmod;
    yuv.y = _281.x;
    yuv.z = _281.y;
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
        highp vec3 _312 = yuvd;
        highp vec2 _315 = _312.yz * uvmod;
        yuvd.y = _315.x;
        yuvd.z = _315.y;
        yuvd *= mmat;
        highp vec3 _323 = yuvd;
        highp vec2 _326 = _323.yz * uvmod;
        yuvd.y = _326.x;
        yuvd.z = _326.y;
        bool _333 = params.DLINE == 2.0;
        bool _341;
        if (!_333)
        {
            _341 = params.DLINE == 4.0;
        }
        else
        {
            _341 = _333;
        }
        bool _349;
        if (!_341)
        {
            _349 = params.DLINE == 6.0;
        }
        else
        {
            _349 = _341;
        }
        if (_349)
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

