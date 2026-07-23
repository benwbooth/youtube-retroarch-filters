#version 300 es
precision highp float;
precision highp int;

const vec4 _416[3] = vec4[](vec4(1.0, 0.866025388240814208984375, 0.5, -1.0341155557737347070457190056914e-13), vec4(-0.5, -0.866025388240814208984375, -1.0, -0.866025388240814208984375), vec4(-0.5, 3.1067875594197047472988515437464e-13, 0.5, 0.866025388240814208984375));
const vec4 _438[3] = vec4[](vec4(0.0, 0.5, 0.866025388240814208984375, 1.0), vec4(0.866025388240814208984375, 0.5, -2.0682311115474694140914380113827e-13, -0.5), vec4(-0.866025388240814208984375, -1.0, -0.866025388240814208984375, -0.5));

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
    highp vec4 encode_passSize;
};

uniform Push params;

uniform highp sampler2D encode_pass;
uniform highp sampler2D Source;

in highp vec2 texCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 decode_sample(highp vec2 shift)
{
    highp vec2 coord = texCoord + (params.encode_passSize.zw * shift);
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
    bool _58;
    if (!_50)
    {
        _58 = coord.y < 0.0;
    }
    else
    {
        _58 = _50;
    }
    bool _65;
    if (!_58)
    {
        _65 = coord.y > 1.0;
    }
    else
    {
        _65 = _58;
    }
    if (_65)
    {
        return vec4(0.0);
    }
    return ((texture(encode_pass, coord) * vec4(1.70089995861053466796875)) + vec4(-0.256900012493133544921875)) / vec4(1.4440000057220458984375);
}

highp vec3 filtsample(highp vec2 shift)
{
    highp vec2 coord = texCoord + (params.SourceSize.zw * shift);
    bool _99 = coord.x < 0.0;
    bool _106;
    if (!_99)
    {
        _106 = coord.x > 1.0;
    }
    else
    {
        _106 = _99;
    }
    bool _113;
    if (!_106)
    {
        _113 = coord.y < 0.0;
    }
    else
    {
        _113 = _106;
    }
    bool _120;
    if (!_113)
    {
        _120 = coord.y > 1.0;
    }
    else
    {
        _120 = _113;
    }
    if (_120)
    {
        return vec3(0.0);
    }
    return texture(Source, texCoord + (params.SourceSize.zw * shift)).xyz - vec3(0.0, 0.5, 0.5);
}

void main()
{
    highp vec2 param = vec2(-1.0, 0.0);
    highp vec2 param_1 = vec2(0.0);
    highp vec2 param_2 = vec2(1.0, 0.0);
    highp vec4 samps[3] = vec4[](decode_sample(param), decode_sample(param_1), decode_sample(param_2));
    highp vec2 param_3 = vec2(-2.0, -1.0);
    highp vec4 s1 = decode_sample(param_3);
    highp vec2 param_4 = vec2(-1.0);
    highp vec4 s2 = decode_sample(param_4);
    highp vec2 param_5 = vec2(0.0, -1.0);
    highp vec4 s3 = decode_sample(param_5);
    highp vec2 param_6 = vec2(1.0, -1.0);
    highp vec4 s4 = decode_sample(param_6);
    highp vec4 samps_prev[3] = vec4[](vec4(s1.zw, s2.xy), vec4(s2.zw, s3.xy), vec4(s3.zw, s4.xy));
    highp vec2 param_7 = vec2(-1.0, 1.0);
    s1 = decode_sample(param_7);
    highp vec2 param_8 = vec2(0.0, 1.0);
    s2 = decode_sample(param_8);
    highp vec2 param_9 = vec2(1.0);
    s3 = decode_sample(param_9);
    highp vec2 param_10 = vec2(2.0, 1.0);
    s4 = decode_sample(param_10);
    highp vec4 samps_next[3] = vec4[](vec4(s1.zw, s2.xy), vec4(s2.zw, s3.xy), vec4(s3.zw, s4.xy));
    uint x = uint(floor(texCoord.x * params.SourceSize.x));
    uint y = uint(floor(texCoord.y * params.SourceSize.y));
    uint p = ((x + y) + params.FrameCount) % 3u;
    highp vec2 param_11 = vec2(0.0);
    highp vec3 filt = filtsample(param_11);
    highp vec2 param_12 = vec2(-1.0, 0.0);
    highp vec2 param_13 = vec2(1.0, 0.0);
    highp vec3 filt_cur = ((filt + filtsample(param_12)) + filtsample(param_13)) / vec3(3.0);
    highp vec2 param_14 = vec2(0.0, -1.0);
    highp vec2 param_15 = vec2(-1.0);
    highp vec2 param_16 = vec2(1.0, -1.0);
    highp vec3 filt_prev = ((filtsample(param_14) + filtsample(param_15)) + filtsample(param_16)) / vec3(3.0);
    highp vec2 param_17 = vec2(0.0, 1.0);
    highp vec2 param_18 = vec2(-1.0, 1.0);
    highp vec2 param_19 = vec2(1.0);
    highp vec3 filt_next = ((filtsample(param_17) + filtsample(param_18)) + filtsample(param_19)) / vec3(3.0);
    highp vec3 dif1 = filt_cur - filt_prev;
    highp vec3 dif2 = filt_cur - filt_next;
    highp float xprev = clamp(0.5 - sqrt(dot(dif1, dif1)), 0.0, 0.5);
    highp float xnext = clamp(0.5 - sqrt(dot(dif2, dif2)), 0.0, 0.5);
    highp float xcur = clamp(xprev + xnext, 0.0, 0.5);
    highp float scale = (xcur + 9.9999997473787516355514526367188e-05) / ((xprev + xnext) + 9.9999997473787516355514526367188e-05);
    xprev *= scale;
    xnext *= scale;
    highp float xfilt = 1.0 - (2.0 * xcur);
    highp vec3 yiq = vec3(0.0);
    yiq.x = ((xcur * dot(samps[1], vec4(1.0))) + (xprev * dot(samps_prev[1], vec4(1.0)))) + (xnext * dot(samps_next[1], vec4(1.0)));
    for (uint i = 0u; i < 3u; i++)
    {
        samps[i] = ((samps[i] * xcur) - (samps_prev[i] * xprev)) - (samps_next[i] * xnext);
        yiq.y += dot(samps[i], _416[((i + p) + 2u) % 3u]);
        yiq.z += dot(samps[i], _438[((i + p) + 2u) % 3u]);
    }
    yiq *= vec3(0.25, 0.16666667163372039794921875, 0.16666667163372039794921875);
    yiq += (filt * xfilt);
    FragColor = vec4(yiq + vec3(0.0, 0.5, 0.5), 0.0);
}

