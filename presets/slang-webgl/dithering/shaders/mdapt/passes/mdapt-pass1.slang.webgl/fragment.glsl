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
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float or_(highp float a, highp float b)
{
    return max(a, b);
}

highp float and_(highp float a, highp float b, highp float c)
{
    return min(a, min(b, c));
}

highp float and_(highp float a, highp float b)
{
    return min(a, b);
}

highp float or_(highp float a, highp float b, highp float c, highp float d, highp float e)
{
    return max(a, max(b, max(c, max(d, e))));
}

void main()
{
    highp vec3 C = texture(Source, vTexCoord + (vec2(0.0) * params.SourceSize.zw)).xyz;
    highp vec3 L = texture(Source, vTexCoord + (vec2(-1.0, 0.0) * params.SourceSize.zw)).xyz;
    highp vec3 R = texture(Source, vTexCoord + (vec2(1.0, 0.0) * params.SourceSize.zw)).xyz;
    highp vec3 D = texture(Source, vTexCoord + (vec2(0.0, 1.0) * params.SourceSize.zw)).xyz;
    highp vec3 U = texture(Source, vTexCoord + (vec2(0.0, -1.0) * params.SourceSize.zw)).xyz;
    highp float UL = texture(Source, vTexCoord + (vec2(-1.0) * params.SourceSize.zw)).z;
    highp float UR = texture(Source, vTexCoord + (vec2(1.0, -1.0) * params.SourceSize.zw)).z;
    highp float DL = texture(Source, vTexCoord + (vec2(-1.0, 1.0) * params.SourceSize.zw)).z;
    highp float DR = texture(Source, vTexCoord + (vec2(1.0) * params.SourceSize.zw)).z;
    highp float param = U.x;
    highp float param_1 = D.x;
    highp float param_2 = L.z;
    highp float param_3 = R.z;
    highp float param_4 = or_(param, param_1);
    highp float param_5 = L.y;
    highp float param_6 = R.y;
    highp float param_7 = U.z;
    highp float param_8 = D.z;
    highp float param_9 = or_(param_5, param_6);
    highp float param_10 = UL;
    highp float param_11 = UR;
    highp float param_12 = DL;
    highp float param_13 = DR;
    highp float param_14 = and_(param_10, param_11);
    highp float param_15 = and_(param_12, param_13);
    highp float param_16 = C.x;
    highp float param_17 = or_(param_14, param_15);
    highp float param_18 = UL;
    highp float param_19 = DL;
    highp float param_20 = UR;
    highp float param_21 = DR;
    highp float param_22 = and_(param_18, param_19);
    highp float param_23 = and_(param_20, param_21);
    highp float param_24 = C.y;
    highp float param_25 = or_(param_22, param_23);
    highp float param_26 = C.z;
    highp float param_27 = and_(param_2, param_3, param_4);
    highp float param_28 = and_(param_7, param_8, param_9);
    highp float param_29 = and_(param_16, param_17);
    highp float param_30 = and_(param_24, param_25);
    highp float prCB = or_(param_26, param_27, param_28, param_29, param_30);
    FragColor = vec4(C.x, prCB, 0.0, 0.0);
}

