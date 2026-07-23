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
    highp float filter_taps;
    highp float lumacutoff;
    highp float chromacutoff;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 texCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 decode_sample(highp vec2 coord)
{
    bool _30 = coord.x < 0.0;
    bool _38;
    if (!_30)
    {
        _38 = coord.x > 1.0;
    }
    else
    {
        _38 = _30;
    }
    if (_38)
    {
        return vec4(0.0);
    }
    return ((texture(Source, coord) * vec4(1.70089995861053466796875)) + vec4(-0.256900012493133544921875)) / vec4(1.4440000057220458984375);
}

highp vec4 sinc(inout highp vec4 x)
{
    x = max(abs(x), vec4(9.9999997473787516355514526367188e-05));
    return sin(x) / x;
}

highp vec2 sinc(inout highp vec2 x)
{
    x = max(abs(x), vec2(9.9999997473787516355514526367188e-05));
    return sin(x) / x;
}

void main()
{
    int width = int(params.filter_taps);
    highp float bw_y = params.lumacutoff / 12.0;
    highp float bw_c = params.chromacutoff / 12.0;
    int x = int(floor(texCoord.x * params.SourceSize.x));
    int y = int(floor(texCoord.y * params.SourceSize.y));
    int p = ((x + y) + int(params.FrameCount)) % 3;
    highp float norm_y = 0.0;
    highp float norm_c = 0.0;
    highp vec3 yiq = vec3(0.0);
    highp vec2 param = texCoord + vec2(float((-width) / 2) * params.SourceSize.z, 0.0);
    highp vec4 samp = decode_sample(param);
    highp vec2 param_1 = texCoord + vec2(float(((-width) / 2) + 1) * params.SourceSize.z, 0.0);
    highp vec4 samp2 = decode_sample(param_1);
    int i = (-width) / 2;
    for (; i <= ((width / 2) - 2); i++)
    {
        highp vec4 window = vec4(0.540000021457672119140625) - (vec4(0.4600000083446502685546875) * cos(vec4(6.283185482025146484375 / float((4 * width) - 7)) * (vec4(float(4 * ((width / 2) + i))) + vec4(0.0, 1.0, 2.0, 3.0))));
        highp vec4 t = vec4(float(i * 4)) + vec4(-1.5, -0.5, 0.5, 1.5);
        highp vec4 param_2 = vec4(6.283185482025146484375 * bw_y) * t;
        highp vec4 _235 = sinc(param_2);
        highp vec4 lumafilt = vec4(2.0 * bw_y) * _235;
        highp vec4 param_3 = vec4(6.283185482025146484375 * bw_c) * t;
        highp vec4 _247 = sinc(param_3);
        highp vec4 chromafilt = vec4(2.0 * bw_c) * _247;
        highp vec2 param_4 = texCoord + vec2(float(i + 2) * params.SourceSize.z, 0.0);
        highp vec4 samp3 = decode_sample(param_4);
        highp vec4 rsamp = vec4(samp2.zw, samp3.xy);
        highp vec4 filt = window * lumafilt;
        yiq.x += (dot(samp, filt) + dot(rsamp, filt));
        norm_y += dot(vec4(1.0), filt);
        filt = window * chromafilt;
        yiq.y += dot(samp, filt * cos((vec4(0.0, 1.0, 2.0, 3.0) + vec4(float(4 * (i + p)))) * vec4(0.52359879016876220703125)));
        yiq.y += dot(rsamp, filt * cos((vec4(6.0, 7.0, 8.0, 9.0) + vec4(float(4 * (i + p)))) * vec4(0.52359879016876220703125)));
        yiq.z += dot(samp, filt * sin((vec4(0.0, 1.0, 2.0, 3.0) + vec4(float(4 * (i + p)))) * vec4(0.52359879016876220703125)));
        yiq.z += dot(rsamp, filt * sin((vec4(6.0, 7.0, 8.0, 9.0) + vec4(float(4 * (i + p)))) * vec4(0.52359879016876220703125)));
        norm_c += dot(vec4(1.0), filt);
        samp = samp2;
        samp2 = samp3;
    }
    highp vec2 window_1 = vec2(0.540000021457672119140625) - (vec2(0.4600000083446502685546875) * cos(vec2(6.283185482025146484375 / float((4 * width) - 7)) * (vec2(float(4 * ((width / 2) + i))) + vec2(0.0, 1.0))));
    highp vec2 t_1 = vec2(float(i * 4)) + vec2(-1.5, -0.5);
    highp vec2 param_5 = vec2(6.283185482025146484375 * bw_y) * t_1;
    highp vec2 _416 = sinc(param_5);
    highp vec2 lumafilt_1 = vec2(2.0 * bw_y) * _416;
    highp vec2 param_6 = vec2(6.283185482025146484375 * bw_c) * t_1;
    highp vec2 _428 = sinc(param_6);
    highp vec2 chromafilt_1 = vec2(2.0 * bw_c) * _428;
    highp vec2 filt_1 = window_1 * lumafilt_1;
    yiq.x += (dot(samp.xy, filt_1) + dot(samp2.zw, filt_1));
    norm_y += dot(vec2(1.0), filt_1);
    filt_1 = window_1 * chromafilt_1;
    yiq.y += dot(samp.xy, filt_1 * cos((vec2(0.0, 1.0) + vec2(float(4 * (i + p)))) * vec2(0.52359879016876220703125)));
    yiq.y += dot(samp2.zw, filt_1 * cos((vec2(6.0, 7.0) + vec2(float(4 * (i + p)))) * vec2(0.52359879016876220703125)));
    yiq.z += dot(samp.xy, filt_1 * sin((vec2(0.0, 1.0) + vec2(float(4 * (i + p)))) * vec2(0.52359879016876220703125)));
    yiq.z += dot(samp2.zw, filt_1 * sin((vec2(6.0, 7.0) + vec2(float(4 * (i + p)))) * vec2(0.52359879016876220703125)));
    norm_c += dot(vec2(1.0), filt_1);
    yiq *= vec3(0.5 / norm_y, 1.0 / norm_c, 1.0 / norm_c);
    FragColor = vec4(yiq + vec3(0.0, 0.5, 0.5), 0.0);
}

