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

uniform highp sampler2D internal1;

in highp vec2 v_texCoord;
in highp vec4 v_coeffs;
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
    highp vec3 sum = vec3(0.0);
    highp float onex = 1.0 / global.SourceSize.x;
    sum += (pow(texture(internal1, v_texCoord + vec2((-4.0) * onex, 0.0)).xyz, vec3(2.2000000476837158203125)) * vec3(v_coeffs.w));
    sum += (pow(texture(internal1, v_texCoord + vec2((-3.0) * onex, 0.0)).xyz, vec3(2.2000000476837158203125)) * vec3(v_coeffs.z));
    sum += (pow(texture(internal1, v_texCoord + vec2((-2.0) * onex, 0.0)).xyz, vec3(2.2000000476837158203125)) * vec3(v_coeffs.y));
    sum += (pow(texture(internal1, v_texCoord + vec2((-1.0) * onex, 0.0)).xyz, vec3(2.2000000476837158203125)) * vec3(v_coeffs.x));
    sum += pow(texture(internal1, v_texCoord).xyz, vec3(2.2000000476837158203125));
    sum += (pow(texture(internal1, v_texCoord + vec2(1.0 * onex, 0.0)).xyz, vec3(2.2000000476837158203125)) * vec3(v_coeffs.x));
    sum += (pow(texture(internal1, v_texCoord + vec2(2.0 * onex, 0.0)).xyz, vec3(2.2000000476837158203125)) * vec3(v_coeffs.y));
    sum += (pow(texture(internal1, v_texCoord + vec2(3.0 * onex, 0.0)).xyz, vec3(2.2000000476837158203125)) * vec3(v_coeffs.z));
    sum += (pow(texture(internal1, v_texCoord + vec2(4.0 * onex, 0.0)).xyz, vec3(2.2000000476837158203125)) * vec3(v_coeffs.w));
    highp float norm = 1.0 / (1.0 + (2.0 * (((v_coeffs.x + v_coeffs.y) + v_coeffs.z) + v_coeffs.w)));
    FragColor = vec4(pow(sum * vec3(norm), vec3(0.4545454680919647216796875)), 1.0);
}

