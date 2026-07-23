#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    uint FrameCount;
    highp float kernel_half;
    highp float ntsc_sat;
    highp float ntsc_res;
    highp float ntsc_bri;
    highp float ntsc_hue;
    highp float ntsc_sharp;
    highp float fring;
    highp float afacts;
    highp float ntsc_bleed;
    highp float LUMA_CUTOFF;
    highp float stat_ph;
    highp float dummy;
    highp float pi_mod;
    highp float vert_scal;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp float modulo = 3.0;
    if (global.OriginalSize.x > 300.0)
    {
        modulo = 2.0;
    }
    highp float phase = ((floor(vTexCoord.x * params.SourceSize.x) * params.pi_mod) * 0.01745299994945526123046875) + ((mod(floor(vTexCoord.y * params.SourceSize.y), modulo) * 3.141592502593994140625) * params.vert_scal);
    phase += params.ntsc_hue;
    if (params.stat_ph == 1.0)
    {
        phase += (sin(mod(float(params.FrameCount / 2u), 2.0)) * 3.141592502593994140625);
    }
    highp vec3 YUV = texture(Source, vTexCoord).xyz;
    YUV *= mat3(vec3(0.29890000820159912109375, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(0.595899999141693115234375, -0.2743999958038330078125, -0.3215999901294708251953125), vec3(0.21150000393390655517578125, -0.52289998531341552734375, 0.311399996280670166015625));
    YUV *= vec3(params.ntsc_bri, cos(phase), sin(phase));
    highp float signal = (YUV.x + YUV.y) + YUV.z;
    FragColor = vec4(vec3(signal), 1.0);
}

