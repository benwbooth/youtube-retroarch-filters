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
    highp float screen_combine;
    highp float haze_strength;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D PASS1;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 blurred = pow(texture(Source, vTexCoord), vec4(2.2000000476837158203125));
    highp vec4 unblurred = pow(texture(PASS1, vTexCoord), vec4(2.2000000476837158203125));
    highp vec4 dark = pow(mix(unblurred, blurred, vec4(params.haze_strength)), vec4(0.4545454680919647216796875));
    highp vec4 bright = pow(vec4(1.0) - ((vec4(1.0) - unblurred) * (vec4(1.0) - blurred)), vec4(0.4545454680919647216796875));
    bvec4 _67 = bvec4(params.screen_combine < 0.5);
    FragColor = vec4(_67.x ? dark.x : bright.x, _67.y ? dark.y : bright.y, _67.z ? dark.z : bright.z, _67.w ? dark.w : bright.w);
}

