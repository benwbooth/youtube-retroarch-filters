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
    highp vec4 REFSize;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D REF;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float RGBtoYUV(highp vec3 color)
{
    return dot(color, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
}

void main()
{
    highp vec2 tex = vTexCoord;
    highp vec4 c0 = texture(REF, tex);
    highp vec2 pos = (tex * params.REFSize.xy) - vec2(0.5);
    highp vec2 offset = pos - round(pos);
    pos -= offset;
    highp float W = 0.0;
    highp vec3 diff = vec3(0.0);
    highp vec3 stab = vec3(0.0);
    highp float var = 0.0;
    highp vec3 param = c0.xyz;
    highp float c0y = RGBtoYUV(param);
    highp float dI2 = (100.0 * (c0y - texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(-1.0)) + vec2(0.5))).w)) * (100.0 * (c0y - texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(-1.0)) + vec2(0.5))).w));
    highp float dXY2 = dot(vec2(-1.0) - offset, vec2(-1.0) - offset);
    highp float w = exp((-dXY2) / 2.0) * pow(1.0 + (dI2 / 2.0), -2.0);
    diff += (texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(-1.0)) + vec2(0.5))).xyz * w);
    stab += ((c0.xyz - texture(REF, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(-1.0)) + vec2(0.5))).xyz) * w);
    var += (w * dI2);
    W += w;
    dI2 = (100.0 * (c0y - texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(-1.0, 0.0)) + vec2(0.5))).w)) * (100.0 * (c0y - texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(-1.0, 0.0)) + vec2(0.5))).w));
    dXY2 = dot(vec2(-1.0, 0.0) - offset, vec2(-1.0, 0.0) - offset);
    w = exp((-dXY2) / 2.0) * pow(1.0 + (dI2 / 2.0), -2.0);
    diff += (texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(-1.0, 0.0)) + vec2(0.5))).xyz * w);
    stab += ((c0.xyz - texture(REF, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(-1.0, 0.0)) + vec2(0.5))).xyz) * w);
    var += (w * dI2);
    W += w;
    dI2 = (100.0 * (c0y - texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(-1.0, 1.0)) + vec2(0.5))).w)) * (100.0 * (c0y - texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(-1.0, 1.0)) + vec2(0.5))).w));
    dXY2 = dot(vec2(-1.0, 1.0) - offset, vec2(-1.0, 1.0) - offset);
    w = exp((-dXY2) / 2.0) * pow(1.0 + (dI2 / 2.0), -2.0);
    diff += (texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(-1.0, 1.0)) + vec2(0.5))).xyz * w);
    stab += ((c0.xyz - texture(REF, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(-1.0, 1.0)) + vec2(0.5))).xyz) * w);
    var += (w * dI2);
    W += w;
    dI2 = (100.0 * (c0y - texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(0.0, -1.0)) + vec2(0.5))).w)) * (100.0 * (c0y - texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(0.0, -1.0)) + vec2(0.5))).w));
    dXY2 = dot(vec2(0.0, -1.0) - offset, vec2(0.0, -1.0) - offset);
    w = exp((-dXY2) / 2.0) * pow(1.0 + (dI2 / 2.0), -2.0);
    diff += (texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(0.0, -1.0)) + vec2(0.5))).xyz * w);
    stab += ((c0.xyz - texture(REF, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(0.0, -1.0)) + vec2(0.5))).xyz) * w);
    var += (w * dI2);
    W += w;
    dI2 = (100.0 * (c0y - texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(0.0)) + vec2(0.5))).w)) * (100.0 * (c0y - texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(0.0)) + vec2(0.5))).w));
    dXY2 = dot(vec2(0.0) - offset, vec2(0.0) - offset);
    w = exp((-dXY2) / 2.0) * pow(1.0 + (dI2 / 2.0), -2.0);
    diff += (texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(0.0)) + vec2(0.5))).xyz * w);
    stab += ((c0.xyz - texture(REF, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(0.0)) + vec2(0.5))).xyz) * w);
    var += (w * dI2);
    W += w;
    dI2 = (100.0 * (c0y - texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(0.0, 1.0)) + vec2(0.5))).w)) * (100.0 * (c0y - texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(0.0, 1.0)) + vec2(0.5))).w));
    dXY2 = dot(vec2(0.0, 1.0) - offset, vec2(0.0, 1.0) - offset);
    w = exp((-dXY2) / 2.0) * pow(1.0 + (dI2 / 2.0), -2.0);
    diff += (texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(0.0, 1.0)) + vec2(0.5))).xyz * w);
    stab += ((c0.xyz - texture(REF, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(0.0, 1.0)) + vec2(0.5))).xyz) * w);
    var += (w * dI2);
    W += w;
    dI2 = (100.0 * (c0y - texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(1.0, -1.0)) + vec2(0.5))).w)) * (100.0 * (c0y - texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(1.0, -1.0)) + vec2(0.5))).w));
    dXY2 = dot(vec2(1.0, -1.0) - offset, vec2(1.0, -1.0) - offset);
    w = exp((-dXY2) / 2.0) * pow(1.0 + (dI2 / 2.0), -2.0);
    diff += (texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(1.0, -1.0)) + vec2(0.5))).xyz * w);
    stab += ((c0.xyz - texture(REF, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(1.0, -1.0)) + vec2(0.5))).xyz) * w);
    var += (w * dI2);
    W += w;
    dI2 = (100.0 * (c0y - texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(1.0, 0.0)) + vec2(0.5))).w)) * (100.0 * (c0y - texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(1.0, 0.0)) + vec2(0.5))).w));
    dXY2 = dot(vec2(1.0, 0.0) - offset, vec2(1.0, 0.0) - offset);
    w = exp((-dXY2) / 2.0) * pow(1.0 + (dI2 / 2.0), -2.0);
    diff += (texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(1.0, 0.0)) + vec2(0.5))).xyz * w);
    stab += ((c0.xyz - texture(REF, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(1.0, 0.0)) + vec2(0.5))).xyz) * w);
    var += (w * dI2);
    W += w;
    dI2 = (100.0 * (c0y - texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(1.0)) + vec2(0.5))).w)) * (100.0 * (c0y - texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(1.0)) + vec2(0.5))).w));
    dXY2 = dot(vec2(1.0) - offset, vec2(1.0) - offset);
    w = exp((-dXY2) / 2.0) * pow(1.0 + (dI2 / 2.0), -2.0);
    diff += (texture(Source, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(1.0)) + vec2(0.5))).xyz * w);
    stab += ((c0.xyz - texture(REF, (vec2(1.0) / params.REFSize.xy) * ((pos + vec2(1.0)) + vec2(0.5))).xyz) * w);
    var += (w * dI2);
    W += w;
    diff /= vec3(W);
    stab /= vec3(W);
    var = (var / W) - dot(stab * 100.0, stab * 100.0);
    highp float varD = 0.300000011920928955078125 * dot(stab * 100.0, stab * 100.0);
    highp float varS = 0.699999988079071044921875 * var;
    highp vec4 _955 = c0;
    highp vec3 _957 = _955.xyz - (mix(diff, stab, vec3(0.300000011920928955078125)) * 0.800000011920928955078125);
    c0.x = _957.x;
    c0.y = _957.y;
    c0.z = _957.z;
    FragColor = c0;
}

