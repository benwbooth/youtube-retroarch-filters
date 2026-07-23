#version 300 es
precision highp float;
precision highp int;

const vec2 _171[4] = vec2[](vec2(-1.0, 0.0), vec2(1.0, 0.0), vec2(0.0, 1.0), vec2(0.0, -1.0));
const float _224[4] = float[](4.0, 1.0, 1.0, 1.0);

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
    highp float NEDI_E;
    highp float FALLBACK_FILTER;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 get_fallback_filter_coeffs()
{
    highp vec4 filter_coeffs = vec4(0.4791666567325592041015625, 0.114341609179973602294921875, 0.114341609179973602294921875, 0.02083333395421504974365234375);
    if (params.FALLBACK_FILTER == 1.0)
    {
        filter_coeffs = vec4(0.686346828937530517578125, 0.0494245178997516632080078125, 0.0494245178997516632080078125, -0.084724806249141693115234375);
    }
    else
    {
        if (params.FALLBACK_FILTER == 2.0)
        {
            filter_coeffs = vec4(0.65041351318359375, 0.022349178791046142578125, 0.022349178791046142578125, -0.0585122220218181610107421875);
        }
        else
        {
            if (params.FALLBACK_FILTER == 3.0)
            {
                filter_coeffs = vec4(0.5625, -0.045907199382781982421875, -0.045907199382781982421875, -0.0625);
            }
        }
    }
    return filter_coeffs;
}

highp vec2 solve(highp mat2 A, highp vec2 b)
{
    highp vec2 x = vec2(0.25);
    highp vec2 r = b - (x * A);
    highp vec2 p = r;
    highp vec2 Ar = r * A;
    highp vec2 Ap = Ar;
    for (int k = 0; k < 2; k++)
    {
        highp float a = min(100.0, dot(r, Ar) / dot(Ap, Ap));
        x += (p * a);
        highp vec2 rk = r;
        highp vec2 Ark = Ar;
        r -= (Ap * a);
        Ar = r * A;
        highp float b_1 = dot(r, Ar) / dot(rk, Ark);
        p = r + (p * b_1);
        Ap = Ar + (Ap * b_1);
    }
    return x;
}

void main()
{
    highp vec2 tex = vTexCoord;
    highp vec4 c0 = texture(Source, tex);
    highp mat4x2 wind1 = mat4x2(vec2(-1.0, 0.0), vec2(1.0, 0.0), vec2(0.0, 1.0), vec2(0.0, -1.0));
    highp mat4x2 wind2 = mat4x2(vec2(-1.0, 2.0), vec2(1.0, -2.0), vec2(2.0, 1.0), vec2(-2.0, -1.0));
    highp mat4x2 wind3 = mat4x2(vec2(-1.0, -2.0), vec2(1.0, 2.0), vec2(-2.0, 1.0), vec2(2.0, -1.0));
    highp mat4x2 wind4 = mat4x2(vec2(-3.0, 0.0), vec2(3.0, 0.0), vec2(0.0, 3.0), vec2(0.0, -3.0));
    highp mat4x2 wind[4] = mat4x2[](wind1, wind2, wind3, wind4);
    highp mat2 R = mat2(vec2(0.0), vec2(0.0));
    highp vec2 r = vec2(0.0);
    highp vec3 d = vec3(0.0);
    highp vec4 fb_filter = get_fallback_filter_coeffs();
    fb_filter /= vec4(dot(fb_filter, vec4(4.0)));
    for (int k = 0; k < 4; k++)
    {
        highp vec4 y = vec4(dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * wind[k][0])).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0, dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * wind[k][1])).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0, dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * wind[k][2])).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0, dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * wind[k][3])).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0);
        highp vec2 _407 = vec2((dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * (wind[k][0] + (_171[0] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * (wind[k][0] + (_171[1] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0), (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * (wind[k][0] + (_171[2] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * (wind[k][0] + (_171[3] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0));
        highp vec2 _498 = vec2((dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * (wind[k][1] + (_171[0] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * (wind[k][1] + (_171[1] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0), (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * (wind[k][1] + (_171[2] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * (wind[k][1] + (_171[3] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0));
        highp vec2 _589 = vec2((dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * (wind[k][2] + (_171[0] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * (wind[k][2] + (_171[1] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0), (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * (wind[k][2] + (_171[2] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * (wind[k][2] + (_171[3] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0));
        highp vec2 _680 = vec2((dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * (wind[k][3] + (_171[0] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * (wind[k][3] + (_171[1] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0), (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * (wind[k][3] + (_171[2] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * (wind[k][3] + (_171[3] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0));
        highp mat4x2 C = mat4x2(vec2(_407), vec2(_498), vec2(_589), vec2(_680));
        highp mat2 _702 = (C * _224[k]) * transpose(C);
        R = mat2(R[0] + _702[0], R[1] + _702[1]);
        r += ((C * _224[k]) * y);
        highp vec3 _792 = d + ((((texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * wind[k][0])).xyz + texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * wind[k][1])).xyz) + texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * wind[k][2])).xyz) + texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * wind[k][3])).xyz) * fb_filter[k]);
        d = _792;
    }
    highp float n = 24.0;
    R = R * (1.0 / n);
    r /= vec2(n);
    highp float e = 1.0 - params.NEDI_E;
    highp mat2 _815 = mat2(vec2(1.0, 0.0), vec2(0.0, 1.0)) * (e * e);
    highp mat2 param = mat2(R[0] + _815[0], R[1] + _815[1]);
    highp vec2 param_1 = r + vec2((e * e) / 2.0);
    highp vec2 a = solve(param, param_1);
    a = vec2(0.25) + (vec2(0.5, -0.5) * clamp(a.x - a.y, -1.0, 1.0));
    highp vec3 col0 = texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * _171[0])).xyz;
    highp vec3 col1 = texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * _171[1])).xyz;
    highp vec3 col2 = texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * _171[2])).xyz;
    highp vec3 col3 = texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.5 * params.SourceSize.w) * _171[3])).xyz;
    highp vec3 min_sample = min(min(col0, col1), min(col2, col3));
    highp vec3 max_sample = max(max(col0, col1), max(col2, col3));
    d = clamp(d, min_sample * 0.949999988079071044921875, max_sample * 1.0499999523162841796875);
    highp mat2x3 x = mat2x3(vec3(col0 + col1), vec3(col2 + col3));
    highp vec3 c = x * a;
    highp float t = clamp(1.0 - (500.0 * dot(x[0] - x[1], x[0] - x[1])), 0.0, 1.0);
    c = mix(c, d, vec3(smoothstep(0.0, 1.0, t)));
    bool _985 = fract((tex.x * params.SourceSize.x) / 2.0) < 0.5;
    bool _995;
    if (_985)
    {
        _995 = fract(tex.y * params.SourceSize.y) < 0.5;
    }
    else
    {
        _995 = _985;
    }
    bool _1017;
    if (!_995)
    {
        bool _1006 = fract((tex.x * params.SourceSize.x) / 2.0) > 0.5;
        bool _1016;
        if (_1006)
        {
            _1016 = fract(tex.y * params.SourceSize.y) > 0.5;
        }
        else
        {
            _1016 = _1006;
        }
        _1017 = _1016;
    }
    else
    {
        _1017 = _995;
    }
    if (_1017)
    {
        FragColor = c0;
    }
    else
    {
        FragColor = vec4(c, 1.0);
    }
}

