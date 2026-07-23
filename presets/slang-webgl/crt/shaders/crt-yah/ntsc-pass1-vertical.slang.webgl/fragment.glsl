#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp vec4 OutputSize;
    highp vec4 InputSize;
    highp vec4 FinalViewportSize;
    uint FrameCount;
    uint FrameTimeDelta;
    highp float GLOBAL_MASTER;
    highp float SCREEN_RESOLUTION_SCALE;
    highp float SCREEN_ORIENTATION;
    highp float SCREEN_SCALE;
    highp float SCREEN_FREQUENCY;
};

uniform UBO global;

struct Push
{
    highp float NTSC_PROFILE;
    highp float NTSC_SAMPLES;
    highp float NTSC_PHASE;
    highp float NTSC_SCALE;
    highp float NTSC_SHIFT;
    highp float NTSC_JITTER;
};

uniform Push param;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 TexCoord;
in highp vec2 PixCoord;
flat in int Phase;
in highp vec3 ChromaProfile;
flat in uint FrameCount;
in highp float Brightness;
in highp float Fringing;
in highp float Artifacting;
in highp float Saturation;

bool is_portrait(highp vec2 size)
{
    return size.y > size.x;
}

int get_orientation(highp vec2 size)
{
    highp vec2 param_1 = size;
    return int(is_portrait(param_1));
}

int get_orientation(highp vec2 size, int orientation)
{
    int _78;
    if (orientation > 0)
    {
        _78 = orientation - 1;
    }
    else
    {
        highp vec2 param_1 = size;
        _78 = get_orientation(param_1);
    }
    return _78;
}

highp vec3 rgb_to_yiq(highp vec3 rgb)
{
    return rgb * mat3(vec3(0.29890000820159912109375, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(0.595899999141693115234375, -0.2743999958038330078125, -0.3215999901294708251953125), vec3(0.21150000393390655517578125, -0.52289998531341552734375, 0.311399996280670166015625));
}

highp vec3 pass1(inout highp vec3 yiq, highp vec2 pixCoord, int phase, highp vec3 chromaProfile, uint frameCount, highp mat3 mix3x3)
{
    highp float chromaFrequency = chromaProfile.x;
    highp float chromaAmplitude = chromaProfile.y;
    highp float chromaShift = chromaProfile.z;
    highp float chromaPhase = ((chromaAmplitude * (mod(pixCoord.y, float(phase)) + mod(float(frameCount), 2.0))) * chromaShift) + (chromaFrequency * pixCoord.x);
    highp float i = cos(chromaPhase);
    highp float q = sin(chromaPhase);
    highp vec3 _146 = yiq;
    highp vec2 _148 = _146.yz * vec2(i, q);
    yiq.y = _148.x;
    yiq.z = _148.y;
    yiq *= mix3x3;
    highp vec3 _159 = yiq;
    highp vec2 _161 = _159.yz * vec2(i, q);
    yiq.y = _161.x;
    yiq.z = _161.y;
    return yiq;
}

highp vec3 pass1(highp sampler2D source, highp vec2 texCoord, highp vec2 pixCoord, int phase, highp vec3 chromaProfile, highp float jitter, uint frameCount, highp mat3 mix3x3)
{
    highp vec3 rgb = texture(source, texCoord).xyz;
    highp vec3 param_1 = rgb;
    highp vec3 yiq = rgb_to_yiq(param_1);
    uint frame0 = 0u;
    uint frame1 = (jitter > 0.0) ? frameCount : 1u;
    highp vec3 param_2 = yiq;
    highp vec2 param_3 = pixCoord;
    int param_4 = phase;
    highp vec3 param_5 = chromaProfile;
    uint param_6 = frame0;
    highp mat3 param_7 = mix3x3;
    highp vec3 _199 = pass1(param_2, param_3, param_4, param_5, param_6, param_7);
    highp vec3 yiq0 = _199;
    highp vec3 param_8 = yiq;
    highp vec2 param_9 = pixCoord;
    int param_10 = phase;
    highp vec3 param_11 = chromaProfile;
    uint param_12 = frame1;
    highp mat3 param_13 = mix3x3;
    highp vec3 _213 = pass1(param_8, param_9, param_10, param_11, param_12, param_13);
    highp vec3 yiq1 = _213;
    if (jitter > 0.0)
    {
        yiq = mix(yiq0, yiq1, vec3(jitter));
    }
    else
    {
        yiq = mix(yiq0, (yiq0 + yiq1) * 0.5, vec3(abs(jitter)));
    }
    return yiq;
}

void main()
{
    if (param.NTSC_PROFILE == 0.0)
    {
        FragColor = texture(Source, TexCoord);
        return;
    }
    highp vec2 param_1 = global.SourceSize.xy;
    int param_2 = int(global.SCREEN_ORIENTATION);
    if (get_orientation(param_1, param_2) != 1)
    {
        FragColor = texture(Source, TexCoord);
        return;
    }
    highp vec2 param_3 = TexCoord;
    highp vec2 param_4 = PixCoord;
    int param_5 = Phase;
    highp vec3 param_6 = ChromaProfile;
    highp float param_7 = param.NTSC_JITTER;
    uint param_8 = FrameCount;
    highp mat3 param_9 = mat3(vec3(Brightness, Fringing, Fringing), vec3(Artifacting, 2.0 * Saturation, 0.0), vec3(Artifacting, 0.0, 2.0 * Saturation));
    highp vec3 yiq = pass1(Source, param_3, param_4, param_5, param_6, param_7, param_8, param_9);
    FragColor = vec4(yiq, 1.0);
}

