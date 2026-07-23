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
    highp float eye_sep;
    highp float y_loc;
    highp float BOTH;
    highp float ana_zoom;
    highp float WIDTH;
    highp float HEIGHT;
    highp float warpX;
    highp float warpY;
    highp float pulfrich;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec2 Warp(inout highp vec2 pos)
{
    pos = (pos * 2.0) - vec2(1.0);
    pos *= vec2(1.0 + ((pos.y * pos.y) * params.warpX), 1.0 + ((pos.x * pos.x) * params.warpY));
    return (pos * 0.5) + vec2(0.5);
}

void main()
{
    highp vec2 param = vTexCoord - vec2(params.eye_sep, params.y_loc);
    highp vec2 _72 = Warp(param);
    highp vec2 warpCoord1 = _72;
    highp vec2 param_1 = vTexCoord + vec2(params.eye_sep, -params.y_loc);
    highp vec2 _83 = Warp(param_1);
    highp vec2 warpCoord2 = _83;
    highp vec4 frame1 = texture(Source, warpCoord1);
    highp vec4 frame2 = texture(Source, warpCoord2) * (1.0 - params.pulfrich);
    highp vec4 final = frame1 + frame2;
    FragColor = final;
}

