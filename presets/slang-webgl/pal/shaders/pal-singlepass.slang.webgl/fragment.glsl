#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    highp float FIR_GAIN;
    highp float FIR_INVGAIN;
    highp float PHASE_NOISE;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float FIR[20];
highp float counts_per_scanline_reciprocal;
highp float invx;
highp float width_ratio;
highp float altv;
highp float height_ratio;

highp float rand(highp vec2 co)
{
    highp float a = 12.98980045318603515625;
    highp float b = 78.233001708984375;
    highp float c = 43758.546875;
    highp float dt = dot(co, vec2(a, b));
    highp float sn = mod(dt, 3.1400001049041748046875);
    return fract(sin(sn) * c);
}

highp vec2 modem_uv(highp vec2 xy, highp float ofs)
{
    highp float t = (xy.x + (ofs * invx)) * global.SourceSize.x;
    highp float wt = ((t * 2.0) * 3.1415927410125732421875) / width_ratio;
    highp float sinwt = sin(wt);
    highp float coswt = cos(wt + altv);
    highp vec3 rgb = texture(Source, vec2((ofs * invx) + xy.x, xy.y)).xyz;
    highp vec3 yuv = mat3(vec3(0.2989999949932098388671875, -0.14712999761104583740234375, 0.6150000095367431640625), vec3(0.58700001239776611328125, -0.2888599932193756103515625, -0.514990985393524169921875), vec3(0.114000000059604644775390625, 0.43599998950958251953125, -0.100010000169277191162109375)) * rgb;
    highp float signal = clamp((yuv.x + (yuv.y * sinwt)) + (yuv.z * coswt), 0.0, 1.0);
    if (params.PHASE_NOISE != 0.0)
    {
        highp vec2 seed = xy.yy * float(global.FrameCount);
        highp vec2 param = seed;
        wt += (params.PHASE_NOISE * (rand(param) - 0.5));
        sinwt = sin(wt);
        coswt = cos(wt + altv);
    }
    return vec2(signal * sinwt, signal * coswt);
}

highp float modulated(highp vec2 xy, highp float sinwt, highp float coswt)
{
    highp vec3 rgb = texture(Source, vec2((0.0 * invx) + xy.x, xy.y)).xyz;
    highp vec3 yuv = mat3(vec3(0.2989999949932098388671875, -0.14712999761104583740234375, 0.6150000095367431640625), vec3(0.58700001239776611328125, -0.2888599932193756103515625, -0.514990985393524169921875), vec3(0.114000000059604644775390625, 0.43599998950958251953125, -0.100010000169277191162109375)) * rgb;
    return clamp((yuv.x + (yuv.y * sinwt)) + (yuv.z * coswt), 0.0, 1.0);
}

void main()
{
    FIR = float[](-0.00803027115762233734130859375, 0.00310790608637034893035888671875, 0.016841351985931396484375, 0.0325451605021953582763671875, 0.0493601374328136444091796875, 0.06625671684741973876953125, 0.0821201503276824951171875, 0.095848433673381805419921875, 0.10645301640033721923828125, 0.113151423633098602294921875, 0.11544184386730194091796875, 0.113151423633098602294921875, 0.10645301640033721923828125, 0.095848433673381805419921875, 0.0821201503276824951171875, 0.06625671684741973876953125, 0.0493601374328136444091796875, 0.0325451605021953582763671875, 0.016841351985931396484375, 0.00310790608637034893035888671875);
    counts_per_scanline_reciprocal = 0.00352420913986861705780029296875;
    highp vec2 xy = vTexCoord;
    width_ratio = global.SourceSize.x * counts_per_scanline_reciprocal;
    height_ratio = global.SourceSize.y / 312.0;
    altv = mod(floor((xy.y * 312.0) + 0.5), 2.0) * 3.1415927410125732421875;
    invx = 0.25 * counts_per_scanline_reciprocal;
    highp vec2 filtered = vec2(0.0);
    for (int i = 0; i < 20; i++)
    {
        highp vec2 param = xy;
        highp float param_1 = float(i) - 10.0;
        highp vec2 uv = modem_uv(param, param_1);
        filtered += ((uv * params.FIR_GAIN) * FIR[i]);
    }
    highp float t = xy.x * global.SourceSize.x;
    highp float wt = ((t * 2.0) * 3.1415927410125732421875) / width_ratio;
    highp float sinwt = sin(wt);
    highp float coswt = cos(wt + altv);
    highp vec2 param_2 = xy;
    highp float param_3 = sinwt;
    highp float param_4 = coswt;
    highp float luma = modulated(param_2, param_3, param_4) - (params.FIR_INVGAIN * ((filtered.x * sinwt) + (filtered.y * coswt)));
    highp vec3 yuv_result = vec3(luma, filtered.x, filtered.y);
    FragColor = vec4(mat3(vec3(1.0), vec3(0.0, -0.3946500122547149658203125, 2.0321099758148193359375), vec3(1.13982999324798583984375, -0.5806000232696533203125, 0.0)) * yuv_result, 1.0);
}

