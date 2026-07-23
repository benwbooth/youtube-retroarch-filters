#version 300 es
precision highp float;
precision highp int;

const vec2 _85[4] = vec2[](vec2(-1.0), vec2(1.0), vec2(-1.0, 1.0), vec2(1.0, -1.0));
const float _126[4] = float[](4.0, 1.0, 1.0, 1.0);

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
    highp vec2 tex = vTexCoord + vec2(0.0, 0.25 * params.SourceSize.w);
    highp vec4 c0 = texture(Source, tex);
    highp mat4x2 wind1 = mat4x2(vec2(-1.0), vec2(1.0), vec2(-1.0, 1.0), vec2(1.0, -1.0));
    highp mat4x2 wind2 = mat4x2(vec2(-3.0, -1.0), vec2(3.0, 1.0), vec2(-1.0, 3.0), vec2(1.0, -3.0));
    highp mat4x2 wind3 = mat4x2(vec2(-3.0, 1.0), vec2(3.0, -1.0), vec2(1.0, 3.0), vec2(-1.0, -3.0));
    highp mat4x2 wind4 = mat4x2(vec2(-3.0), vec2(3.0), vec2(-3.0, 3.0), vec2(3.0, -3.0));
    highp mat4x2 wind[4] = mat4x2[](wind1, wind2, wind3, wind4);
    highp mat2 R = mat2(vec2(0.0), vec2(0.0));
    highp vec2 r = vec2(0.0);
    for (int k = 0; k < 4; k++)
    {
        highp vec4 y = vec4(dot(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * wind[k][0])).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0, dot(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * wind[k][1])).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0, dot(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * wind[k][2])).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0, dot(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * wind[k][3])).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0);
        highp vec2 _314 = vec2((dot(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * (wind[k][0] + (_85[0] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * (wind[k][0] + (_85[1] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0), (dot(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * (wind[k][0] + (_85[2] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * (wind[k][0] + (_85[3] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0));
        highp vec2 _405 = vec2((dot(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * (wind[k][1] + (_85[0] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * (wind[k][1] + (_85[1] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0), (dot(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * (wind[k][1] + (_85[2] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * (wind[k][1] + (_85[3] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0));
        highp vec2 _496 = vec2((dot(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * (wind[k][2] + (_85[0] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * (wind[k][2] + (_85[1] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0), (dot(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * (wind[k][2] + (_85[2] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * (wind[k][2] + (_85[3] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0));
        highp vec2 _587 = vec2((dot(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * (wind[k][3] + (_85[0] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * (wind[k][3] + (_85[1] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0), (dot(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * (wind[k][3] + (_85[2] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0) + (dot(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * (wind[k][3] + (_85[3] * 2.0)))).xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) + 0.0));
        highp mat4x2 C = mat4x2(vec2(_314), vec2(_405), vec2(_496), vec2(_587));
        highp mat2 _610 = (C * _126[k]) * transpose(C);
        R = mat2(R[0] + _610[0], R[1] + _610[1]);
        r += ((C * _126[k]) * y);
    }
    highp float n = 24.0;
    R = R * (1.0 / n);
    r /= vec2(n);
    highp float e = 1.0 - params.NEDI_E;
    highp mat2 _652 = mat2(vec2(1.0, 0.0), vec2(0.0, 1.0)) * (e * e);
    highp mat2 param = mat2(R[0] + _652[0], R[1] + _652[1]);
    highp vec2 param_1 = r + vec2((e * e) / 2.0);
    highp vec2 a = solve(param, param_1);
    a = vec2(0.25) + (vec2(0.4999000132083892822265625, -0.4999000132083892822265625) * clamp(a.x - a.y, -1.0, 1.0));
    highp mat2x3 _758 = mat2x3(vec3(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * _85[0])).xyz + texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * _85[1])).xyz), vec3(texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * _85[2])).xyz + texture(Source, tex + (vec2(0.499989986419677734375 / params.SourceSize.x, 0.499989986419677734375 / params.SourceSize.y) * _85[3])).xyz)) * mat2(a, a);
    highp mat2x3 x = _758;
    highp vec3 c = x[0];
    if (fract(tex.x * params.SourceSize.x) < 0.499998986721038818359375)
    {
        FragColor = c0;
    }
    else
    {
        FragColor = vec4(c, 1.0);
    }
}

