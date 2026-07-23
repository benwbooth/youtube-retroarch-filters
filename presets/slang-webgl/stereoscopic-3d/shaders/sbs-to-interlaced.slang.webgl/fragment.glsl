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
    highp float split_dist;
    highp float interlace_zoom;
    highp float interlace_eye_swap;
    highp float aspect_mod;
    highp float crop;
    highp float vert;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 leftCoord;
in highp vec2 rightCoord;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

void main()
{
    highp float fragcoord = mix(gl_FragCoord.x, gl_FragCoord.y, params.vert);
    highp vec2 oscillator = vec2(mod(fragcoord, 2.0), mod(fragcoord + 1.0, 2.0));
    highp vec4 left_eye = texture(Source, leftCoord);
    bvec4 _59 = bvec4(leftCoord.x < 1.0);
    left_eye = vec4(_59.x ? left_eye.x : vec4(0.0).x, _59.y ? left_eye.y : vec4(0.0).y, _59.z ? left_eye.z : vec4(0.0).z, _59.w ? left_eye.w : vec4(0.0).w);
    highp vec4 right_eye = texture(Source, rightCoord);
    bvec4 _70 = bvec4(rightCoord.x > 0.0);
    right_eye = vec4(_70.x ? right_eye.x : vec4(0.0).x, _70.y ? right_eye.y : vec4(0.0).y, _70.z ? right_eye.z : vec4(0.0).z, _70.w ? right_eye.w : vec4(0.0).w);
    bool eye_picker = mix(oscillator.x, oscillator.y, params.interlace_eye_swap) > 1.0;
    bvec4 _88 = bvec4(eye_picker);
    FragColor = vec4(_88.x ? left_eye.x : right_eye.x, _88.y ? left_eye.y : right_eye.y, _88.z ? left_eye.z : right_eye.z, _88.w ? left_eye.w : right_eye.w);
}

