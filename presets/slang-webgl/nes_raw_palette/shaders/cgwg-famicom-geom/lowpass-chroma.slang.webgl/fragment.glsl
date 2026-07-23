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
    highp float postfilter_taps;
    highp float postfilter_chromacutoff;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 texCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 chroma_sample(highp vec2 shift)
{
    highp vec2 coord = texCoord + (params.SourceSize.zw * shift);
    bool _42 = coord.x < 0.0;
    bool _50;
    if (!_42)
    {
        _50 = coord.x > 1.0;
    }
    else
    {
        _50 = _42;
    }
    if (_50)
    {
        return vec3(0.0);
    }
    return texture(Source, texCoord + (params.SourceSize.zw * shift)).xyz - vec3(0.0, 0.5, 0.5);
}

highp float sinc(inout highp float x)
{
    x = max(abs(x), 9.9999997473787516355514526367188e-05);
    return sin(x) / x;
}

void main()
{
    int width = int(params.postfilter_taps);
    highp float bw_c = params.postfilter_chromacutoff / 3.0;
    highp float norm_c = 0.0;
    highp vec3 yiq = vec3(0.0);
    highp vec2 param = vec2(0.0);
    yiq.x = chroma_sample(param).x;
    int _109 = (-width) / 2;
    for (int i = _109; i <= (width / 2); i++)
    {
        highp float window = 0.540000021457672119140625 - (0.4600000083446502685546875 * cos((6.283185482025146484375 / float(width - 1)) * float((width / 2) + i)));
        highp float param_1 = (6.283185482025146484375 * bw_c) * float(i);
        highp float _147 = sinc(param_1);
        highp float chromafilt = (2.0 * bw_c) * _147;
        highp vec2 param_2 = vec2(float(i), 0.0);
        highp vec3 samp = chroma_sample(param_2);
        highp float filt = window * chromafilt;
        highp vec3 _164 = yiq;
        highp vec2 _166 = _164.yz + (samp.yz * vec2(filt));
        yiq.y = _166.x;
        yiq.z = _166.y;
        norm_c += filt;
    }
    yiq *= vec3(1.0, 1.0 / norm_c, 1.0 / norm_c);
    FragColor = vec4(dot(yiq, vec3(1.0, 0.9468820095062255859375, 0.62355697154998779296875)), dot(yiq, vec3(1.0, -0.2747879922389984130859375, -0.635690987110137939453125)), dot(yiq, vec3(1.0, -1.10854494571685791015625, 1.7090070247650146484375)), 0.0);
}

