#version 300 es
precision highp float;
precision highp int;

const float _36[5] = float[](0.0, 1.43478262424468994140625, 3.3478260040283203125, 5.260869503021240234375, 7.17391300201416015625);
const float _43[5] = float[](0.168189942836761474609375, 0.27276957035064697265625, 0.1169012486934661865234375, 0.0240679048001766204833984375, 0.00211121956817805767059326171875);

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
    highp float GaussStrength;
    highp float BloomStrength;
    highp float SW;
    highp float BRIGHT;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D scanpass;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 texp = vTexCoord;
    highp vec2 texcoord = vTexCoord;
    highp vec2 PIXEL_SIZE = params.SourceSize.zw;
    highp vec4 color = texture(Source, texcoord) * _43[0];
    for (int i = 1; i < 5; i++)
    {
        color += (texture(Source, texcoord + vec2((_36[i] * params.SW) * PIXEL_SIZE.x, _36[i] * PIXEL_SIZE.y)) * _43[i]);
        color += (texture(Source, texcoord - vec2((_36[i] * params.SW) * PIXEL_SIZE.x, _36[i] * PIXEL_SIZE.y)) * _43[i]);
        color += (texture(Source, texcoord + vec2(((-_36[i]) * params.SW) * PIXEL_SIZE.x, _36[i] * PIXEL_SIZE.y)) * _43[i]);
        color += (texture(Source, texcoord + vec2((_36[i] * params.SW) * PIXEL_SIZE.x, (-_36[i]) * PIXEL_SIZE.y)) * _43[i]);
    }
    highp vec4 blur = color * params.BRIGHT;
    highp vec4 orig = texture(scanpass, texp);
    orig = mix(orig, blur, vec4(params.GaussStrength));
    orig += mix(orig, blur * 4.0, vec4(params.BloomStrength));
    orig *= 0.5;
    FragColor = orig;
}

