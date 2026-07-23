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
    highp float iterations;
    highp float threshold;
    highp float range;
    highp float grain;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float rand(highp float x)
{
    return fract(x * 0.024390242993831634521484375);
}

highp float mod289(highp float x)
{
    return x - (floor(x / 289.0) * 289.0);
}

highp float permute(highp float x)
{
    highp float param = ((34.0 * x) + 1.0) * x;
    return mod289(param);
}

highp vec4 average(highp sampler2D tex, highp vec2 coord, highp float range, inout highp float h)
{
    highp float param = h;
    highp float dist = rand(param) * range;
    highp float param_1 = h;
    h = permute(param_1);
    highp float param_2 = h;
    highp float dir = rand(param_2) * 6.283185482025146484375;
    highp float param_3 = h;
    h = permute(param_3);
    highp vec2 o = vec2(cos(dir), sin(dir));
    highp vec2 pt = params.SourceSize.zw * dist;
    highp vec4 ref[4];
    ref[0] = texture(tex, coord + (pt * vec2(o.x, o.y)));
    ref[1] = texture(tex, coord + (pt * vec2(-o.y, o.x)));
    ref[2] = texture(tex, coord + (pt * vec2(-o.x, -o.y)));
    ref[3] = texture(tex, coord + (pt * vec2(o.y, -o.x)));
    return (((ref[0] + ref[1]) + ref[2]) + ref[3]) * 0.25;
}

void main()
{
    highp float param = (sin(vTexCoord.x / vTexCoord.y) * mod(float(params.FrameCount), 79.0)) + 22.7590007781982421875;
    highp vec3 m = vec3(vTexCoord, rand(param)) + vec3(1.0);
    highp float param_1 = m.x;
    highp float param_2 = permute(param_1) + m.y;
    highp float param_3 = permute(param_2) + m.z;
    highp float h = permute(param_3);
    highp vec4 color = texture(Source, vTexCoord);
    for (int i = 1; i <= int(params.iterations); i++)
    {
        highp vec2 param_4 = vTexCoord;
        highp float param_5 = float(i) * params.range;
        highp float param_6 = h;
        highp vec4 _248 = average(Source, param_4, param_5, param_6);
        h = param_6;
        highp vec4 avg = _248;
        highp vec4 diff = abs(color - avg);
        bvec4 _268 = greaterThan(diff, vec4(params.threshold / (float(i) * 10.0)));
        color = vec4(_268.x ? color.x : avg.x, _268.y ? color.y : avg.y, _268.z ? color.z : avg.z, _268.w ? color.w : avg.w);
    }
    if (params.grain > 0.0)
    {
        highp float param_7 = h;
        highp vec3 _noise;
        _noise.x = rand(param_7);
        highp float param_8 = h;
        h = permute(param_8);
        highp float param_9 = h;
        _noise.y = rand(param_9);
        highp float param_10 = h;
        h = permute(param_10);
        highp float param_11 = h;
        _noise.z = rand(param_11);
        highp float param_12 = h;
        h = permute(param_12);
        highp vec4 _308 = color;
        highp vec3 _310 = _308.xyz + ((_noise - vec3(0.5)) * params.grain);
        color.x = _310.x;
        color.y = _310.y;
        color.z = _310.z;
    }
    FragColor = color;
}

