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
    highp float AR_STRENGTH;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec2 sinc(highp vec2 x)
{
    return sin(x * 3.1415927410125732421875) / (x * 3.1415927410125732421875);
}

highp vec2 lanczos2(inout highp vec2 x)
{
    x = max(abs(x), vec2(9.9999997473787516355514526367188e-06));
    highp vec2 param = x;
    highp vec2 param_1 = x * 0.5;
    return sinc(param) * sinc(param_1);
}

highp vec4 sinc(highp vec4 x)
{
    return sin(x * 3.1415927410125732421875) / (x * 3.1415927410125732421875);
}

highp vec4 lanczos2(inout highp vec4 x)
{
    x = max(abs(x), vec4(9.9999997473787516355514526367188e-06));
    highp vec4 param = x;
    highp vec4 param_1 = x * 0.5;
    return sinc(param) * sinc(param_1);
}

void main()
{
    highp vec2 iTc = vTexCoord * params.SourceSize.xy;
    highp vec2 tc = floor(iTc - vec2(0.5)) + vec2(0.5);
    highp vec2 f = iTc - tc;
    highp vec2 param = f + vec2(1.0);
    highp vec2 _103 = lanczos2(param);
    highp vec2 w0 = _103;
    highp vec4 param_1 = vec4(f, vec2(1.0) - f);
    highp vec4 _114 = lanczos2(param_1);
    highp vec4 w12 = _114;
    highp vec2 w[3];
    w[0] = w0;
    w[1] = w12.xy + w12.zw;
    w[2] = (vec2(1.0) - w[0]) - w[1];
    highp vec2 Sample[3];
    Sample[0] = (tc - vec2(1.0)) * params.SourceSize.zw;
    Sample[1] = (tc + (w12.zw / w[1])) * params.SourceSize.zw;
    Sample[2] = (tc + vec2(2.0)) * params.SourceSize.zw;
    highp vec3 CT = texture(Source, vec2(Sample[1].x, Sample[0].y)).xyz;
    highp vec3 CL = texture(Source, vec2(Sample[0].x, Sample[1].y)).xyz;
    highp vec3 CC = texture(Source, vec2(Sample[1].x, Sample[1].y)).xyz;
    highp vec3 CR = texture(Source, vec2(Sample[2].x, Sample[1].y)).xyz;
    highp vec3 CB = texture(Source, vec2(Sample[1].x, Sample[2].y)).xyz;
    highp vec4 SW4 = vec4(w[1].x, w[0].x, w[1].x, w[2].x) * vec4(w[0].y, w[1].y, w[1].y, w[1].y);
    highp float SW = w[1].x * w[2].y;
    highp vec3 color = (mat4x3(vec3(CT), vec3(CL), vec3(CC), vec3(CR)) * SW4) + (CB * SW);
    color /= vec3(dot(SW4, vec4(1.0)) + SW);
    highp vec3 aux = color;
    highp vec3 min_sample = min(min(min(CC, CT), CL), min(CR, CB));
    highp vec3 max_sample = max(max(max(CC, CT), CL), max(CR, CB));
    color = clamp(color, min_sample, max_sample);
    color = mix(aux, color, step(vec3(0.0), ((CL - CC) * (CC - CR)) + ((CB - CC) * (CC - CT))) * params.AR_STRENGTH);
    FragColor = vec4(color, 1.0);
}

