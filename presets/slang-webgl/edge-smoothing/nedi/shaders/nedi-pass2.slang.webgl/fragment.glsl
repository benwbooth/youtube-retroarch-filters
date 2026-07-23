#version 300 es
precision highp float;
precision highp int;

const vec2 _76[4] = vec2[](vec2(-1.0), vec2(1.0), vec2(-1.0, 1.0), vec2(1.0, -1.0));
const float _117[4] = float[](4.0, 1.0, 1.0, 1.0);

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
    highp vec2 tex = vTexCoord - (vec2(0.4999000132083892822265625) / params.SourceSize.xy);
    highp mat4x2 wind1 = mat4x2(vec2(-1.0), vec2(1.0), vec2(-1.0, 1.0), vec2(1.0, -1.0));
    highp mat4x2 wind2 = mat4x2(vec2(-3.0, -1.0), vec2(3.0, 1.0), vec2(-1.0, 3.0), vec2(1.0, -3.0));
    highp mat4x2 wind3 = mat4x2(vec2(-3.0, 1.0), vec2(3.0, -1.0), vec2(1.0, 3.0), vec2(-1.0, -3.0));
    highp mat4x2 wind4 = mat4x2(vec2(-3.0), vec2(3.0), vec2(-3.0, 3.0), vec2(3.0, -3.0));
    highp mat4x2 wind[4] = mat4x2[](wind1, wind2, wind3, wind4);
    highp mat2 R = mat2(vec2(0.0), vec2(0.0));
    highp vec2 r = vec2(0.0);
    for (int k = 0; k < 4; k++)
    {
        highp vec4 y = vec4(dot(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * wind[k][0])).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) + 0.0, dot(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * wind[k][1])).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) + 0.0, dot(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * wind[k][2])).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) + 0.0, dot(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * wind[k][3])).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) + 0.0);
        highp vec2 _310 = vec2((dot(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * (wind[k][0] + (_76[0] * 4.0)))).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) + 0.0) + (dot(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * (wind[k][0] + (_76[1] * 4.0)))).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) + 0.0), (dot(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * (wind[k][0] + (_76[2] * 4.0)))).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) + 0.0) + (dot(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * (wind[k][0] + (_76[3] * 4.0)))).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) + 0.0));
        highp vec2 _401 = vec2((dot(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * (wind[k][1] + (_76[0] * 4.0)))).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) + 0.0) + (dot(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * (wind[k][1] + (_76[1] * 4.0)))).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) + 0.0), (dot(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * (wind[k][1] + (_76[2] * 4.0)))).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) + 0.0) + (dot(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * (wind[k][1] + (_76[3] * 4.0)))).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) + 0.0));
        highp vec2 _492 = vec2((dot(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * (wind[k][2] + (_76[0] * 4.0)))).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) + 0.0) + (dot(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * (wind[k][2] + (_76[1] * 4.0)))).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) + 0.0), (dot(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * (wind[k][2] + (_76[2] * 4.0)))).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) + 0.0) + (dot(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * (wind[k][2] + (_76[3] * 4.0)))).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) + 0.0));
        highp vec2 _583 = vec2((dot(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * (wind[k][3] + (_76[0] * 4.0)))).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) + 0.0) + (dot(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * (wind[k][3] + (_76[1] * 4.0)))).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) + 0.0), (dot(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * (wind[k][3] + (_76[2] * 4.0)))).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) + 0.0) + (dot(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * (wind[k][3] + (_76[3] * 4.0)))).xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) + 0.0));
        highp mat4x2 C = mat4x2(vec2(_310), vec2(_401), vec2(_492), vec2(_583));
        highp mat2 _606 = (C * _117[k]) * transpose(C);
        R = mat2(R[0] + _606[0], R[1] + _606[1]);
        r += ((C * _117[k]) * y);
    }
    highp float n = 24.0;
    R = R * (1.0 / n);
    r /= vec2(n);
    highp float e = 1.0 - params.NEDI_E;
    highp mat2 _648 = mat2(vec2(1.0, 0.0), vec2(0.0, 1.0)) * (e * e);
    highp mat2 param = mat2(R[0] + _648[0], R[1] + _648[1]);
    highp vec2 param_1 = r + vec2((e * e) / 2.0);
    highp vec2 a = solve(param, param_1);
    a = vec2(0.25) + (vec2(0.4999000132083892822265625, -0.4999000132083892822265625) * clamp(a.x - a.y, -1.0, 1.0));
    highp mat2x3 _757 = mat2x3(vec3(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * _76[0])).xyz + texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * _76[1])).xyz), vec3(texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * _76[2])).xyz + texture(Source, tex + (vec2(0.499989986419677734375 * params.SourceSize.z, 0.499989986419677734375 * params.SourceSize.w) * _76[3])).xyz)) * mat2(a, a);
    highp mat2x3 x = _757;
    highp vec3 c = x[0];
    FragColor = vec4(c, 1.0);
}

