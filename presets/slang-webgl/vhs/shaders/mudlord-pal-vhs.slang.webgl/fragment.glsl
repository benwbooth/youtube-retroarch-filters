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
    highp float frameShape;
    highp float frameLimit;
    highp float frameSharpness;
    highp float TVNoise;
    highp float PALSignal;
    highp float phosphors;
    highp float border;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float rand(highp float x)
{
    highp vec2 co = vec2(x);
    highp float a = 12.98980045318603515625;
    highp float b = 78.233001708984375;
    highp float c = 43758.546875;
    highp float dt = dot(co, vec2(a, b));
    highp float sn = mod(dt, 3.1400001049041748046875);
    return fract(sin(sn) * c);
}

highp vec2 crt(highp vec2 s, highp float e)
{
    highp vec2 tempvar = (s - vec2(0.5)) * 2.0;
    tempvar *= 0.5;
    tempvar.x *= (1.0 + pow(abs(tempvar.y) / e, 2.0));
    tempvar.y *= (1.0 + pow(abs(tempvar.x) / e, 2.0));
    tempvar += vec2(0.5);
    return tempvar;
}

void main()
{
    highp vec4 col = vec4(0.0);
    highp vec2 q = vTexCoord;
    highp vec2 uv = q;
    highp vec2 uv_q = uv;
    highp vec2 uv_n = uv_q;
    highp mat3 rgbtoyuv = mat3(vec3(0.2989999949932098388671875, -0.14699999988079071044921875, 0.6150000095367431640625), vec3(0.58700001239776611328125, -0.2890000045299530029296875, -0.51499998569488525390625), vec3(0.114000000059604644775390625, 0.43599998950958251953125, -0.100000001490116119384765625));
    highp mat3 yuvtorgb = mat3(vec3(1.0), vec3(0.0, -0.3950000107288360595703125, 2.032000064849853515625), vec3(1.13999998569488525390625, -0.58099997043609619140625, 0.0));
    highp float shade = 1.0;
    if (params.TVNoise == 1.0)
    {
        highp float param = (((uv_q.x * float(params.FrameCount)) * 0.100000001490116119384765625) + ((uv_q.y * float(params.FrameCount)) * 50.0)) + float(params.FrameCount);
        shade -= (rand(param) * 0.5);
    }
    if (params.PALSignal == 1.0)
    {
        highp vec3 yuv = vec3(0.0);
        highp float fix = 0.300000011920928955078125;
        highp float lumadelay = -0.00200000009499490261077880859375;
        for (int x = 10; x >= 0; x--)
        {
            highp float xx = float(x) / 10.0;
            if (xx < 0.0)
            {
                xx = 0.0;
            }
            highp float x1 = ((xx * (-0.0500000007450580596923828125)) * fix) + lumadelay;
            highp float x2 = ((xx * 0.100000001490116119384765625) * fix) + lumadelay;
            highp vec3 mult = (vec3(1.0) - pow(vec3(xx), vec3(0.20000000298023223876953125, 1.0, 1.0))) * 0.20000000298023223876953125;
            highp vec2 uv1 = uv_n + vec2(x1, 0.0);
            highp vec2 uv2 = uv_n + vec2(x2, 0.0);
            yuv += ((rgbtoyuv * texture(Source, uv1).xyz) * mult);
            yuv += ((rgbtoyuv * texture(Source, uv2).xyz) * mult);
        }
        yuv.x = (yuv.x * 0.20000000298023223876953125) + ((rgbtoyuv * texture(Source, uv_n).xyz).x * 0.800000011920928955078125);
        highp vec3 _279 = (yuvtorgb * yuv) * shade;
        col.x = _279.x;
        col.y = _279.y;
        col.z = _279.z;
    }
    else
    {
        highp vec3 _291 = texture(Source, uv_n).xyz;
        col.x = _291.x;
        col.y = _291.y;
        col.z = _291.z;
    }
    if (params.phosphors == 1.0)
    {
        highp float mod_factor = ((uv.y * params.OutputSize.y) * params.OutputSize.y) / params.OutputSize.y;
        highp vec3 dotMaskWeights = mix(vec3(1.0, 0.699999988079071044921875, 1.0), vec3(0.699999988079071044921875, 1.0, 0.699999988079071044921875), vec3(floor(mod(mod_factor, 2.0))));
        highp vec4 _327 = col;
        highp vec3 _329 = _327.xyz * dotMaskWeights;
        col.x = _329.x;
        col.y = _329.y;
        col.z = _329.z;
    }
    if (params.border == 1.0)
    {
        highp vec2 param_1 = uv;
        highp float param_2 = 2.0;
        highp vec2 p = vec2(-1.0) + (crt(param_1, param_2) * 2.0);
        highp float f = (1.0 - (p.x * p.x)) * (1.0 - (p.y * p.y));
        highp float frame = clamp(params.frameSharpness * (pow(f, params.frameShape) - params.frameLimit), 0.0, 1.0);
        highp vec4 _380 = col;
        highp vec3 _382 = _380.xyz * frame;
        col.x = _382.x;
        col.y = _382.y;
        col.z = _382.z;
    }
    FragColor = vec4(col.xyz, 1.0);
}

