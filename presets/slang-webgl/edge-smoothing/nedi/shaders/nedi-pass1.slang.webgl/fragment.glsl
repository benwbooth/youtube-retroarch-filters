#version 300 es
precision highp float;
precision highp int;

const vec2 _74[4] = vec2[](vec2(-1.0, 0.0), vec2(1.0, 0.0), vec2(0.0, 1.0), vec2(0.0, -1.0));
const float _113[4] = float[](4.0, 1.0, 1.0, 1.0);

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
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec2 solve(highp mat2 A, highp vec2 b)
{
    return vec2(determinant(mat2(vec2(b), vec2(A[1]))), determinant(mat2(vec2(A[0]), vec2(b)))) / vec2(determinant(A));
}

void main()
{
    highp vec2 tex = vTexCoord;
    highp vec4 c0 = texture(Source, tex);
    highp mat4x2 wind1 = mat4x2(vec2(-1.0, 0.0), vec2(1.0, 0.0), vec2(0.0, 1.0), vec2(0.0, -1.0));
    highp mat4x2 wind2 = mat4x2(vec2(-1.0, 2.0), vec2(1.0, -2.0), vec2(2.0, 1.0), vec2(-2.0, -1.0));
    highp mat4x2 wind3 = mat4x2(vec2(-2.0, -1.0), vec2(2.0, 1.0), vec2(-1.0, 2.0), vec2(1.0, -2.0));
    highp mat4x2 wind4 = mat4x2(vec2(-3.0, 0.0), vec2(3.0, 0.0), vec2(0.0, 3.0), vec2(0.0, -3.0));
    highp mat4x2 wind[4] = mat4x2[](wind1, wind2, wind3, wind4);
    highp mat2 R = mat2(vec2(0.0), vec2(0.0));
    highp vec2 r = vec2(0.0);
    for (int k = 0; k < 4; k++)
    {
        highp vec4 y = vec4(dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * wind[k][0])).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0, dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * wind[k][1])).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0, dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * wind[k][2])).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0, dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * wind[k][3])).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0);
        highp vec2 _304 = vec2((dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * (wind[k][0] + (_74[0] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * (wind[k][0] + (_74[1] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0), (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * (wind[k][0] + (_74[2] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * (wind[k][0] + (_74[3] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0));
        highp vec2 _395 = vec2((dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * (wind[k][1] + (_74[0] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * (wind[k][1] + (_74[1] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0), (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * (wind[k][1] + (_74[2] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * (wind[k][1] + (_74[3] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0));
        highp vec2 _486 = vec2((dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * (wind[k][2] + (_74[0] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * (wind[k][2] + (_74[1] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0), (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * (wind[k][2] + (_74[2] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * (wind[k][2] + (_74[3] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0));
        highp vec2 _577 = vec2((dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * (wind[k][3] + (_74[0] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * (wind[k][3] + (_74[1] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0), (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * (wind[k][3] + (_74[2] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * (wind[k][3] + (_74[3] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0));
        highp mat4x2 C = mat4x2(vec2(_304), vec2(_395), vec2(_486), vec2(_577));
        highp mat2 _600 = (C * _113[k]) * transpose(C);
        R = mat2(R[0] + _600[0], R[1] + _600[1]);
        r += ((C * _113[k]) * y);
    }
    highp float n = 24.0;
    R = R * (1.0 / n);
    r /= vec2(n);
    highp float e = 1.0 - params.NEDI_E;
    highp mat2 _640 = mat2(vec2(1.0, 0.0), vec2(0.0, 1.0)) * (e * e);
    highp mat2 param = mat2(R[0] + _640[0], R[1] + _640[1]);
    highp vec2 param_1 = r + vec2((e * e) / 2.0);
    highp vec2 a = solve(param, param_1);
    a = vec2(0.25) + (vec2(0.4999000132083892822265625, -0.4999000132083892822265625) * clamp(a.x - a.y, -1.0, 1.0));
    highp mat2x3 _748 = mat2x3(vec3(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * _74[0])).xyz + texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * _74[1])).xyz), vec3(texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * _74[2])).xyz + texture(Source, tex + (vec2(1.0 * params.SourceSize.z, 0.4999000132083892822265625 * params.SourceSize.w) * _74[3])).xyz)) * mat2(a, a);
    highp mat2x3 x = _748;
    highp vec3 c = x[0];
    bool _760 = fract((tex.x * params.SourceSize.x) / 2.0) < 0.4999000132083892822265625;
    bool _770;
    if (_760)
    {
        _770 = fract(tex.y * params.SourceSize.y) < 0.4999000132083892822265625;
    }
    else
    {
        _770 = _760;
    }
    bool _792;
    if (!_770)
    {
        bool _781 = fract((tex.x * params.SourceSize.x) / 2.0) > 0.4999000132083892822265625;
        bool _791;
        if (_781)
        {
            _791 = fract(tex.y * params.SourceSize.y) > 0.4999000132083892822265625;
        }
        else
        {
            _791 = _781;
        }
        _792 = _791;
    }
    else
    {
        _792 = _770;
    }
    if (_792)
    {
        FragColor = c0;
    }
    else
    {
        FragColor = vec4(c, 1.0);
    }
}

