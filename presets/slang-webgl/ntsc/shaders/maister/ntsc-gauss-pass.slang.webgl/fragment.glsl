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
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    uint FrameCount;
    highp float NTSC_CRT_GAMMA;
    highp float NTSC_DISPLAY_GAMMA;
};

uniform Push registers;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec2 one;
in highp vec2 pix_no;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 frame0 = pow(texture(Source, vTexCoord + vec2(0.0, (-2.0) * one.y)).xyz, vec3(registers.NTSC_CRT_GAMMA));
    highp vec3 frame1 = pow(texture(Source, vTexCoord + vec2(0.0, (-1.0) * one.y)).xyz, vec3(registers.NTSC_CRT_GAMMA));
    highp vec3 frame2 = pow(texture(Source, vTexCoord + vec2(0.0, 0.0 * one.y)).xyz, vec3(registers.NTSC_CRT_GAMMA));
    highp vec3 frame3 = pow(texture(Source, vTexCoord + vec2(0.0, 1.0 * one.y)).xyz, vec3(registers.NTSC_CRT_GAMMA));
    highp vec3 frame4 = pow(texture(Source, vTexCoord + vec2(0.0, 2.0 * one.y)).xyz, vec3(registers.NTSC_CRT_GAMMA));
    highp float offset_dist = fract(pix_no.y) - 0.5;
    highp float dist0 = 2.0 + offset_dist;
    highp float dist1 = 1.0 + offset_dist;
    highp float dist2 = 0.0 + offset_dist;
    highp float dist3 = (-1.0) + offset_dist;
    highp float dist4 = (-2.0) + offset_dist;
    highp vec3 scanline = frame0 * exp(((-5.0) * dist0) * dist0);
    scanline += (frame1 * exp(((-5.0) * dist1) * dist1));
    scanline += (frame2 * exp(((-5.0) * dist2) * dist2));
    scanline += (frame3 * exp(((-5.0) * dist3) * dist3));
    scanline += (frame4 * exp(((-5.0) * dist4) * dist4));
    FragColor = vec4(pow(scanline * 1.14999997615814208984375, vec3(1.0 / registers.NTSC_DISPLAY_GAMMA)), 1.0);
}

