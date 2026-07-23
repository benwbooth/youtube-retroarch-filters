#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp vec4 FinalViewportSize;
    highp vec4 internal1Size;
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp float phosphor_power;
    highp float phosphor_amplitude;
    highp float CRTgamma;
    highp float width;
    highp float aspect_x;
    highp float aspect_y;
    highp float d;
    highp float R;
    highp float angle_x;
    highp float angle_y;
    highp float aperture_strength;
    highp float aperture_brightboost;
    highp float halation;
    highp float curvature;
    highp float cornersize;
    highp float cornersmooth;
    highp float overscan_x;
    highp float overscan_y;
    highp float monitorgamma;
    highp float mask_type;
    highp float SHARPER;
    highp float scanline_weight;
    highp float geom_lum;
    highp float interlace_detect;
    highp float rasterbloom_smooth;
    highp float rasterbloom;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D phosphorFeedback;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp vec2 aspect;
highp vec2 angle;
highp vec2 overscan;
int mask_picker;
highp vec4 blurwidth;

void main()
{
    aspect = vec2(params.aspect_x, params.aspect_y);
    angle = vec2(params.angle_x, params.angle_y);
    overscan = vec2(params.overscan_x, params.overscan_y);
    mask_picker = int(params.mask_type);
    blurwidth = vec4(params.width);
    highp vec4 screen = texture(Source, vTexCoord);
    highp vec4 phosphor = texture(phosphorFeedback, vTexCoord);
    highp vec3 lum = vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625);
    highp float bscrn = dot(pow(screen.xyz, vec3(2.2000000476837158203125)), lum);
    highp float bphos = dot(pow(phosphor.xyz, vec3(2.2000000476837158203125)), lum);
    highp float t = (1.0 + (255.0 * phosphor.w)) + (fract((phosphor.z * 255.0) / 4.0) * 1024.0);
    highp float _112;
    if (t > 1023.0)
    {
        _112 = 0.0;
    }
    else
    {
        _112 = bphos * pow(t, -params.phosphor_power);
    }
    bphos = _112;
    highp vec4 _131;
    if (bscrn >= bphos)
    {
        _131 = vec4(screen.xy, (floor((screen.z * 255.0) / 4.0) * 4.0) / 255.0, 0.0039215688593685626983642578125);
    }
    else
    {
        _131 = vec4(phosphor.xy, ((floor((phosphor.z * 255.0) / 4.0) * 4.0) + floor(t / 256.0)) / 255.0, (fract(t / 256.0) * 256.0) / 255.0);
    }
    FragColor = _131;
}

