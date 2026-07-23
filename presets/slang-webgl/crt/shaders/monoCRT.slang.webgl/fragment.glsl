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
    uint CurrentSubFrame;
    uint TotalSubFrames;
    highp float scanMax;
    highp float horzSharp;
    highp float brightBoost;
    highp float gammaIn;
    highp float gammaOut;
    highp float monoColParam;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 scale;
in highp vec2 vTexCoord;
in highp vec3 monoCol;
layout(location = 0) out highp vec4 FragColor;
int horzSharp;

highp float rand(highp vec2 n)
{
    return fract(sin(dot(n, vec2(12.98980045318603515625, 4.141399860382080078125))) * 43758.546875);
}

highp float _noise(highp vec2 p)
{
    highp vec2 ip = floor(p);
    highp vec2 u = fract(p);
    u = (u * u) * (vec2(3.0) - (u * 2.0));
    highp vec2 param = ip;
    highp vec2 param_1 = ip + vec2(1.0, 0.0);
    highp vec2 param_2 = ip + vec2(0.0, 1.0);
    highp vec2 param_3 = ip + vec2(1.0);
    highp float res = mix(mix(rand(param), rand(param_1), u.x), mix(rand(param_2), rand(param_3), u.x), u.y);
    return res * res;
}

highp vec3 envelopeRMS(highp sampler2D tex, highp vec2 uv, highp float rowUV)
{
    highp vec3 sum = vec3(0.0);
    int samples = 0;
    for (int i = -16; i <= 16; i++)
    {
        if (samples >= (((int(scale.y) * 3) - 1) / horzSharp))
        {
            break;
        }
        highp float offset = float(i) * params.OutputSize.z;
        highp vec3 s = pow(texture(tex, vec2(uv.x + offset, rowUV)).xyz, vec3(params.gammaIn));
        s = vec3(dot(s, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
        sum += s;
        samples++;
    }
    return pow(sum / vec3(float(samples)), vec3(1.0 / params.gammaOut));
}

void main()
{
    horzSharp = int(params.horzSharp);
    highp vec2 uv = vTexCoord;
    highp float uRows = params.SourceSize.y;
    highp float row = floor(uv.y * uRows);
    highp vec2 uvOff = vec2(0.0);
    highp float timer = float((params.FrameCount * params.TotalSubFrames) + params.CurrentSubFrame);
    highp vec2 param = sin((uv * params.OutputSize.xy) * vTexCoord) * mod(timer + 773.0, 3061.0);
    uvOff.x = _noise(param);
    highp vec2 param_1 = cos((uv * params.OutputSize.xy) * vTexCoord) * mod(timer + 967.0, 5673.0);
    uvOff.y = _noise(param_1);
    uvOff *= 0.0005000000237487256526947021484375;
    highp float rowUV = (row + 0.5) / uRows;
    highp float baseY = (row + 0.5) / uRows;
    highp vec2 param_2 = uv;
    highp float param_3 = rowUV;
    highp vec3 env = envelopeRMS(Source, param_2, param_3);
    env *= (params.scanMax + clamp(float(params.TotalSubFrames), 0.0, 1.0));
    highp float amp = 0.60000002384185791015625 / uRows;
    highp vec3 height = env * amp;
    highp float yDist = abs((uv.y - baseY) + uvOff.y);
    highp float edge = (30.0 - params.brightBoost) / 10000.0;
    highp float r = smoothstep(height.x * 0.5, (height.x * 0.5) - edge, yDist);
    highp float g = smoothstep(height.y * 0.5, (height.y * 0.5) - edge, yDist);
    highp float b = smoothstep(height.z * 0.5, (height.z * 0.5) - edge, yDist);
    highp vec3 col = vec3(r, g, b);
    col *= monoCol;
    FragColor = vec4(col, 1.0);
}

