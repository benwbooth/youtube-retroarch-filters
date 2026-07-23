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
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp float signalResolution;
    highp float addNoise;
    highp float noiseStrength;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float rand(highp vec2 co)
{
    return fract(sin(dot(co, vec2(12.98980045318603515625, 78.233001708984375))) * 43758.546875);
}

void main()
{
    highp float offset = fract((vTexCoord.x * params.SourceSize.x) - 0.500010013580322265625);
    highp float signal = 0.0;
    highp float range = ceil(0.500010013580322265625 + (params.SourceSize.x / params.signalResolution));
    range = min(range, 255.0);
    highp float _63 = 1.0 - range;
    for (highp float i = _63; i < (1.0 + range); i += 1.0)
    {
        highp float _192 = ((((3.1415927410125732421875 * (params.signalResolution * params.SourceSize.z)) * min(abs(offset - i) + 0.5, 1.0 / (params.signalResolution * params.SourceSize.z))) + sin((3.1415927410125732421875 * (params.signalResolution * params.SourceSize.z)) * min(abs(offset - i) + 0.5, 1.0 / (params.signalResolution * params.SourceSize.z)))) - ((3.1415927410125732421875 * (params.signalResolution * params.SourceSize.z)) * min(max(abs(offset - i) - 0.5, (-1.0) / (params.signalResolution * params.SourceSize.z)), 1.0 / (params.signalResolution * params.SourceSize.z)))) - sin((3.1415927410125732421875 * (params.signalResolution * params.SourceSize.z)) * min(max(abs(offset - i) - 0.5, (-1.0) / (params.signalResolution * params.SourceSize.z)), 1.0 / (params.signalResolution * params.SourceSize.z)));
        signal += (texture(Source, vec2(vTexCoord.x - ((offset - i) / params.SourceSize.x), vTexCoord.y)).x * (_192 / 6.283185482025146484375));
    }
    if (params.addNoise > 0.0)
    {
        highp vec2 pos = vTexCoord * params.SourceSize.xy;
        signal -= 0.5;
        highp vec2 param = vec2(pos.x * pos.y, float(params.FrameCount));
        signal += ((rand(param) - 0.500010013580322265625) * params.noiseStrength);
        signal += 0.5;
    }
    FragColor = vec4(signal);
}

