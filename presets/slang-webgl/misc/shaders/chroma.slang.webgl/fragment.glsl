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
    highp float BrightenLevel;
    highp float BrightenAmount;
    highp float ContrastAmount;
    highp float ChromaLevel;
    highp float IAmount;
    highp float QAmount;
    highp float ITilt;
    highp float QTilt;
    highp float ITiltHigh;
    highp float QTiltHigh;
    highp float ITiltMid;
    highp float QTiltMid;
    highp float ITiltLow;
    highp float QTiltLow;
    highp float LumBoost;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 Chroma(inout highp vec3 Photo, highp float Level)
{
    Photo *= mat3(vec3(0.2989999949932098388671875, 0.595715999603271484375, 0.211456000804901123046875), vec3(0.58700001239776611328125, -0.2744530141353607177734375, -0.52259099483489990234375), vec3(0.114000000059604644775390625, -0.3212629854679107666015625, 0.311134994029998779296875));
    highp float I_Tilt = (params.ITilt - 0.5) * 2.0;
    highp float Q_Tilt = (params.QTilt - 0.5) * 2.0;
    highp float LumHigh = max(Photo.x - 0.5, 0.0) * 2.0;
    highp float LumMid = 1.0 - (abs(Photo.x - 0.5) * 2.0);
    highp float LumLow = max((1.0 - Photo.x) - 0.5, 0.0) * 2.0;
    highp float I_TiltHigh = ((params.ITiltHigh - 0.5) * 2.0) * LumHigh;
    highp float Q_TiltHigh = ((params.QTiltHigh - 0.5) * 2.0) * LumHigh;
    highp float I_TiltMid = ((params.ITiltMid - 0.5) * 2.0) * LumMid;
    highp float Q_TiltMid = ((params.QTiltMid - 0.5) * 2.0) * LumMid;
    highp float I_TiltLow = ((params.ITiltLow - 0.5) * 2.0) * LumLow;
    highp float Q_TiltLow = ((params.QTiltLow - 0.5) * 2.0) * LumLow;
    highp vec3 _124 = Photo;
    highp vec3 _126 = Photo;
    highp vec3 _136 = Photo;
    highp vec2 _147 = mix(_124.yz, (vec2(1.0) - pow(vec2(1.0) - abs(_126.yz), vec2(Level))) * sign(_136.yz), vec2(params.IAmount, params.QAmount));
    Photo.y = _147.x;
    Photo.z = _147.y;
    Photo.y = (Photo.y * (1.0 - abs(I_Tilt))) + I_Tilt;
    Photo.z = (Photo.z * (1.0 - abs(Q_Tilt))) + Q_Tilt;
    Photo.y = (Photo.y * (1.0 - abs(I_TiltHigh))) + I_TiltHigh;
    Photo.z = (Photo.z * (1.0 - abs(Q_TiltHigh))) + Q_TiltHigh;
    Photo.y = (Photo.y * (1.0 - abs(I_TiltMid))) + I_TiltMid;
    Photo.z = (Photo.z * (1.0 - abs(Q_TiltMid))) + Q_TiltMid;
    Photo.y = (Photo.y * (1.0 - abs(I_TiltLow))) + I_TiltLow;
    Photo.z = (Photo.z * (1.0 - abs(Q_TiltLow))) + Q_TiltLow;
    Photo.x = mix(Photo.x, 1.0 - pow(1.0 - Photo.x, 2.0), params.LumBoost);
    Photo *= mat3(vec3(1.0), vec3(0.9563000202178955078125, -0.2721000015735626220703125, -1.10699999332427978515625), vec3(0.620999991893768310546875, -0.64740002155303955078125, 1.70459997653961181640625));
    Photo = clamp(Photo, vec3(0.0), vec3(1.0));
    Photo = mix(Photo, vec3(1.0) - pow(vec3(1.0) - Photo, vec3(params.BrightenLevel)), vec3(params.BrightenAmount));
    Photo = mix(Photo, (Photo * Photo) * (vec3(3.0) - (Photo * 2.0)), vec3(params.ContrastAmount));
    return Photo;
}

void main()
{
    highp vec3 Picture = texture(Source, vTexCoord).xyz;
    highp vec3 param = Picture;
    highp float param_1 = params.ChromaLevel;
    highp vec3 _307 = Chroma(param, param_1);
    FragColor = vec4(_307, 1.0);
}

